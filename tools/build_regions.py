#!/usr/bin/env python3
"""Bake state tags and regional map bounds from Basemap 2.0 county polygons.
Build dependencies: basemap-data==2.0.0, pyshp, shapely>=2. No runtime dependency.
County source: NOAA Coastal Geospatial Data Project, via Basemap drawcounties.
"""
import csv, hashlib, json, re, collections
from pathlib import Path
from import_roads import country_tags
ROOT=Path(__file__).resolve().parents[1]
STATES=dict(zip('AL AK AZ AR CA CO CT DE DC FL GA HI ID IL IN IA KS KY LA ME MD MA MI MN MS MO MT NE NV NH NJ NM NY NC ND OH OK OR PA RI SC SD TN TX UT VT VA WA WV WI WY'.split(), 'Alabama|Alaska|Arizona|Arkansas|California|Colorado|Connecticut|Delaware|District of Columbia|Florida|Georgia|Hawaii|Idaho|Illinois|Indiana|Iowa|Kansas|Kentucky|Louisiana|Maine|Maryland|Massachusetts|Michigan|Minnesota|Mississippi|Missouri|Montana|Nebraska|Nevada|New Hampshire|New Jersey|New Mexico|New York|North Carolina|North Dakota|Ohio|Oklahoma|Oregon|Pennsylvania|Rhode Island|South Carolina|South Dakota|Tennessee|Texas|Utah|Vermont|Virginia|Washington|West Virginia|Wisconsin|Wyoming'.split('|')))
def extent(points):
    pts=list(points); xs=[p[0] for p in pts]; ys=[p[1] for p in pts]
    # Find shortest circular longitude interval containing all boundary vertices.
    # The east edge can exceed +180; the UI wraps its raster tiles and guesses.
    xs=sorted(set(x%360 for x in xs)); gaps=[(xs[(i+1)%len(xs)]+(360 if i==len(xs)-1 else 0)-x,i) for i,x in enumerate(xs)]
    _,i=max(gaps); west=xs[(i+1)%len(xs)]; east=xs[i]+(360 if xs[i]<west else 0)
    if west>180:west-=360;east-=360
    return [round(west,5),round(min(ys),5),round(east,5),round(max(ys),5)]
def main():
    import shapefile, shapely
    from shapely.geometry import shape,Point
    from shapely.strtree import STRtree
    from importlib.metadata import distribution
    d=distribution('basemap-data'); assert d.version=='2.0.0',d.version
    p=Path(d.locate_file('mpl_toolkits/basemap_data/UScounties.shp'))
    reader=shapefile.Reader(str(p),encoding='latin1')
    geoms=[]; codes=[]; bounds=collections.defaultdict(list)
    for sr in reader.iterShapeRecords():
        code=sr.record['STATE']
        if code not in STATES: continue
        g=shapely.make_valid(shape(sr.shape.__geo_interface__))
        if g.is_empty: continue
        geoms.append(g); codes.append(code)
        if code=='AK':bounds[code].extend(shapely.get_coordinates(g).tolist())
        else:
            a,b,c,e=g.bounds;bounds[code].extend([(a,b),(c,e)])
    index=STRtree(geoms)
    path=ROOT/'data/roads.csv';rows=list(csv.DictReader(path.open(encoding='utf-8-sig')));tags=country_tags(rows)
    result={}; counts=collections.Counter(); untagged=0
    for row,(country,name) in zip(rows,tags):
        if country!='country:united-states-of-america':continue
        pt=Point(float(row['lon']),float(row['lat']))
        hits={codes[i] for i in index.query(pt,predicate='covered_by')}
        if len(hits)!=1:untagged+=1;continue
        code=hits.pop();result[f"{float(row['lat']):.9f},{float(row['lon']):.9f}"]=code.lower();counts[code]+=1
    state_meta={f'state:{c.lower()}':{'name':n,'bounds':extent(bounds[c]),'count':counts[c]} for c,n in STATES.items()}
    source={'dataset':'Basemap-data 2.0.0 UScounties.shp (NOAA Coastal Geospatial Data Project per Basemap documentation; exact vintage unspecified)','sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'method':'unique county polygon covers point; only existing US-country-tagged coordinates; no nearest-boundary guessing'}
    (ROOT/'data/state-tags.json').write_text(json.dumps({'catalogSha256':hashlib.sha256(path.read_bytes()).hexdigest(),'source':source,'states':state_meta,'tags':result},separators=(',',':'))+'\n')
    # Bounds from the full geographic outlines, never from the secret round locations.
    features=json.loads((ROOT/'mod/ui/modules/apps/BeamGuessr/map.json').read_text()); country_bounds={}
    for name,_,_,_,rings in features:
        key='country:'+re.sub(r'[^a-z0-9]+','-',name.lower()).strip('-')
        country_bounds[key]=extent(p for ring in rings for p in ring)
    continents={'na':[165,5,350,84],'sa':[-92,-57,-30,15],'eu':[-32,34,70,82],'af':[-26,-47,60,38],'as':[25,-12,190,82],'oc':[95,-55,240,30]}
    for row in rows:
        b=continents[row['region']];x,y=float(row['lon']),float(row['lat']);mid=(b[0]+b[2])/2;x=mid+(x-mid+180)%360-180
        b[0]=min(b[0],x);b[1]=min(b[1],y);b[2]=max(b[2],x);b[3]=max(b[3],y)
    country_bounds.update({k:v['bounds'] for k,v in state_meta.items()});country_bounds.update(continents)
    (ROOT/'mod/ui/modules/apps/BeamGuessr/regionBounds.json').write_text(json.dumps(country_bounds,separators=(',',':'))+'\n')
    app=ROOT/'mod/ui/modules/apps/BeamGuessr/app.js'
    js=app.read_text(); js,n=re.subn(r'regionBounds=\{[^\n]*?\}, boundsLoaded=true',lambda m:'regionBounds='+json.dumps(country_bounds,separators=(',',':'))+', boundsLoaded=true',js,count=1)
    if n!=1: raise ValueError('Embedded region bounds marker missing')
    app.write_text(js)
    print('Tagged',sum(counts.values()),'unmatched',untagged,'states/DC',len(counts),'counts',dict(sorted(counts.items())))
if __name__=='__main__':main()
