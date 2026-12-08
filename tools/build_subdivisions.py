#!/usr/bin/env python3
"""Build optional subregion tags from county polygons; optionally accept Natural Earth admin-1 GeoJSON."""
import json, csv, hashlib, re, collections, argparse
from pathlib import Path
import shapefile, shapely
from shapely.geometry import shape, Point, box
from shapely.strtree import STRtree
from importlib.metadata import distribution
from build_regions import extent
from import_roads import country_tags
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--admin1',type=Path,help='Natural Earth admin-1 GeoJSON (Canada and UK)');args=p.parse_args()
path=ROOT/'data/roads.csv'; data=json.loads((ROOT/'data/state-tags.json').read_text()); rows=list(csv.DictReader(path.open(encoding='utf-8-sig')))
assert hashlib.sha256(path.read_bytes()).hexdigest()==data['catalogSha256']
shp=Path(distribution('basemap-data').locate_file('mpl_toolkits/basemap_data/UScounties.shp'))
polys=collections.defaultdict(list); meta={}
for sr in shapefile.Reader(str(shp),encoding='latin1').iterShapeRecords():
    if sr.record['STATE']!='CA':continue
    k='county:'+sr.record['FIPS'];g=shapely.make_valid(shape(sr.shape.__geo_interface__));polys[k].append(g);meta[k]={'name':sr.record['NAME']+' County','parent':'state:ca','kind':'county','experimental':True}
sources={'counties':{'dataset':'Basemap-data UScounties.shp (NOAA, vintage unspecified)','sha256':hashlib.sha256(shp.read_bytes()).hexdigest()}}
if args.admin1:
    features=json.loads(args.admin1.read_text())['features']
    for f in features:
        a=f['properties'];country=a.get('adm0_a3');name=a.get('name');code=a.get('iso_3166_2')
        if country=='CAN' and code and name:
            k='province:'+code.lower();parent='country:canada';kind='province'
        elif country=='GBR' and a.get('region') in ('England','Scotland','Wales','Northern Ireland'):
            name=a['region'];k='uk:'+name.lower().replace(' ','-');parent='country:united-kingdom';kind='uk'
        else:continue
        polys[k].append(shapely.make_valid(shape(f['geometry'])));meta[k]={'name':name,'parent':parent,'kind':kind}
    sources['admin1']={'dataset':'Natural Earth admin-1 supplied locally','sha256':hashlib.sha256(args.admin1.read_bytes()).hexdigest()}
if not args.admin1:
    # Conservative interior rectangles; partial coverage, not administrative boundaries.
    fallback={
      'province:ca-bc':('British Columbia',(-139,49.1,-120.2,58.8)),
      'province:ca-ab':('Alberta',(-113.8,49.1,-110.1,59.9)),
      'province:ca-sk':('Saskatchewan',(-109.9,49.1,-102.1,59.9)),
      'province:ca-mb':('Manitoba',(-101.8,49.1,-95.3,56.0)),
      'province:ca-on':('Ontario',(-94.4,43.0,-80.0,49.0)),
      'province:ca-qc':('Quebec',(-77.5,46.0,-67.5,51.0)),
      'province:ca-nb':('New Brunswick',(-67.5,45.2,-65.0,47.5)),
      'province:ca-ns':('Nova Scotia',(-65.5,43.5,-62.0,45.1)),
      'province:ca-pe':('Prince Edward Island',(-63.9,46.30,-62.3,46.6)),
      'province:ca-nl':('Newfoundland and Labrador',(-59.2,47.1,-53.0,51.4)),
      'province:ca-yt':('Yukon',(-140.9,60.1,-132.5,68.0)),
      'province:ca-nt':('Northwest Territories',(-128.0,60.1,-110.0,69.0)),
      'province:ca-nu':('Nunavut',(-95.0,64.0,-80.0,73.0)),
      'uk:england':('England',(-2.5,50.1,1.8,55.1)),
      'uk:scotland':('Scotland',(-7.0,56.0,-1.5,59.0)),
      'uk:wales':('Wales',(-5.3,51.55,-3.4,53.25)),
      'uk:northern-ireland':('Northern Ireland',(-7.5,54.3,-5.5,55.2)),
    }
    for k,(name,b) in fallback.items():
        parent='country:canada' if k.startswith('province:') else 'country:united-kingdom'
        polys[k].append(box(*b));meta[k]={'name':name,'parent':parent,'kind':'province' if k.startswith('province:') else 'uk','experimental':True}
    sources['fallback']={'dataset':'Hand-defined conservative interior rectangles intersected with existing country tags; partial coverage, not official administrative boundaries.'}
keys=list(polys);geoms=[shapely.union_all(polys[k]) for k in keys];index=STRtree(geoms);tags={};counts=collections.Counter()
ct=country_tags(rows)
for r,(country,_) in zip(rows,ct):
    coord=f"{float(r['lat']):.9f},{float(r['lon']):.9f}";parent='state:ca' if data['tags'].get(coord)=='ca' else country
    if parent not in ('state:ca','country:canada','country:united-kingdom'):continue
    pt=Point(float(r['lon']),float(r['lat']));hits={keys[i] for i in index.query(pt,predicate='covered_by') if meta[keys[i]]['parent']==parent}
    if len(hits)==1:k=hits.pop();tags[coord]=k;counts[k]+=1
for k,g in zip(keys,geoms):meta[k].update(bounds=extent(shapely.get_coordinates(g)),count=counts[k])
(ROOT/'data/subdivision-tags.json').write_text(json.dumps({'catalogSha256':data['catalogSha256'],'sources':sources,'regions':meta,'tags':tags},separators=(',',':'))+'\n')
app=ROOT/'mod/ui/modules/apps/BeamGuessr';bp=app/'regionBounds.json';bounds=json.loads(bp.read_text());bounds.update({k:v['bounds'] for k,v in meta.items()});bp.write_text(json.dumps(bounds,separators=(',',':'))+'\n');js=app/'app.js';s,n=re.subn(r'regionBounds=\{[^\n]*?\}, boundsLoaded=true',lambda _: 'regionBounds='+json.dumps(bounds,separators=(',',':'))+', boundsLoaded=true',js.read_text(),count=1);assert n==1;js.write_text(s)
print(len(tags),'classified locations',len([k for k in counts if counts[k]]),'populated subdivisions')
