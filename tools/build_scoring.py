#!/usr/bin/env python3
"""Bake regional scoring from the public map boundary extents, never spawn positions."""
import json, math, itertools, re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def distance(a,b):
    x,y=map(math.radians,a);u,v=map(math.radians,b)
    h=math.sin((v-y)/2)**2+math.cos(y)*math.cos(v)*math.sin((u-x)/2)**2
    return 12742*math.asin(math.sqrt(max(0,min(1,h))))
def span(b):
    w,s,e,n=b
    # Include the equator (if contained) and intermediate longitude samples so
    # wide and antimeridian-crossing envelopes do not collapse to a short arc.
    xs=[w+(e-w)*i/8 for i in range(9)]
    ys=[s,n,max(s,min(0,n))]
    return max(distance(a,c) for a,c in itertools.combinations(itertools.product(xs,ys),2))
def build():
    bounds=json.loads((ROOT/'mod/ui/modules/apps/BeamGuessr/regionBounds.json').read_text())
    out={'world':(10000,4000)}
    for key,b in sorted(bounds.items()):
        if key in ('na','sa','eu','af','as','oc'): r,lo,hi=5000,1500,3000
        elif key.startswith('county:'):r,lo,hi=100,2,100
        else:r,lo,hi=1000,20,2000
        out[key]=(r,max(lo,min(hi,math.floor(span(b)/2+.5))))
    p=ROOT/'mod/lua/ge/extensions/beamGuessr.lua';t=p.read_text()
    block='-- BEGIN REGIONAL SCORING\nM.scoringByRegion = {\n'+''.join(f'  ["{k}"]={{radiusM={r},zeroKm={z}}},\n' for k,(r,z) in sorted(out.items()))+'}\n-- END REGIONAL SCORING'
    t,n=re.subn(r'-- BEGIN REGIONAL SCORING.*?-- END REGIONAL SCORING',lambda _:block,t,flags=re.S);assert n==1;p.write_text(t)
    return out
if __name__=='__main__':build()
