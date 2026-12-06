#!/usr/bin/env python3
"""Build a fixed road catalog with the actual Earth version's road_spot routine.
Run outside BeamNG, against a source checkout with its dependencies installed.
Never includes an unverified input anchor. No network work at game runtime.
"""
import argparse, csv, math, random, sys, zipfile, json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
REGIONS = ('na','sa','eu','af','as','oc')
START='-- BEGIN VERIFIED ROADS'; END='-- END VERIFIED ROADS'
CLASSES={'trunk','primary','secondary','tertiary','unclassified','residential'}

def make_catalog(anchors, road_spot, md, per_anchor=2, radius=2500, existing=(), on_row=None):
    rows=list(existing); seen={(round(float(r['lat']),7),round(float(r['lon']),7)) for r in rows}
    done={(r['region'],r['name'],int(r['slot'])) for r in rows}
    for i,a in enumerate(anchors):
        lat,lon=float(a['lat']),float(a['lon']); rng=random.Random(20261204+i)
        for slot in range(per_anchor):
            if (a['region'],a['name'],slot) in done: continue
            for trial in range(3):
                # First point at anchor; other candidates spread around it at BUILD time only.
                r=0 if slot==trial==0 else rng.uniform(600,3000)
                theta=rng.uniform(0,2*math.pi)
                qlat=lat+r*math.cos(theta)/111320
                qlon=(lon+r*math.sin(theta)/(111320*max(.05,math.cos(math.radians(lat))))+180)%360-180
                if not -85<qlat<85: continue
                try: spot=road_spot(md,qlat,qlon,radius_m=radius)
                except Exception as exc:
                    print(f"{a['name']}: {type(exc).__name__}: {exc}",file=sys.stderr); continue
                if not spot: continue
                x,y,cls=spot
                if not (math.isfinite(x) and math.isfinite(y) and abs(x)<=90 and abs(y)<=180 and cls in CLASSES): continue
                key=round(x,7),round(y,7)
                if key in seen: continue
                # Prevent near-duplicate starts within the same anchor.
                if any(z['region']==a['region'] and z['name']==a['name'] and math.hypot((x-float(z['lat']))*111320,(y-float(z['lon']))*111320*math.cos(math.radians(x)))<200 for z in rows): continue
                row={'region':a['region'],'name':a['name'],'slot':slot,'lat':f'{x:.9f}','lon':f'{y:.9f}','road_class':cls}
                rows.append(row);seen.add(key)
                if on_row:on_row(row)
                break
        print(f'{i+1}/{len(anchors)} {a["name"]}: {len(rows)} verified points',flush=True)
    return rows

def package(rows, output, provenance):
    if not rows: raise ValueError('No verified roads; refusing to package')
    source=ROOT/'mod/lua/ge/extensions/beamGuessr.lua'
    text=source.read_text(encoding='utf-8'); a=text.index(START)+len(START);b=text.index(END,a)
    body='\n'+''.join(f"  {{{float(r['lat']):.9f},{float(r['lon']):.9f},'{r['region']}'}},\n" for r in rows)
    output.parent.mkdir(parents=True,exist_ok=True)
    with zipfile.ZipFile(output,'w',zipfile.ZIP_DEFLATED) as z:
        for f in sorted((ROOT/'mod').rglob('*')):
            if f.is_file():
                name=f.relative_to(ROOT/'mod').as_posix()
                if f==source:z.writestr(name,text[:a]+body+text[b:])
                else:z.write(f,name)
        z.writestr('beamguessr/catalog-provenance.json',json.dumps(provenance,indent=2))
        z.writestr('beamguessr/NOTICE.txt','Road coordinates derived from Overture Maps transportation data via BeamNG.Earth, including OpenStreetMap contributors, ODbL 1.0. https://www.openstreetmap.org/copyright\n')


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--anchors',required=True,type=Path,help='User-supplied licensed anchor CSV')
    p.add_argument('--earth',required=True,type=Path,help='BeamNG.Earth source checkout (matching installed version)')
    p.add_argument('--cache',required=True,type=Path,help='Separate map data cache directory')
    p.add_argument('--output',type=Path,default=ROOT/'beamguessr-0.1.7.zip')
    p.add_argument('--per-anchor',type=int,default=2)
    p.add_argument('--minimum',type=int,default=500)
    p.add_argument('--offline',action='store_true',help='Use previously cached Earth map cells only')
    args=p.parse_args()
    if args.per_anchor<1 or args.per_anchor>5 or args.minimum<1:p.error('per-anchor must be 1–5; minimum positive')
    args.earth=args.earth.resolve();args.cache=args.cache.resolve();args.cache.mkdir(parents=True,exist_ok=True)
    sys.path.insert(0,str(args.earth/'server'))
    import netfetch, mapdata, randomplace
    fields=['region','name','slot','lat','lon','road_class']
    with args.anchors.open(encoding='utf-8-sig',newline='') as f: anchors=list(csv.DictReader(f))
    version=(args.earth/'VERSION').read_text().strip() if (args.earth/'VERSION').exists() else 'unknown'
    net=netfetch.Fetcher(stats_dir=str(args.cache/'netstats'),offline=args.offline)
    md=None
    try:
        md=mapdata.MapData(str(args.cache),fetcher=net)
        if hasattr(md,'warm_manifests'):md.warm_manifests()
        data_versions=str(md.versions()) if hasattr(md,'versions') else 'unavailable'
        prov={'earth_version':version,'map_source':getattr(mapdata,'MAP_SOURCE','unknown'),'data_versions':data_versions,'method':'BeamNG.Earth randomplace.road_spot; ground-level road centerline; no runtime offset','per_anchor':args.per_anchor}
        progress=args.output.with_suffix('.verified.csv'); meta=progress.with_suffix('.json');progress.parent.mkdir(parents=True,exist_ok=True)
        existing=[]
        if progress.exists():
            if not meta.exists() or json.loads(meta.read_text())!=prov: raise SystemExit('Existing progress was built with a different source/config. Choose a different --output path.')
            with progress.open(encoding='utf-8',newline='') as f:existing=list(csv.DictReader(f))
        else:meta.write_text(json.dumps(prov,indent=2))
        with progress.open('a',encoding='utf-8',newline='') as f:
            writer=csv.DictWriter(f,fieldnames=fields)
            if not existing:writer.writeheader()
            def save(row):writer.writerow(row);f.flush()
            rows=make_catalog(anchors,randomplace.road_spot,md,args.per_anchor,existing=existing,on_row=save)
        counts={r:sum(x['region']==r for x in rows) for r in REGIONS}
        if len(rows)<args.minimum or any(v==0 for v in counts.values()): raise SystemExit(f'Only {len(rows)} verified points ({counts}); no install ZIP produced. Progress saved in {progress}.')
        package(rows,args.output,dict(prov,counts=counts,total=len(rows)))
        print(f'Created {args.output}: {len(rows)} verified fixed points; {counts}')
    finally:
        if md is not None:md.close()
        net.close()
if __name__=='__main__':main()
