"""Validate the collector export and package literal road coordinates; no network calls."""
import argparse, collections, csv, hashlib, json, math, zipfile, re, tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
REGIONS=('na','sa','eu','af','as','oc')
CLASSES={'trunk','primary','secondary','tertiary','unclassified','residential'}
START='-- BEGIN VERIFIED ROADS'; END='-- END VERIFIED ROADS'

def validate(path):
    rows=[]; seen=set(); ids=set(); max_error=0
    with path.open(encoding='utf-8-sig',newline='') as f:
        for i,r in enumerate(csv.DictReader(f),2):
            try:
                lat,lon,a,b,c,d=[float(r[k]) for k in ('lat','lon','segment_start_lon','segment_start_lat','segment_end_lon','segment_end_lat')]
                assert all(math.isfinite(v) for v in (lat,lon,a,b,c,d))
                assert all(abs(v)<=90 for v in (lat,b,d)) and all(abs(v)<=180 for v in (lon,a,c))
                assert r['region'] in REGIONS and r['road_class'] in CLASSES and r['source'] in ('Overture','OpenStreetMap') and r['feature_id'].strip()
                assert r['name'].strip() and r['release'].strip()
                cos=math.cos(math.radians(lat)); wrap=lambda v:(v+180)%360-180
                dx,dy=wrap(c-a)*111320*cos,(d-b)*111320
                px,py=wrap(lon-a)*111320*cos,(lat-b)*111320
                assert dx*dx+dy*dy>0
                t=(px*dx+py*dy)/(dx*dx+dy*dy)
                err=math.hypot(px-min(1,max(0,t))*dx,py-min(1,max(0,t))*dy)
                assert 0<=t<=1 and err<=.1, 'point not on recorded segment'
                key=(round(lat,9),round(lon,9)); fid=(r['source'],r['release'],r['feature_id'])
                assert key not in seen and fid not in ids, 'duplicate coordinate or source feature'
            except (ValueError,KeyError,AssertionError,ZeroDivisionError) as exc:
                raise ValueError(f'Invalid CSV row {i}: {exc}') from exc
            seen.add(key);ids.add(fid);rows.append(r);max_error=max(max_error,err)
    counts=collections.Counter(r['region'] for r in rows)
    if len(rows)<500 or any(not counts[r] for r in REGIONS):raise ValueError('Requires at least 500 points spanning all six regions')
    return rows,dict(total=len(rows),counts=dict(counts),anchor_count=len({(r['region'],r['name']) for r in rows}),source_releases=sorted({(r['source'],r['release']) for r in rows}),max_segment_error_m=max_error,sha256=hashlib.sha256(path.read_bytes()).hexdigest(),method='Collector-exported geometry; checked point against recorded segment; source feature IDs and original geometry retained. Not independently fetched or tested in BeamNG.Earth.')

def country_tags(rows):
    # Existing bundled Natural Earth low-resolution polygons. Conservative: unmatched
    # points stay continent/world only. Boundary edges can be approximate.
    features=json.loads((ROOT/'mod/ui/modules/apps/BeamGuessr/map.json').read_text())
    polygons=[]
    for name,_,_,_,rings in features:
        for ring in rings:
            if len(ring)<3:continue
            xs,ys=zip(*ring);polygons.append((name,ring,min(xs),min(ys),max(xs),max(ys)))
    def inside(x,y,ring):
        hit=False; x0,y0=ring[-1]
        for x1,y1 in ring:
            if (y1>y)!=(y0>y) and x<(x0-x1)*(y-y1)/(y0-y1)+x1:hit=not hit
            x0,y0=x1,y1
        return hit
    result=[]
    for r in rows:
        x,y=float(r['lon']),float(r['lat']); names={n for n,ring,a,b,c,d in polygons if a<=x<=c and b<=y<=d and inside(x,y,ring)}
        name=next(iter(names)) if len(names)==1 else ''
        key='country:'+re.sub(r'[^a-z0-9]+','-',name.lower()).strip('-') if name else ''
        result.append((key,name))
    return result

def verify_package(out):
    """Reject a ZIP with an empty, partial, reordered or mismatched runtime catalog."""
    import io
    with zipfile.ZipFile(out) as z:
        csv_bytes=z.read('beamguessr/road-catalog.csv')
        meta=json.loads(z.read('beamguessr/catalog-provenance.json'))
        state_data=json.loads(z.read('beamguessr/state-tags.json'))
        source=z.read('lua/ge/extensions/beamGuessr.lua').decode('utf-8')
        expected=[(f"{float(r['lat']):.9f}",f"{float(r['lon']):.9f}",r['region']) for r in csv.DictReader(io.StringIO(csv_bytes.decode('utf-8-sig')))]
        runtime=source.split(START,1)[1].split(END,1)[0]
        actual=re.findall(r"^\s*\{(-?\d+\.\d+),(-?\d+\.\d+),'([a-z]+)',",runtime,re.M)
        digest=hashlib.sha256(csv_bytes).hexdigest()
        if not expected or actual!=expected or len(actual)!=meta['total'] or digest!=meta['sha256'] or digest!=state_data['catalogSha256']:
            raise ValueError('Release ZIP runtime catalog does not match its CSV and provenance.')
        tagged=re.findall(r'^\s*\{(-?\d+\.\d+),(-?\d+\.\d+),[^\n]*?,"state:([a-z]+)",',runtime,re.M)
        actual_states={lat+','+lon:code for lat,lon,code in tagged}
        state_count=len(tagged)
        if actual_states!=state_data['tags'] or state_count!=len(actual_states):
            raise ValueError('Release ZIP runtime state tags do not match the state index.')
        sub=json.loads(z.read('beamguessr/subdivision-tags.json'))
        if sub['catalogSha256']!=digest:raise ValueError('Subdivision catalog digest mismatch')
        subtagged=re.findall(r'^\s*\{(-?\d+\.\d+),(-?\d+\.\d+),[^\n]*?,"((?:county|province|uk):[a-z0-9-]+)",',runtime,re.M)
        actual_sub={lat+','+lon:tag for lat,lon,tag in subtagged}
        if actual_sub!=sub['tags'] or len(subtagged)!=len(actual_sub):raise ValueError('Runtime subdivision tags mismatch')
        if dict(collections.Counter(actual_sub.values()))!={k:v['count'] for k,v in sub['regions'].items() if v['count']}:raise ValueError('Subdivision counts mismatch')
        return len(actual),state_count

def package(path,out):
    rows,meta=validate(path)
    from build_scoring import build as build_scoring
    scoring=build_scoring()
    src=ROOT/'mod/lua/ge/extensions/beamGuessr.lua';text=src.read_text(encoding='utf-8');a=text.index(START)+len(START);b=text.index(END,a)
    expansion=ROOT/'data/catalog-expansion.json'
    if expansion.is_file():
        entry=json.loads(expansion.read_text())
        if entry.get('catalog_sha256')==meta['sha256']: meta['expansion']=entry
    tags=country_tags(rows)
    state_data=json.loads((ROOT/'data/state-tags.json').read_text())
    if state_data['catalogSha256']!=meta['sha256']:
        raise ValueError('State tags do not match this catalog. Regenerate with tools/build_regions.py before packaging.')
    state_tags=state_data['tags']; state_meta=state_data['states']
    meta['state_counts']={k:v['count'] for k,v in state_meta.items()};meta['state_boundary_source']=state_data['source']
    meta['state_untagged_us']=sum(k=='country:united-states-of-america' for k,n in tags)-len(state_tags)
    meta['country_counts']=dict(collections.Counter(k for k,n in tags if k));meta['country_untagged']=sum(not k for k,n in tags)
    meta['country_boundary_source']='Natural Earth low-resolution boundaries (bundled offline map); approximate, unmatched points remain in continent/world pools.'
    sub=json.loads((ROOT/'data/subdivision-tags.json').read_text())
    if sub['catalogSha256']!=meta['sha256']:raise ValueError('Subdivision tags do not match catalog')
    meta['subdivision_counts']={k:v['count'] for k,v in sub['regions'].items()};meta['subdivision_sources']=sub['sources']
    active_regions=set(('world','na','sa','eu','af','as','oc')) | set(meta['country_counts']) | set(meta['state_counts']) | set(meta['subdivision_counts'])
    missing=active_regions-set(scoring)
    if missing: raise ValueError('Missing scoring boundaries: '+', '.join(sorted(missing)))
    def lua_string(t):return json.dumps(t,ensure_ascii=False)
    literals=[]
    for r,(tag,name) in zip(rows,tags):
        lat,lon=f"{float(r['lat']):.9f}",f"{float(r['lon']):.9f}"
        state=state_tags.get(f'{lat},{lon}')
        extra=f",{lua_string('state:'+state)},{lua_string(state_meta['state:'+state]['name'])}" if state else ''
        sk=sub['tags'].get(f'{lat},{lon}')
        if sk:
            sm=sub['regions'][sk]
            if not extra:extra=',"",""'
            extra+=','+','.join(lua_string(v) for v in (sk,sm['name'],sm['parent'],sm['kind']))+(',true' if sm.get('experimental') else ',false')
        literals.append(f"  {{{lat},{lon},'{r['region']}',{lua_string(tag)},{lua_string(name)}{extra}}},\n")
    # Separate Lua function prototypes keep large catalogs below LuaJIT constant limits.
    # The source template remains empty so synthetic unit fixtures still work.
    prefix=text[:a].removesuffix('local pool = {\n'+START)
    suffix=text[b+len(END):]
    assert suffix.startswith('\n}') and prefix!=text[:a]
    blocks=[]
    for i in range(0,len(literals),1000):
        blocks.append('do\n local function addBatch()\n local batch = {\n'+''.join(literals[i:i+1000])+' }\n for _, p in ipairs(batch) do pool[#pool+1]=p end\n end\n addBatch()\nend\n')
    packaged=prefix+'local pool = {}\n'+START+'\n'+''.join(blocks)+END+suffix[2:]
    with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as z:
        for f in sorted((ROOT/'mod').rglob('*')):
            if f.is_file():
                name=f.relative_to(ROOT/'mod').as_posix()
                if f==src:z.writestr(name,packaged)
                else:z.write(f,name)
        z.write(path,'beamguessr/road-catalog.csv')
        z.write(ROOT/'data/state-tags.json','beamguessr/state-tags.json')
        z.write(ROOT/'data/subdivision-tags.json','beamguessr/subdivision-tags.json')
        for notice in ('LICENSE','DATA_LICENSE.md','THIRD_PARTY_NOTICES.md'):
            if (ROOT/notice).is_file():z.write(ROOT/notice,'beamguessr/'+notice)
        z.writestr('beamguessr/catalog-provenance.json',json.dumps(meta,indent=2))
        z.writestr('beamguessr/NOTICE.txt','Road geometry derived from Overture Maps Foundation Transportation, release 2026-11-18.0, including OpenStreetMap contributors. Database attribution: https://overturemaps.org/attribution/ ; https://www.openstreetmap.org/copyright . ODbL 1.0: https://opendatacommons.org/licenses/odbl/1-0/ . The accompanying road-catalog.csv contains the extracted database and provenance. Coordinates are not a guarantee of in-game road generation or driveability.\n')
    verified,tagged=verify_package(out)
    print(f"Verified packaged runtime catalog: {verified} roads, {tagged} state tags")
    print(json.dumps(meta,indent=2));return meta
def deduplicate(path,out):
    """Drop repeated exact coordinates or repeated source feature IDs; retain first row."""
    coords=set(); ids=set(); dropped=0
    with path.open(encoding='utf-8-sig',newline='') as f, out.open('w',encoding='utf-8',newline='') as o:
        reader=csv.DictReader(f); writer=csv.DictWriter(o,fieldnames=reader.fieldnames);writer.writeheader()
        for r in reader:
            key=(round(float(r['lat']),9),round(float(r['lon']),9));fid=(r['source'],r['release'],r['feature_id'])
            if key in coords or fid in ids:
                dropped+=1;continue
            coords.add(key);ids.add(fid);writer.writerow(r)
    return dropped

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--csv',type=Path,default=ROOT/'data/roads.csv')
    p.add_argument('--output',type=Path,default=ROOT/'beamguessr.zip')
    p.add_argument('--deduplicate',action='store_true',help='Remove duplicate coordinates or feature IDs before packaging')
    args=p.parse_args()
    if args.deduplicate:
        with tempfile.TemporaryDirectory() as d:
            clean=Path(d)/'roads.csv'; print(f'Removed {deduplicate(args.csv,clean)} duplicate rows');package(clean,args.output)
    else:package(args.csv,args.output)
