import sys,tempfile,zipfile,contextlib,io
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'tools'))
from build_catalog import make_catalog,package
anchors=[{'region':'na','name':'Test','lat':'40','lon':'-100'},{'region':'eu','name':'No road','lat':'50','lon':'20'}]
def road_spot(md,lat,lon,radius_m):
    if lon>0:return None
    return lat+.001,lon+.001,'primary'
with contextlib.redirect_stdout(io.StringIO()):rows=make_catalog(anchors,road_spot,None,2)
assert len(rows)==2 and all(r['region']=='na' for r in rows)
assert float(rows[0]['lat'])==40.001 and float(rows[0]['lon'])==-99.999
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'fixture.zip';package(rows,p,{'fixture':True})
    with zipfile.ZipFile(p) as z:
        s=z.read('lua/ge/extensions/beamGuessr.lua').decode()
        assert '40.001000000,-99.999000000' in s and '50.000000000,20.000000000' not in s
        assert 'beamguessr/catalog-provenance.json' in z.namelist()
print('Catalog filtering, snapping interface, and static ZIP packaging passed (mock data only)')
