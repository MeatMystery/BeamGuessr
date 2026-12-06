"""Build offline subdivision linework from installed basemap-data 2.0.0 (LGPL-3.0-or-later).
Source GSHHG 2.3.6/GMT; see DATA_LICENSE.md. Optional build dependency basemap.
"""
import json
from pathlib import Path
from mpl_toolkits.basemap import Basemap
m=Basemap(projection='cyl',resolution='i')
m.drawstates()
rows=[]
for seg in m.statesegs:
    pts=[[round(float(x),5),round(float(y),5)] for x,y in seg]
    if len(pts)<2: continue
    xs,ys=zip(*pts)
    rows.append([min(xs),min(ys),max(xs),max(ys),pts])
path=Path(__file__).resolve().parents[1]/'mod/ui/modules/apps/BeamGuessr/borders.json'
path.write_text(json.dumps(rows,separators=(',',':')))
print(len(rows),'lines',sum(len(r[4]) for r in rows),'vertices',path.stat().st_size,'bytes')
