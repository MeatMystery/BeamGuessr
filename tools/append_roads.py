"""Append collector exports, retaining original rows and ordering; validate combined output."""
import argparse, csv, json
from pathlib import Path
from import_roads import validate

def merge(base, incoming, output):
    seen=set(); ids=set(); counts={'original':0,'incoming':0,'added':0,'duplicates':0}
    with base.open(encoding='utf-8-sig',newline='') as a, incoming.open(encoding='utf-8-sig',newline='') as b, output.open('w',encoding='utf-8',newline='') as o:
        readers=[csv.DictReader(a),csv.DictReader(b)]
        if readers[0].fieldnames!=readers[1].fieldnames: raise ValueError('CSV headers differ')
        w=csv.DictWriter(o,fieldnames=readers[0].fieldnames);w.writeheader()
        for index,reader in enumerate(readers):
            for r in reader:
                counts['incoming' if index else 'original']+=1
                key=(round(float(r['lat']),9),round(float(r['lon']),9));fid=(r['source'],r['release'],r['feature_id'])
                if key in seen or fid in ids:
                    if not index:raise ValueError('Duplicate in original catalog')
                    counts['duplicates']+=1;continue
                seen.add(key);ids.add(fid);w.writerow(r)
                if index:counts['added']+=1
    rows,meta=validate(output)
    counts['total']=len(rows);return counts,meta

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('base',type=Path);p.add_argument('incoming',type=Path);p.add_argument('output',type=Path);args=p.parse_args()
    if args.output.resolve() in (args.base.resolve(),args.incoming.resolve()):p.error('Use a separate output path')
    counts,meta=merge(args.base,args.incoming,args.output);print(json.dumps({'merge':counts,'validation':meta},indent=2))
