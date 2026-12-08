local latest,debugData; local guessToggles=0;local guessToken; local teleports,roadChecks=0,0; local position={lat=0,lon=0,speed=0};local ready=true; local destination
beamngEarth_api={version=function()return 1,8 end,earthVersion=function()return 'mock' end,connected=function()return true end,ready=function()return ready end,inWorld=function()return true end,pose=function()return position end,gpsClear=function()end,teleport=function(a,b)teleports=teleports+1;destination={lat=a,lon=b,speed=0};ready=false;return true end}
beamngEarth_core={statusbar={enabled=true}}
guihooks={trigger=function(name,data)if name=='BeamGuessrState'then latest=data elseif name=='BeamGuessrDebug'then debugData=data elseif name=='BeamGuessrToggleGuess' then guessToggles=guessToggles+1;guessToken=data end end}
local resets=0;local commands={};local vehicle={reset=function(self)resets=resets+1 end,queueLuaCommand=function(self,cmd)commands[#commands+1]=cmd end,getPosition=function()return {} end};be={getPlayerVehicle=function()return vehicle end}
map={findClosestRoad=function()roadChecks=roadChecks+1;error('road search prohibited')end}
local stream={done=true,queued=0,groups=0,transitions=0,underLevel=-2,exactLevel=-2,underOld=false};beamngEarth_farfield={stats=function()return stream end}
local m=assert(loadfile(arg and arg[1] or '/tmp/beamguessr_packaged.lua'))()
assert(m.state().releaseMode=='traffic');assert(m.setReleaseMode('full'))
local function arrive() position=destination;ready=true;m.onBeamNGEarthTeleported(position);for i=1,3 do m.onUpdate(.5) end end
local allowed={}; local expectedCounts={}; local expectedTotal=0
local f=assert(io.open('/tmp/beamguessr_catalog_expected.tsv'));for line in f:lines() do local r,lat,lon=line:match('^(%a+)\t([^\t]+)\t([^\t]+)$');assert(r and tonumber(lat) and tonumber(lon));allowed[lat..','..lon]=r;expectedCounts[r]=(expectedCounts[r] or 0)+1;expectedTotal=expectedTotal+1 end;f:close()
assert(m.debugState().catalogCount==expectedTotal)
assert(expectedTotal==224659)
assert(m.enableLobby());stream.done=false;stream.queued=5;assert(not m.state().lobbyReady);stream.done=true;stream.queued=0;assert(m.state().lobbyReady);m.cancel()

for _,r in ipairs({'na','sa','eu','af','as','oc'}) do
 local before=teleports;local seen={};m.start(false,300,5,r,8);assert(latest.poolSize==expectedCounts[r] and latest.phase=='loading')
 for i=1,5 do
  assert(teleports==before+i and roadChecks==0)
  local k=string.format('%.9f,%.9f',destination.lat,destination.lon);assert(allowed[k]==r and not seen[k]);seen[k]=true
  arrive();assert(latest.phase=='driving' and not latest.vehicleLocked);m.guess(position.lat,position.lon,latest.attempt);assert(latest.total==5000*i)
  if i<5 then m.nextRound() end
 end
 assert(latest.phase=='finished');m.cancel()
end
-- Round loading telemetry follows real readiness, not a timer.
m.start(false,300,5,'world',8);assert(latest.phase=='loading' and not latest.loadChecks.destinationReady)
position=destination;ready=true;stream.done=false;stream.queued=14;stream.groups=2;stream.transitions=3;m.onUpdate(.5)
assert(latest.phase=='loading' and latest.loadChecks.destinationReady and not latest.loadChecks.terrainReady and latest.loadChecks.queued==14 and latest.loadChecks.groups==2 and latest.loadChecks.transitions==3 and latest.settling==0)
stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0;m.onUpdate(.5);assert(latest.loadChecks.terrainReady and latest.settling==1 and latest.phase=='loading')
m.onUpdate(.5);assert(latest.settling==2 and latest.phase=='loading');m.onUpdate(.5);assert(latest.phase=='driving');m.cancel()
print('Live readiness telemetry and unchanged three-sample gate passed')
-- Country options use only actual tagged coordinates, never fallback to worldwide.
local st=m.state();assert(st.regionCounts['country:united-states-of-america']>0 and st.regionCounts['country:united-kingdom']>0)
for _,id in ipairs({'country:united-states-of-america','country:united-kingdom'}) do
 local before=teleports; m.start(false,300,5,id,8);assert(latest.config.region==id and latest.phase=='loading');assert(latest.poolSize==st.regionCounts[id]);arrive();m.guess(position.lat,position.lon,latest.attempt);assert(latest.total==5000 and teleports==before+1);m.cancel()
end
m.start(false,300,5,'country:not-a-country',8);assert(latest.phase=='error' and latest.poolSize==0);m.cancel()
print('Country pools and unknown-region rejection passed')
local counts={};local numStates=0;for _,o in ipairs(st.countries) do if o.state then numStates=numStates+1;counts[o.id]=st.regionCounts[o.id] end end
assert(numStates==51 and counts['state:ca']==1777 and counts['state:tx']==1940 and counts['state:ak']==98 and counts['state:md']==720 and counts['state:ri']==60 and counts['state:dc']==60)
local function stateSeed(id)
  local cfg=m.state().config;cfg.region=id;cfg.rounds=5;cfg.cacheMode='off'
  local seed=m.saveSeed(cfg);assert(seed and #seed.locations==5 and seed.config.region==id)
  assert(m.loadSeed(seed));m.start(false,cfg.seconds,cfg.rounds,cfg.region,cfg.rangeKm,cfg.labels,cfg.skip,cfg.freecam,cfg.notes,cfg.roads,cfg.roadOnly,cfg.guessTarget,cfg.splash,cfg.resets,cfg.cacheMode,cfg.cacheRadius,cfg.cacheDelay,cfg.lightMap,cfg.confirmStart,cfg.firstPerson)
  assert(latest.poolSize==counts[id]);for i=1,5 do assert(destination.lat==seed.locations[i].lat and destination.lon==seed.locations[i].lon);arrive();m.guess(position.lat,position.lon,latest.attempt);if i<5 then m.nextRound() end end;assert(latest.phase=='finished');m.cancel()
end
for _,id in ipairs({'state:ca','state:tx','state:ak','state:hi','state:de','state:md','state:ri','state:dc'}) do stateSeed(id) end
m.start(false,300,5,'state:zz',8);assert(latest.phase=='error' and latest.poolSize==0);m.cancel()
print('State pools, fixed-state seed replay, unavailable state rejection passed')
local subdivisions=0;for _,o in ipairs(st.countries) do if o.kind then assert(o.experimental and o.parent and st.regionCounts[o.id]>0);counts[o.id]=st.regionCounts[o.id];subdivisions=subdivisions+1 end end
assert(subdivisions==69)
for _,id in ipairs({'county:06037','province:ca-bc','uk:england'}) do stateSeed(id) end
print('Experimental subdivision pools and seed replay passed')

print('Packaged catalog: 30 rounds across six regions, 30 teleports, zero road checks, exact fixed positions and scoring passed')
-- Main-menu launch requests Earth's actual level and changes the HUD only after readiness.
local world=false; local launchCalls=0; local layoutCalls=0
FS={fileExists=function(self,p)return p=='/levels/beamng_earth/info.json'end}
getMissionFilename=function()return world and '/levels/beamng_earth/main.level.json' or '' end
freeroam_freeroam={state={freeroamActive=false},startFreeroam=function(path)assert(path=='levels/beamng_earth/');launchCalls=launchCalls+1 end}
core_gamestate={state={state='freeroam',menuItems='freeroam',appLayout='beamngEarth'},loading=function()return not ready end,setGameState=function(state,layout,menu)assert(state=='freeroam' and layout=='beamGuessrGameplay' and menu=='freeroam');layoutCalls=layoutCalls+1;core_gamestate.state.appLayout=layout end}
local l=assert(loadfile('mod/lua/ge/extensions/beamGuessrLauncher.lua'))()
assert(l.launch() and not l.launch() and launchCalls==1);l.onUpdate(1);assert(layoutCalls==0)
world=true;ready=false;freeroam_freeroam.state.freeroamActive=true;l.onUpdate(1);assert(layoutCalls==0)
ready=true;l.onUpdate(1);l.onUpdate(1);assert(layoutCalls==1);assert(l.launch() and layoutCalls==1)
core_gamestate.state.appLayout='beamngEarth';l.onUpdate(1);assert(layoutCalls==2 and core_gamestate.state.appLayout=='beamGuessrGameplay')
core_gamestate.state.appLayout='beamGuessrBenchmarkHUD';assert(l.applyLayout() and layoutCalls==2);core_gamestate.state.appLayout='beamGuessrDiagnostics';assert(l.applyLayout() and layoutCalls==2)
core_gamestate.state.appLayout='customUser';l.onUpdate(3);assert(layoutCalls==2 and core_gamestate.state.appLayout=='customUser')
l.onUpdate(31);core_gamestate.state.appLayout='beamngEarth';l.onUpdate(3);assert(layoutCalls==2)
print('Menu launcher: clean HUD, late Earth layout recovery, custom layout preservation, bounded repair passed')
-- Actual Earth map entry points are blocked in loading/driving and restored at end.
local opens=0
local function openMap() opens=opens+1; return true end
beamngEarth_settings={toggleMap=openMap,uiOpen3d=openMap,navigate=openMap,MAP_ROUTE='beamngEarthMap',isMapOpen=function()return false end,mapTiles=function(list)assert(#list==1 and list[1][4]=='sat');return {'sat/1/0/0','satp/1/0/0'} end}
beamngEarth_map3d={enter=openMap,toggle=openMap,isActive=function()return false end}
freeroam_bigMapMode={enterBigMap=openMap,toggleBigMap=openMap};ui_router={navigate=openMap}
local function checkLocked()
 assert(beamngEarth_settings.toggleMap()==false and beamngEarth_settings.uiOpen3d()==false)
 assert(beamngEarth_settings.navigate('beamngEarthMap')==false and beamngEarth_settings.navigate('beamngEarthMap3d')==false)
 assert(beamngEarth_map3d.enter()==false and beamngEarth_map3d.toggle()==false)
 assert(freeroam_bigMapMode.enterBigMap()==false and freeroam_bigMapMode.toggleBigMap()==false and ui_router.navigate('beamngEarthMap3d')==false)
 assert(m.debugState().mapGuardCount==8)
end
local function checkRestored()
 assert(beamngEarth_settings.toggleMap==openMap and beamngEarth_settings.navigate==openMap and beamngEarth_map3d.enter==openMap and freeroam_bigMapMode.toggleBigMap==openMap and ui_router.navigate==openMap)
 assert(m.debugState().mapGuardCount==0)
end
m.start(false,300,5,'world',8);checkLocked();assert(opens==0 and guessToggles==0);arrive();checkLocked();assert(guessToggles==1 and guessToken==latest.attempt);m.onUpdate(.5);assert(freeroam_bigMapMode.toggleBigMap()==false and guessToggles==2);assert(beamngEarth_settings.navigate('menu')==true and opens==1)
beamngEarth_settings.mapTilePath=function(layer,z,x,y)return '/temp/beamngEarth/maptiles2/'..(layer=='sat' and '' or layer=='satp' and 'prov/' or layer..'/')..z..'/'..x..'/'..y..(layer=='labels' and '.png' or '.jpg') end
local r=m.mapTiles({{1,0,0,'sat'},{1,0,0,'satp'},{1,3,0,'sat'}});assert(r.available and #r.ready==2 and r.paths['sat/1/0/0']=='/temp/beamngEarth/maptiles2/1/0/0.jpg' and r.paths['satp/1/0/0']=='/temp/beamngEarth/maptiles2/prov/1/0/0.jpg')
beamngEarth_settings.mapTiles=function(list)assert(#list==2 and list[1][4]=='map' and list[2][4]=='labels');return {'map/1/0/0','labels/1/0/0'} end
r=m.mapTiles({{1,0,0,'map'},{1,0,0,'labels'},{1,0,0,'bogus'},{1,-1,0,'map'}});assert(r.available and #r.ready==2 and r.paths['map/1/0/0']=='/temp/beamngEarth/maptiles2/map/1/0/0.jpg' and r.paths['labels/1/0/0']=='/temp/beamngEarth/maptiles2/labels/1/0/0.png')
m.guess(position.lat,position.lon,latest.attempt);checkRestored();m.nextRound();checkLocked();m.cancel();checkRestored();ready=true
m.start(false,300,5,'world',8);checkLocked();m.onExtensionUnloaded();checkRestored();m.cancel();ready=true
m.start(false,300,5,'world',8);checkLocked();m.onClientEndMission();checkRestored();ready=true
print('Map guards: 2D/3D/stock/router blocked; unrelated routes, result, cancel, unload and mission cleanup passed; satellite and road bridge passed')
-- Initial menu launch allows slow readiness past its former 5 minute cap.
world=false;ready=false;assert(l.launch());l.onUpdate(301);world=true;l.onUpdate(300);ready=true;l.onUpdate(1);assert(core_gamestate.state.appLayout=='beamGuessrGameplay')
print('Initial launch: recovery after former five-minute deadline passed')
-- Direct first-round coordinate is resolved through Earth's startup place lookup.
world=false;ready=false;local before=teleports;local launchPlan
extensions={beamGuessr=m};local li={chosen=function()return 'default'end,placeId=function()return nil end};local ps={find=function()return nil end}
local originalChosen,originalFind=li.chosen,ps.find
package.loaded['beamngEarth/levelinfo']=li;package.loaded['beamngEarth/places']=ps
local newVehicle={reset=vehicle.reset,queueLuaCommand=vehicle.queueLuaCommand,getPosition=vehicle.getPosition,getJBeamFilename=function()return 'covet'end}
local currentVehicle=vehicle;be.getPlayerVehicle=function()return currentVehicle end
core_vehicles={getModelList=function()return {models={{key='covet',Name='Covet'}}}end,getConfigList=function()return {configs={{model_key='covet',key='base'}}}end,replaceVehicle=function(model,opts)assert(model=='covet' and opts.config=='base');currentVehicle=newVehicle;return true end}
freeroam_freeroam.startFreeroam=function(path)assert(path=='levels/beamng_earth/');launchPlan=ps.find(li.placeId(li.chosen()));assert(launchPlan and launchPlan.lat);world=true end
l.vehicleList();assert(l.launch({region='country:united-states-of-america',seconds=300,rounds=5,rangeKm=8},'covet','base'));assert(launchPlan and teleports==before)
position={lat=launchPlan.lat,lon=launchPlan.lon,speed=0};ready=true;l.onUpdate(1);assert(currentVehicle==newVehicle and teleports==before);l.onUpdate(1);assert(latest.startupGate and l.hudReady(latest.attempt)==nil);l.onUpdate(1);assert(latest.phase=='loading' and latest.round==1 and latest.remaining==300 and latest.config.region=='country:united-states-of-america');assert(li.chosen==originalChosen and ps.find==originalFind);for i=1,3 do m.onUpdate(.5)end;assert(latest.phase=='driving' and latest.remaining==300 and teleports==before);m.guess(position.lat,position.lon,latest.attempt);assert(latest.total==5000);m.nextRound();assert(teleports==before+1);m.cancel();ready=true
print('Direct startup: verified US coordinate, vehicle selection, restored hooks, zero first-round extra teleports, full timer and normal next round passed')
-- First-round load gate remains closed until the chosen vehicle is ready.
world=false;ready=false;before=teleports;currentVehicle=vehicle
assert(l.launch({region='country:united-states-of-america',seconds=300,rounds=5,rangeKm=8},'covet','base'))
l.onUpdate(1);for i=1,50 do m.onUpdate(.5)end;assert(latest.phase=='loading' and latest.remaining==300 and latest.vehicleLocked and teleports==before)
l.cancel();assert(latest.phase=='idle' and not latest.vehicleLocked and li.chosen==originalChosen and ps.find==originalFind)
-- If Earth ignores the startup hook, redirect once to the same selected target.
world=false;ready=false;before=teleports;freeroam_freeroam.startFreeroam=function()world=true end
assert(l.launch({region='country:united-states-of-america',seconds=300,rounds=5,rangeKm=8},'',''))
position={lat=0,lon=0,speed=0};ready=true;l.onUpdate(1);assert(teleports==before+1 and latest.phase=='loading');l.onUpdate(1);assert(teleports==before+1);position=destination;ready=true;l.onUpdate(1);l.hudReady(latest.attempt);l.onUpdate(1);for i=1,3 do m.onUpdate(.5) end;assert(latest.phase=='driving' and latest.round==1 and latest.remaining==300 and teleports==before+1);m.cancel()
print('Startup gate: slow loading, cancellation and one-time redirect fallback passed')
-- Terminal initial location failure can be replaced even before Earth reports ready.
world=false;ready=false;before=teleports;local fault='mock terminal failure';beamngEarth_core._state=function()return {loadingFault=fault}end
assert(l.launch({region='country:united-states-of-america',seconds=300,rounds=5,rangeKm=8},'',''));l.onUpdate(1);assert(teleports==before+1 and latest.phase=='loading' and latest.round==1 and latest.remaining==300);fault=nil;position=destination;ready=true;l.onUpdate(1);l.hudReady(latest.attempt);l.onUpdate(1);for i=1,3 do m.onUpdate(.5)end;assert(latest.phase=='driving' and latest.total==0 and latest.round==1);m.cancel();beamngEarth_core._state=nil
print('Terminal first-round location failure: replacement without round or score loss passed')

-- Direct vehicle selector capture: no world start until settings confirmed.
world=false;ready=false;local requestedRoute;local nativeStarts=0
ui_router.navigate=function(route)requestedRoute=route;return true end
freeroam_freeroam.startFreeroam=function(path)assert(path=='levels/beamng_earth/');nativeStarts=nativeStarts+1;launchPlan=ps.find(li.placeId(li.chosen()));world=true;return true end
local originalNative=core_vehicles.replaceVehicle
assert(l.beginNativeVehicle());assert(requestedRoute=='menu.vehiclesnew');assert(core_vehicles.replaceVehicle('covet',{config='base'}));assert(nativeStarts==0 and not world and core_vehicles.replaceVehicle==originalNative);l.onUpdate(0);assert(requestedRoute=='menu.beamguessr');assert(l.nativeVehicleStep());
currentVehicle=vehicle;assert(l.launch({region='country:united-states-of-america',seconds=300,rounds=5,rangeKm=8,confirmStart=true},'','',true));assert(nativeStarts==1 and launchPlan);position={lat=launchPlan.lat,lon=launchPlan.lon,speed=0};ready=true;l.onUpdate(1);l.onUpdate(1);assert(requestedRoute=='play' and latest.startupGate);for i=1,10 do m.onUpdate(.5)end;assert(latest.remaining==300 and not latest.awaitingBegin);l.hudReady(latest.attempt-1);l.onUpdate(1);assert(latest.startupGate);l.hudReady(latest.attempt);l.onUpdate(1);for i=1,3 do m.onUpdate(.5)end;assert(latest.awaitingBegin and latest.remaining==300);assert(m.confirmRound(latest.attempt));m.onUpdate(.5);assert(latest.phase=='driving');m.cancel();
world=false;ui_router.navigate=function()return false end;assert(not l.beginNativeVehicle());assert(core_vehicles.replaceVehicle==originalNative);l.vehicleList();assert(l.selectCatalogVehicle('covet','base'));assert(not l.selectCatalogVehicle('missing','base'));l.clearNativeVehicle()
print('Direct selector capture, fallback selection, restored stock functions and HUD acknowledgement passed')

-- Installed native wizard contract: load settings, setSpawnPoint, navigate to
-- the registered vehicles route. The stock by-name start calls a private
-- start function (not the exported startFreeroam).
world=false;ready=false;currentVehicle=newVehicle;local routeSeen;local nativeOptions={'covet',{config='base',color='blue'}};local stockArgs
local initialized,selectedEarth=false,false
core_levels={getLevelByName=function(name)assert(name=='beamng_earth');return {levelName=name,defaultSpawnPointName='earth_default'}end}
freeroam_freeroamConfigurator={getConfiguration=function()initialized=true;return {}end,setSpawnPoint=function(name,spawn)assert(initialized and name=='beamng_earth' and spawn=='earth_default');selectedEarth=true end}
ui_router.navigate=function(r)assert(r=='menu.freeroamLevels.vehicles' or r=='play');if r~='play' then assert(selectedEarth) end;routeSeen=r;return {success=true} end
local nativeStart=function(path)error('stock by-name launch must not use the exported function')end
local nativeByName=function(name,spawn,delay,opts,custom)assert(name=='beamng_earth' and spawn=='earth_default' and delay==nil and opts==nativeOptions and custom=='keep');stockArgs=opts;launchPlan=ps.find(li.placeId(li.chosen()));world=true;return true end
freeroam_freeroam.startFreeroam=nativeStart;freeroam_freeroam.startFreeroamByName=nativeByName
assert(l.openLobbyWizard());assert(routeSeen=='menu.freeroamLevels.vehicles' and not world);assert(freeroam_freeroam.startFreeroamByName('beamng_earth','earth_default',nil,nativeOptions,'keep'));assert(stockArgs==nativeOptions and freeroam_freeroam.startFreeroam==nativeStart and freeroam_freeroam.startFreeroamByName==nativeByName and launchPlan.lat==37.746848972 and launchPlan.lon==-119.590367813)
local before=teleports;l.onUpdate(1);assert(teleports==before);position={lat=launchPlan.lat,lon=launchPlan.lon,speed=0};ready=true;l.onUpdate(1);assert(routeSeen=='play' and latest.lobby and latest.round==0 and latest.phase=='idle' and latest.total==0 and currentVehicle==newVehicle and teleports==before);assert(li.chosen==originalChosen and ps.find==originalFind)
local profile=m.debugState().profiler;local lp=profile.history[#profile.history];assert(lp.kind=='Lobby' and lp.launcherSeconds>=1 and lp.launcherSeconds<=2 and lp.outcome=='Ready');assert(lp.resources and lp.resources.samples>=2 and lp.resources.peakMiB>=lp.resources.firstMiB and lp.startedUnix and lp.endedUnix>=lp.startedUnix)
m.cancel();world=false;ready=false;ui_router.navigate=function(r)routeSeen=r;return r=='menu' end;assert(l.openLobbyWizard());assert(routeSeen=='menu' and freeroam_freeroam.startFreeroamByName~=nativeByName);l.cancelLobby();assert(freeroam_freeroam.startFreeroamByName==nativeByName and freeroam_freeroam.startFreeroam==nativeStart)
ui_router.navigate=function()return false end;assert(not l.openLobbyWizard());assert(freeroam_freeroam.startFreeroam==nativeStart and freeroam_freeroam.startFreeroamByName==nativeByName)
print('Verified native wizard contract: direct Earth vehicle step, by-name start, original arguments, Yosemite, unscored lobby and fallback cleanup passed')

-- Early lobby handoff and manual start do not require full welcome scenery.
do
  world=false;ready=false;stream.done=false;stream.queued=12
  local core={anchorId=91,pending={purpose='teleport'}};beamngEarth_core._state=function()return core end
  local oldLoading=core_gamestate.loading;local nativeLoading=true;core_gamestate.loading=function()return nativeLoading end
  assert(l.armLobby());assert(freeroam_freeroam.startFreeroamByName('beamng_earth','earth_default',nil,nativeOptions,'keep'))
  position={lat=launchPlan.lat,lon=launchPlan.lon,speed=0};l.onUpdate(1);assert(not latest.lobby)
  nativeLoading=false;l.onUpdate(1);assert(latest.lobby and not latest.lobbyReady and not latest.lobbyStartReady);assert(m.configureLobby('na',true,'off',1,0))
  local blocked=teleports;ready=true;m.start(false,300,1,'na',0);assert(teleports==blocked);ready=false;core.pending=nil;l.onUpdate(1);assert(latest.lobby and not latest.lobbyStartReady)
  local n=teleports;m.start(false,300,1,'na',0);assert(teleports==n)
  ready=true;core.rebasing=true;m.start(false,300,1,'na',0);assert(teleports==n)
  core.rebasing=false;assert(m.state().lobbyStartReady and not latest.lobbyReady);m.start(false,300,1,'na',0);assert(teleports==n+1 and latest.phase=='loading')
  local profiles=m.debugState().profiler.history;local lp=profiles[#profiles];assert(lp.kind=='Lobby' and lp.outcome=='Started before full welcome scenery' and lp.lobbyStartAt~=nil)
  m.cancel();core_gamestate.loading=oldLoading;beamngEarth_core._state=nil;ready=true;stream.done=true;stream.queued=0
  print('Early lobby handoff, pending/rebase protection, manual start before full scenery and timing marker passed')
end

-- The extension may fail compilation/loading in the game runtime. The launcher
-- must not index nil, report readiness, or repeatedly attempt a failed handoff.
do
  local saved=extensions;local attempts=0;local lobbyEvent
  local oldTrigger=guihooks.trigger
  guihooks.trigger=function(name,data) if name=='BeamGuessrLobbyState' then lobbyEvent=data end;oldTrigger(name,data) end
  ui_router.navigate=function()return true end
  for _,throw in ipairs({false,true}) do
    world=false;ready=false;extensions={load=function()attempts=attempts+1;if throw then error('simulated compile error') end end}
    assert(l.armLobby());assert(freeroam_freeroam.startFreeroamByName('beamng_earth','earth_default',nil,nativeOptions,'keep'))
    position={lat=launchPlan.lat,lon=launchPlan.lon,speed=0};ready=true
    l.onUpdate(1);assert(lobbyEvent.stage=='error');local n=attempts;l.onUpdate(1);assert(attempts==n)
    assert(li.chosen==originalChosen and ps.find==originalFind)
  end
  assert(attempts==2);extensions=saved
  -- Also exercise fallback redirect when the Earth startup hook is ignored.
  world=false;ready=false;assert(l.armLobby());assert(freeroam_freeroam.startFreeroamByName('beamng_earth','earth_default',nil,nativeOptions,'keep'))
  position={lat=0,lon=0,speed=0};ready=true;local n=teleports;l.onUpdate(1);assert(teleports==n+1 and destination.lat==37.746848972 and destination.lon==-119.590367813)
  position=destination;ready=true;l.onUpdate(1);assert(latest.lobby and lobbyEvent.stage=='ready' and teleports==n+1);m.cancel()
  guihooks.trigger=oldTrigger
  print('Missing/throwing extension load handled without nil crash; explicit welcome redirect passed')
end
-- Legacy LuaJIT builds permit 60 captured variables per function. Lua 5.4
-- counts _ENV too; require <= 60 including it for conservative headroom.
do
  local visited={};local maximum=0
  local function walk(v)
    if visited[v] then return end;visited[v]=true
    if type(v)=='function' then
      local info=debug.getinfo(v,'Su');if info.what=='C' then return end
      maximum=math.max(maximum,info.nups)
      assert(info.nups<=60,('Too many captured variables: line %d (%d)'):format(info.linedefined,info.nups))
      for i=1,info.nups do local k,uv=debug.getupvalue(v,i);if k~='_ENV' and (type(uv)=='function' or type(uv)=='table') then walk(uv) end end
    elseif type(v)=='table' then
      for _,item in pairs(v) do if type(item)=='function' or type(item)=='table' then walk(item) end end
    end
  end
  walk(m);walk(l);print('Closure budget check passed; maximum captured variables (including _ENV): '..maximum)
end

-- A non-perfect guess must be scored using the selected region, including seeds.
for _,id in ipairs({'world','state:ca','county:06007'}) do
 local cfg=m.state().config;cfg.region=id;cfg.rounds=1;cfg.cacheMode='off'
 local seed=m.saveSeed(cfg);assert(seed and m.loadSeed(seed))
 local c=seed.config;m.start(false,c.seconds,c.rounds,c.region,c.rangeKm,c.labels,c.skip,c.freecam,c.notes,c.roads,c.roadOnly,c.guessTarget,c.splash,c.resets,c.cacheMode,c.cacheRadius,c.cacheDelay,c.lightMap,c.confirmStart,c.firstPerson,c.home)
 arrive();assert(latest.phase=='driving');local lat,lon=position.lat,position.lon;local guessLat=lat+0.05;if guessLat>90 then guessLat=lat-0.05 end
 m.guess(guessLat,lon,latest.attempt);assert(latest.phase=='finished' and latest.total==m.score(m.distanceKm(lat,lon,guessLat,lon),id));m.cancel()
end
print('Imported seeds use selected regional scoring in actual round submission')
