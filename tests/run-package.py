# Run Lua 5.4 through its shared library (no third-party Python packages needed).
import ctypes as c, ctypes.util, os, csv, tempfile
from pathlib import Path
os.chdir(Path(__file__).resolve().parents[1])
l=c.CDLL(ctypes.util.find_library('lua5.4') or 'liblua5.4.so.0')
l.luaL_newstate.restype=c.c_void_p
s=l.luaL_newstate()
l.luaL_openlibs.argtypes=[c.c_void_p];l.luaL_openlibs(s)
l.luaL_loadfilex.argtypes=[c.c_void_p,c.c_char_p,c.c_char_p];l.luaL_loadfilex.restype=c.c_int
l.lua_pcallk.argtypes=[c.c_void_p,c.c_int,c.c_int,c.c_int,c.c_longlong,c.c_void_p];l.lua_pcallk.restype=c.c_int
l.lua_tolstring.argtypes=[c.c_void_p,c.c_int,c.c_void_p];l.lua_tolstring.restype=c.c_char_p
l.lua_close.argtypes=[c.c_void_p]
with open('data/roads.csv',encoding='utf-8-sig',newline='') as f, open('/tmp/beamguessr_catalog_expected.tsv','w') as o:
    for row in csv.DictReader(f): o.write(f"{row['region']}\t{float(row['lat']):.9f}\t{float(row['lon']):.9f}\n")
r=l.luaL_loadfilex(s,b'tests/package-test.lua',None) or l.lua_pcallk(s,0,0,0,0,None)
if r: print(l.lua_tolstring(s,-1,None).decode());l.lua_close(s);raise SystemExit(1)
l.lua_close(s)
