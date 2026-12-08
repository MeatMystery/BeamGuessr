local latest,debugData; local teleports,roadChecks=0,0; local position={lat=0,lon=0,speed=0};local ready=true; local destination
beamngEarth_api={version=function()return 1,8 end,earthVersion=function()return 'mock' end,connected=function()return true end,ready=function()return ready end,inWorld=function()return true end,pose=function()return position end,gpsClear=function()end,teleport=function(a,b)teleports=teleports+1;destination={lat=a,lon=b,speed=0};ready=false;return true end}
beamngEarth_core={statusbar={enabled=true}}
guihooks={trigger=function(name,data)if name=='BeamGuessrState'then latest=data elseif name=='BeamGuessrDebug'then debugData=data end end}
local resets=0;local commands={};local vehicle={reset=function(self)resets=resets+1 end,queueLuaCommand=function(self,cmd)commands[#commands+1]=cmd end,getPosition=function()return {} end};be={getPlayerVehicle=function()return vehicle end}
map={findClosestRoad=function()roadChecks=roadChecks+1;error('road search prohibited')end}
local stream={done=true,queued=0,groups=0,transitions=0,underLevel=-2,exactLevel=-2,underOld=false};beamngEarth_farfield={stats=function()return stream end}
local f=assert(io.open('mod/lua/ge/extensions/beamGuessr.lua'));local src=f:read('*a');f:close()
local empty=assert(load(src))();empty.start(false);assert(latest.phase=='error' and teleports==0 and latest.poolSize==0);empty.cancel()
-- Synthetic fixture only; never inserted into release ZIP.
local m=assert(load((src:gsub('%-%- BEGIN VERIFIED ROADS','-- BEGIN VERIFIED ROADS\n{10,20,\'na\'}, {11,21,\'na\'}, {12,22,\'na\'}, {13,23,\'na\'}, {14,24,\'na\'}, {30,40,\'eu\'},'))))();
assert(m.state().releaseMode=='traffic');assert(m.setReleaseMode('full'))
-- Region-scaled scoring thresholds and monotonic decay.
for region,v in pairs(m.scoringByRegion) do
 local r,z=v.radiusM/1000,v.zeroKm
 assert(m.score(0,region)==5000 and m.score(r,region)==5000)
 assert(m.score(r+0.000001,region)<5000 and m.score(z,region)==0)
 local prev=5000
 for i=0,1000 do local points=m.score(r+(z-r)*i/1000,region);assert(points<=prev and points>=0 and points%1==0);prev=points end
end
assert(m.score(10)==5000 and m.score(10.000001)==4999)
assert(m.score(5,'eu')==5000 and m.score(5.001,'eu')<5000)
assert(m.score(1,'state:ca')==5000 and m.score(1.001,'state:ca')<5000)
assert(m.score(.1,'county:06075')==5000 and m.score(.101,'county:06075')<5000)
assert(m.score(100,'state:ri')==0 and m.score(100,'state:ca')>0)
print('Region scoring thresholds, monotonicity and size scaling passed')
local function advance(n)for i=1,n do m.onUpdate(.5)end end
local function arrive()position=destination;ready=true;m.onBeamNGEarthTeleported(position);advance(3)end
local seen={};m.start(false,300,5,'na',8);assert(latest.config.home and latest.phase=='loading' and latest.config.splash and latest.config.cacheMode=='off' and latest.poolSize==5);assert(teleports==1);advance(5);assert(latest.elapsed==0 and latest.vehicleLocked)
stream.queued=1;stream.done=false;position=destination;ready=true;advance(8);assert(latest.phase=='loading' and latest.remaining==300);stream.queued=0;stream.done=true;advance(3);assert(latest.phase=='driving' and not latest.vehicleLocked and latest.remaining==300)
for i=1,5 do local key=position.lat;assert(key>=10 and key<=14 and position.lon==key+10 and not seen[key]);seen[key]=true;assert(teleports==i and roadChecks==0);m.onBeamNGEarthTeleported(position);assert(latest.phase=='driving');m.guess(position.lat,position.lon,latest.attempt);assert(latest.total==i*5000);if i<5 then m.nextRound();arrive()end end
assert(latest.phase=='finished');m.cancel();assert(latest.phase=='idle')
m.start(false,120,1,'eu',0,true,true,false,true,true,true,'current',false);assert(not latest.config.splash and destination.lat==30 and destination.lon==40);arrive();position={lat=30.001,lon=40,speed=0};m.setPin(30.001,40,latest.attempt);m.onUpdate(120);assert(latest.phase=='finished' and latest.total==5000);m.cancel()
m.start(false,0,1,'oc',0,true,true,true,true,true,false,'start',true);assert(latest.config.region=='world' and not latest.config.roadOnly and latest.phase=='loading');assert(math.abs(destination.lat)<=90 and math.abs(destination.lon)<=180);m.cancel();assert(not latest.vehicleLocked and commands[#commands]:find('setFreeze%(0%)'))
ready=true;m.start(false,0,1,'oc');assert(latest.phase=='error');m.cancel();assert(m.debugState().catalogCount==6);print('Strict static catalog, empty-region guard, no retries, readiness, scoring, random mode and cancellation passed')
-- A slow road worker must not end a round or force an early start.
ready=true; stream.done=false;stream.queued=14;local before=teleports
m.start(false,300,1,'na',8);position=destination;ready=true
advance(362);assert(latest.phase=='loading' and latest.slowLoading and latest.vehicleLocked and latest.remaining==300 and latest.loading>180 and teleports==before+1)
advance(1440);assert(latest.phase=='loading' and latest.remaining==300 and latest.loading>900 and teleports==before+1)
stream.done=true;stream.queued=0;advance(3);assert(latest.phase=='driving' and latest.remaining==300 and not latest.vehicleLocked and not latest.slowLoading)
m.cancel();ready=true;stream.done=false;stream.queued=1;m.start(false,300,1,'na',8);advance(400);assert(latest.phase=='loading' and latest.slowLoading);m.cancel();assert(latest.phase=='idle' and not latest.vehicleLocked and not latest.slowLoading)
print('Slow load: over 15 minutes, no timeout or re-teleport, normal timer, and cancel cleanup passed')
-- Skips count as completed rounds, regardless of pin, with no implicit teleport.
ready=true;stream.done=true;stream.queued=0
m.start(false,300,3,'na',8);arrive();local before=teleports;local token=latest.attempt
m.setPin(position.lat,position.lon,token);m.skip(token)
assert(latest.phase=='result' and #latest.results==1 and latest.results[1].score==0 and latest.results[1].noGuess and latest.results[1].reason=='skipped' and latest.pin==nil and latest.total==0 and teleports==before)
m.skip(token);assert(#latest.results==1 and teleports==before)
m.nextRound();assert(latest.round==2 and teleports==before+1);arrive();m.skip(token);assert(latest.phase=='driving');m.guess(position.lat,position.lon,latest.attempt);assert(latest.total==5000)
m.nextRound();arrive();m.skip(latest.attempt);assert(latest.phase=='finished' and #latest.results==3 and latest.total==5000 and latest.results[3].score==0);m.nextRound();assert(teleports==before+2);m.cancel()
m.start(false,300,1,'na',8,true,false);arrive();m.skip(latest.attempt);assert(latest.phase=='driving' and #latest.results==0);m.cancel()
print('Skip: consumes round, ignores pin, preserves total, no extra teleport, final round, duplicate/stale requests and disabled skips passed')
-- Failures are not voluntary skips. Preserve existing results and retry in region.
local core={anchorId=1};beamngEarth_core._state=function()return core end
local originalTeleport=beamngEarth_api.teleport
local refuse=false
beamngEarth_api.teleport=function(a,b)
 if refuse then teleports=teleports+1;destination={lat=a,lon=b};return false,'test refusal' end
 core.pending={purpose='teleport'};core.loadingFault=nil;return originalTeleport(a,b)
end
local function completeCore() core.anchorId=core.anchorId+1;core.pending=nil;core.loadingFault=nil;arrive() end
local function failCore() core.pending=nil;core.loadingFault='import';ready=true;m.onUpdate(.5) end
ready=true; m.start(false,300,5,'na',8);completeCore();m.guess(position.lat,position.lon,latest.attempt)
m.nextRound();local failed=destination.lat;local before=teleports;failCore();assert(latest.phase=='loading' and latest.round==2 and latest.replacements==1 and latest.total==5000 and #latest.results==1 and latest.remaining==300 and latest.vehicleLocked)
ready=false;advance(20);assert(teleports==before and latest.phase=='loading');ready=true;advance(6);assert(teleports==before+1 and destination.lat~=failed and latest.round==2 and latest.remaining==300)
completeCore();m.guess(position.lat,position.lon,latest.attempt);assert(latest.total==10000 and #latest.results==2);m.cancel()
-- Refusals get the same bounded retry path, with no recursion or scoring.
ready=true;core.loadingFault=nil;refuse=true;m.start(false,300,5,'na',8);before=teleports
assert(latest.replacements==1 and latest.phase=='loading');advance(20);assert(teleports==before+3 and latest.phase=='error' and #latest.results==0 and latest.total==0 and not latest.vehicleLocked);m.cancel();refuse=false
-- A pending internal Earth retry must not cause a second teleport.
ready=true;core.loadingFault=nil;m.start(false,300,5,'na',8);before=teleports;core.pending=nil;core.teleportRetry={};advance(400);assert(teleports==before and latest.phase=='loading' and latest.replacements==0);core.teleportRetry=nil;core.pending=nil;ready=true;position={lat=0,lon=0,speed=0};m.onUpdate(.5);assert(latest.replacements==1);m.cancel();advance(10);assert(teleports==before and latest.phase=='idle')
print('Failure recovery: preserved score/round, distinct replacement, readiness wait, refusal cap, internal retry protection, abandoned request and cancel passed')
-- Next-round cache: use Earth normal background area jobs, keep selected point,
-- do not queue before readiness, during loading, or on final round.
local areas={{id='user',name='My saved area'}};local additions,deletions=0,0;local cachedLat,cachedLon
beamngEarth_settings={
 uiAreaAdd=function(s,w,n,e,name,mode,fast)
   assert(latest.phase=='driving' and mode=='world' and fast==false)
   additions=additions+1;cachedLat=(s+n)/2;cachedLon=(w+e)/2
   assert(math.abs(n-s-4/111.2)<1e-9)
   areas[#areas+1]={id='test'..additions,name=name,state='queued'};return {id=additions}
 end,
 uiAreas=function()return {areas=areas}end,
 uiAreaResult=function()return {ok=true}end,
 uiAreaCmd=function(id,op)assert(op=='delete' and id~='user');for i=#areas,1,-1 do if areas[i].id==id then table.remove(areas,i);deletions=deletions+1 end end;return {id=999}end
}
local filterActive=false;local blocked={};local homeBlocked=false
core_input_actionFilter={createActionTemplate=function(groups)assert(groups[1]=='resetPhysics');return {'recover_vehicle'}end,setGroup=function(name,actions)if name=='beamGuessrHomeBlocked' then assert(actions[1]=='loadHome' and actions[2]=='saveHome') else assert(name=='beamGuessrResetBlocked');blocked=actions end end,addAction=function(player,name,on)assert(player==0);if name=='beamGuessrHomeBlocked' then homeBlocked=on else assert(name=='beamGuessrResetBlocked');filterActive=on end end}
ready=true;core.loadingFault=nil;core.pending=nil;stream.done=false;stream.queued=2
m.start(false,300,3,'na',8,true,true,false,true,true,true,'start',true,false,'world',2,5,true)
position=destination;ready=true;core.pending=nil;advance(24);assert(additions==0 and latest.phase=='loading' and not filterActive)
stream.done=true;stream.queued=0;advance(3);assert(latest.phase=='driving' and filterActive and #blocked>1)
advance(8);assert(additions==0);stream.done=false;stream.queued=1;advance(12);assert(additions==0);stream.done=true;stream.queued=0;advance(6);assert(additions==1 and latest.cacheStatus and latest.config.lightMap)
advance(20);assert(additions==1);local lat,lon=cachedLat,cachedLon
m.guess(position.lat,position.lon,latest.attempt);assert(latest.phase=='result' and not filterActive and deletions==0 and #areas==2);advance(8);assert(additions==1 and deletions==0)
m.nextRound();assert(math.abs(destination.lat-lat)<1e-8 and math.abs(destination.lon-lon)<1e-8 and additions==1 and deletions==0)
assert(m.debugState().profiler.active.cacheStatus=='Next round: queued' and m.debugState().profiler.active.cacheSeconds>0)
completeCore();advance(16);assert(additions==2 and filterActive and deletions==1);m.cancel();assert(not filterActive and deletions==2 and #areas==1)
ready=true;core.pending=nil;m.start(false,300,1,'na',8,true,true,false,true,true,true,'start',true,true,'world',2,0);completeCore();advance(20);assert(additions==2 and not filterActive);m.cancel()
ready=true;core.pending=nil;m.start(false,300,3,'na',8,true,true,false,true,true,true,'start',true,true,'off');completeCore();advance(20);assert(additions==2 and not filterActive);m.cancel()
print('Next-round cache: ready/quiet/delay gate, single job, exact next spawn, cleanup, no final or disabled job; reset filter and restoration passed')

-- Manual round start: reject early/stale clicks, hold time, revalidate scenery,
-- and never queue cache before the player begins.
ready=true;core.pending=nil;stream.done=true;stream.queued=0
m.start(false,300,3,'na',8,true,true,false,true,true,true,'start',true,true,'world',2,5,false,true)
assert(not m.confirmRound(latest.attempt));completeCore();advance(3)
assert(latest.phase=='loading' and latest.awaitingBegin and latest.vehicleLocked and latest.remaining==300)
advance(100);assert(additions==2 and latest.elapsed==0 and latest.awaitingBegin and latest.vehicleLocked)
assert(not m.confirmRound(latest.attempt-1));assert(m.confirmRound(latest.attempt));stream.done=false;stream.queued=2;advance(3);assert(not latest.awaitingBegin and latest.phase=='loading' and latest.remaining==300)
stream.done=true;stream.queued=0;advance(3);assert(latest.awaitingBegin);advance(4);assert(latest.remaining==300)
assert(m.confirmRound(latest.attempt));advance(1);assert(latest.phase=='driving' and not latest.vehicleLocked and latest.remaining==300)
m.guess(position.lat,position.lon,latest.attempt);m.nextRound();completeCore();advance(3);assert(latest.awaitingBegin and latest.round==2 and latest.remaining==300);m.cancel();assert(not latest.awaitingBegin and not latest.vehicleLocked)
print('Manual start: early/stale clicks, readiness regression, full timer, no early cache, next round and cancellation passed')

-- Welcome area: no round, time or score; only reserve after scenery is quiet.
ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0
local welcomeAdds=0;local cacheLat,cacheLon;local function lobbyAdd(s,w,n,e,name,mode,fast)
 assert(latest.phase=='idle' and latest.lobby and latest.round==0 and fast==false and mode=='data')
 welcomeAdds=welcomeAdds+1;cacheLat=(s+n)/2;cacheLon=(w+e)/2;areas[#areas+1]={id='welcome'..welcomeAdds,name=name,state='queued'};return {id=100+welcomeAdds}
end
beamngEarth_settings.uiAreaAdd=lobbyAdd
assert(m.enableLobby());assert(latest.phase=='idle' and latest.lobby and latest.round==0 and latest.total==0 and latest.config.cacheMode=='off')
assert(m.configureLobby('na',true,'data',2,5));ready=false;advance(20);assert(welcomeAdds==0);ready=true;stream.done=false;stream.queued=2;advance(20);assert(welcomeAdds==0)
stream.done=true;stream.queued=0;advance(8);assert(welcomeAdds==1 and cacheLat>=10 and cacheLat<=14 and latest.elapsed==0)
advance(20);assert(welcomeAdds==1);assert(m.configureLobby('eu',true,'data',2,5));advance(16);assert(welcomeAdds==2 and cacheLat==30 and cacheLon==40)
local before=teleports;m.start(false,300,3,'eu',8,true,true,false,true,true,true,'start',true,true,'data',2,5);assert(teleports==before+1 and destination.lat==cacheLat and destination.lon==cacheLon and latest.round==1 and not latest.lobby and latest.remaining==300)
m.cancel();ready=true;assert(m.enableLobby());assert(m.configureLobby('na',true,'off',2,5));advance(40);assert(welcomeAdds==2);m.cancel();assert(not latest.lobby)
print('Welcome lobby: readiness gate, zero timer and score, one cache job, region invalidation, reserved round one, off and cancellation passed')

-- Distance cap is a latched vehicle lock, not a round-completion reason.
local function startCapped(seconds,rounds,cap,freecam)
 ready=true;core.pending=nil;core.loadingFault=nil
 m.start(false,seconds,rounds,'na',cap,true,true,freecam,true,true,true,'start',true,true,'off');completeCore()
 assert(latest.phase=='driving' and not latest.drivingLimitReached and not latest.vehicleLocked and not filterActive)
end
local function reachCap()
 position={lat=destination.lat+.02,lon=destination.lon,speed=30};advance(1)
 assert(latest.phase=='driving' and latest.drivingLimitReached and latest.vehicleLocked and filterActive and latest.driven==1)
 assert(commands[#commands]:find('setFreeze%(1%)'))
end
startCapped(120,3,1,true)
position={lat=destination.lat+.02,lon=destination.lon,speed=0,camera=true};advance(1)
assert(latest.driven==0 and not latest.drivingLimitReached)
position=destination;advance(1);reachCap();local remaining=latest.remaining;local token=latest.attempt
assert(#latest.results==0 and latest.total==0 and latest.round==1)
advance(10);assert(latest.phase=='driving' and latest.remaining==remaining-5 and latest.vehicleLocked and filterActive)
m.setPin(destination.lat,destination.lon,token);assert(m.state().pin~=nil)
m.guess(destination.lat,destination.lon,token);assert(latest.phase=='result' and latest.total==5000 and not latest.vehicleLocked and not filterActive and not latest.drivingLimitReached)
assert(commands[#commands]:find('setFreeze%(0%)'))
m.nextRound();completeCore();assert(latest.phase=='driving' and latest.driven==0 and not latest.drivingLimitReached and not latest.vehicleLocked and not filterActive)
reachCap();m.setPin(destination.lat,destination.lon,latest.attempt);m.onUpdate(120);assert(latest.phase=='result' and latest.results[2].reason=='timeout' and latest.total==10000 and not latest.vehicleLocked and not filterActive)
m.nextRound();completeCore();reachCap();m.skip(latest.attempt);assert(latest.phase=='finished' and latest.total==10000 and not latest.vehicleLocked and not filterActive);m.cancel()
startCapped(0,1,1,false);reachCap();advance(20);assert(latest.phase=='driving' and latest.vehicleLocked);m.cancel();assert(latest.phase=='idle' and not latest.vehicleLocked and not filterActive)
startCapped(120,1,0,false);position={lat=destination.lat+.1,lon=destination.lon,speed=30};advance(1);assert(latest.driven>1 and not latest.vehicleLocked and not latest.drivingLimitReached);m.cancel()
print('Driving budget: camera exclusion, latched hold, continued timer and guessing, timeout, skip, new round, unlimited time/range and cancellation passed')
-- Seed round order and full config, imported with catalog verification.
ready=true;core.pending=nil;core.loadingFault=nil;m.enableLobby();m.configureLobby('na',true,'off',2,5)
local cfg=m.state().config;cfg.rounds=3;cfg.seconds=120;cfg.rangeKm=3;cfg.resets=false;cfg.home=false;cfg.freecam=false
local seed,err=m.saveSeed(cfg);assert(seed and not err and #seed.locations==3 and seed.config.seconds==120 and not seed.config.resets)
local original={};for i,p in ipairs(seed.locations) do original[i]={lat=p.lat,lon=p.lon} end
local conflicting={};for k,v in pairs(cfg) do conflicting[k]=v end;conflicting.home=true;conflicting.homePause=true
local normalized=assert(m.loadSeed({schema=1,config=conflicting,locations=original}));assert(not normalized.config.home and not normalized.config.homePause)
assert(not m.loadSeed({schema=2,config=cfg,locations=original}))
local invalid={{lat=0,lon=0},original[2],original[3]};assert(not m.loadSeed({schema=1,config=cfg,locations=invalid}))
for replay=1,2 do
 ready=true;core.pending=nil;core.loadingFault=nil
 assert(m.loadSeed(seed))
 m.start(false,120,3,'na',3,true,true,false,true,true,true,'start',true,false,'off',replay==2 and 1 or 2,replay==2 and 0 or 5,false,false)
 for i=1,3 do
  assert(destination.lat==original[i].lat and destination.lon==original[i].lon)
  if i==1 and replay==2 then
   failCore();assert(latest.phase=='error');m.retry();assert(destination.lat==original[i].lat and destination.lon==original[i].lon)
  end
  completeCore();m.guess(position.lat,position.lon,latest.attempt)
  if i<3 then m.nextRound() end
 end
 assert(latest.phase=='finished' and latest.total==15000);m.cancel()
end
print('Seeds: full configuration, catalog validation, identical order across replays, and same-location retry passed')

-- Pause while streaming, but resume BEFORE requiring speed to settle.
local paused=false;local pushes,pops=0,0
simTimeAuthority={pushPauseRequest=function(id)assert(id=='beamGuessrRoundLoad' and not paused);paused=true;pushes=pushes+1 end,popPauseRequest=function(id)assert(id=='beamGuessrRoundLoad' and paused);paused=false;pops=pops+1 end,getPause=function()return paused end}
ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0
m.enableLobby();assert(homeBlocked and not paused)
m.start(false,300,2,'na',8);assert(paused and homeBlocked);advance(10);assert(latest.phase=='loading' and paused and latest.elapsed==0)
position=destination;position.speed=20;ready=true;core.pending=nil;core.anchorId=core.anchorId+1;m.onBeamNGEarthTeleported(position);advance(1);assert(not paused and latest.phase=='loading' and latest.vehicleLocked)
advance(10);assert(latest.phase=='loading' and not paused and latest.remaining==300)
position.speed=0;advance(3);assert(latest.phase=='loading' and latest.loadChecks.warmupRemaining==4)
advance(7);assert(latest.phase=='loading' and latest.remaining==300);advance(1);assert(latest.phase=='driving' and not latest.vehicleLocked and latest.remaining==300)
m.guess(position.lat,position.lon,latest.attempt);m.nextRound();assert(paused);m.cancel();assert(not paused and not homeBlocked)
ready=true;core.pending=nil;m.start(false,300,1,'na',8,true,true,false,true,true,true,'start',true,true,'off',2,5,false,true);completeCore();advance(2);assert(not paused and latest.awaitingBegin);advance(10);assert(latest.awaitingBegin and latest.remaining==300);assert(m.confirmRound(latest.attempt));advance(1);assert(latest.phase=='loading');stream.done=false;stream.queued=2;advance(1);assert(not paused and latest.phase=='loading');stream.done=true;stream.queued=0;advance(3);assert(latest.awaitingBegin);assert(m.confirmRound(latest.attempt));advance(9);assert(latest.phase=='driving' and latest.remaining==300);m.cancel();assert(pushes==pops)
print('Pause deadlock regression, unpaused settling, manual confirmation and cleanup passed')
-- Inter-round physics stays paused even after scenery readiness, until release.
local audioVolume=.37; Engine={Audio={getChannelVolume=function(name)assert(name=='AudioChannelMaster');return audioVolume end,setChannelVolume=function(name,value)assert(name=='AudioChannelMaster');audioVolume=value end}}
ready=true;core.pending=nil;stream.done=true;stream.queued=0
m.start(false,300,2,'na',8,true,true,false,true,true,true,'start',true,true,'off',2,5,false,true);completeCore();advance(4);assert(latest.awaitingBegin);assert(m.confirmRound(latest.attempt));advance(9);assert(latest.phase=='driving' and not paused)
m.guess(position.lat,position.lon,latest.attempt);m.nextRound();assert(paused and audioVolume==0);advance(4);assert(paused and latest.phase=='loading' and audioVolume==0)
position=destination;position.speed=20;ready=true;core.pending=nil;core.anchorId=core.anchorId+1;m.onBeamNGEarthTeleported(position);advance(4);assert(paused and latest.awaitingBegin and latest.vehicleLocked and latest.elapsed==0)
advance(10);assert(paused and latest.awaitingBegin and audioVolume==0);assert(m.confirmRound(latest.attempt));advance(1);assert(not paused and latest.phase=='driving' and not latest.vehicleLocked and latest.elapsed==0 and audioVolume==.37);m.cancel();assert(pushes==pops)
ready=true;m.start(false,300,2,'na',8);completeCore();advance(10);m.guess(position.lat,position.lon,latest.attempt);m.nextRound();assert(audioVolume==0);m.cancel();assert(audioVolume==.37 and not paused);Engine=nil
print('Inter-round pause retained through manual confirmation and released with car')
-- Driver-camera enforcement and finished-only exploration.
simTimeAuthority=nil;ready=true;core.pending=nil;core.loadingFault=nil
local cam='orbit';core_camera={getActiveCamName=function()return cam end,setByName=function(_,n)cam=n end,getDriverCameraNameById=function()return 'driver' end};be.getPlayerVehicleID=function()return 1 end
local cameraBlocked=false
core_input_actionFilter={setGroup=function(n,a)if n=='beamGuessrCameraBlocked' then assert(a[1]=='switch_camera_next') end end,addAction=function(_,n,v)if n=='beamGuessrCameraBlocked' then cameraBlocked=v end end,createActionTemplate=function()return {} end}
m.start(false,120,1,'na',3,true,true,false,true,true,true,'start',true,false,'off',2,5,false,false,true);completeCore();assert(latest.phase=='driving' and cam=='driver' and latest.config.firstPerson and cameraBlocked);cam='orbit';advance(1);assert(cam=='driver');assert(not m.teleportResult(1,'actual') and not m.resultPosition());m.guess(position.lat,position.lon,latest.attempt);assert(latest.phase=='finished' and #latest.results==1 and not cameraBlocked);local r=latest.results[1];local copied;setClipboard=function(t)copied=t end;assert(m.copyResultPosition() and copied:find(','));assert(m.teleportResult(1,'actual') and destination.lat==r.actualLat);ready=true;core.pending=nil;assert(m.playAgain() and latest.config.firstPerson and latest.config.seconds==120 and latest.phase=='loading' and #latest.results==0);m.cancel()
print('Expert driver camera, finished-only teleport/clipboard and same-settings replay passed')

settings={getValue=function(k)assert(k=="uiUnitLength");return "imperial" end};assert(m.state().units=="imperial");settings.getValue=function()return "metric" end;assert(m.state().units=="metric");settings=nil;for _,km in ipairs({57,34.2,22.8,11.4,25,17,8}) do m.start(false,300,1,"na",km);assert(m.state().config.rangeKm==km);m.cancel() end;print("Unit preference and new/legacy driving allowances passed")

m.start(false,1500,1,"na",57);assert(m.state().config.seconds==1500 and m.state().config.rangeKm==57);m.cancel();print("Easy 25-minute preset accepted")

-- Time metrics include only driving phase, even on timeout and skipped rounds.
ready=true;core.pending=nil;core.loadingFault=nil;m.start(false,120,3,'na',0,true,true,false,true,true,true,'start',true,true,'off',2,5,false,false,false);advance(20);assert(latest.totalElapsed==0 and latest.elapsed==0);completeCore();assert(latest.phase=='driving');local baseline=latest.elapsed;advance(24);m.guess(position.lat,position.lon,latest.attempt);local t1=latest.results[1].elapsed;assert(t1==baseline+12 and latest.totalElapsed==t1);advance(40);assert(latest.totalElapsed==t1);m.nextRound();advance(20);assert(latest.totalElapsed==t1 and latest.elapsed==0);completeCore();advance(10);m.skip(latest.attempt);local t2=latest.results[2].elapsed;assert(t2>=5 and latest.totalElapsed==t1+t2);m.nextRound();completeCore();m.onUpdate(130);assert(latest.phase=='finished' and latest.results[3].elapsed==120 and latest.totalElapsed==t1+t2+120);m.cancel();assert(latest.totalElapsed==0);print('Round and total elapsed: excludes loading and result screens, skip/timeout, reset passed')

-- Completed seed uses successful requested coordinates, not live pose or failed destinations.
ready=true;core.pending=nil;core.loadingFault=nil
m.start(false,120,3,'na',0,true,true,false,true,true,true,'current',true,true,'off',2,5,false,false,false)
assert(not m.completedSeed() and not m.requestCompletedSeed())
local failedLat=destination.lat;failCore();ready=true;advance(6);assert(destination.lat~=failedLat)
local played={}
for i=1,3 do
 played[i]={lat=destination.lat,lon=destination.lon};completeCore();assert(not m.completedSeed() and not m.debugState().profiler.completedSeed)
 position={lat=played[i].lat+0.001,lon=played[i].lon,speed=0}
 if i==2 then m.skip(latest.attempt) else m.guess(position.lat,position.lon,latest.attempt) end
 if i<3 then assert(not m.completedSeed());m.nextRound() end
end
local completed=m.completedSeed();assert(m.debugState().profiler.completedSeed.locations[1].lat==played[1].lat);assert(completed and completed.config.guessTarget=='current' and #completed.locations==3)
for i=1,3 do assert(completed.locations[i].lat==played[i].lat and completed.locations[i].lon==played[i].lon and latest.results[i].actualLat~=played[i].lat) end
local exported;local previousTrigger=guihooks.trigger;guihooks.trigger=function(name,data)if name=='BeamGuessrCompletedSeed' then exported=data end;previousTrigger(name,data)end
assert(m.requestCompletedSeed() and exported.attempt==latest.attempt and exported.seed.locations[1].lat==played[1].lat)
local copiedCode;setClipboard=function(t)copiedCode=t end;assert(not m.copyCompletedSeed('BG3:abc',latest.attempt-1));assert(m.copyCompletedSeed('BG3:abc',latest.attempt) and copiedCode=='BG3:abc')
setClipboard=function()return false end;assert(not m.copyCompletedSeed('BG3:abc',latest.attempt))
local url;setClipboard=function(u)url=u end;assert(m.copyProjectLink() and url=='https://github.com/MeatMystery/BeamGuessr')
setClipboard=function()return false end;assert(not m.copyProjectLink())
m.cancel();assert(not m.completedSeed());assert(m.loadSeed(completed));m.cancel();guihooks.trigger=previousTrigger
print('Completed seed: successful replacement, skipped round, original coordinate, no early disclosure, reload, clipboard and guide passed')

-- Every new round resets before teleport, even when manual recovery is blocked.
local oldAdd=core_input_actionFilter.addAction;core_input_actionFilter.addAction=function(p,n,v) if n=='beamGuessrResetBlocked' then filterActive=v else oldAdd(p,n,v) end end
for _,preset in ipairs({{600,false},{300,true}}) do
 ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0
 local before=resets
 m.start(false,preset[1],2,'na',8,true,true,false,true,true,true,'start',true,false,'off',2,5,false,false,preset[2])
 assert(resets==before+1 and not filterActive)
 completeCore();advance(4);assert(latest.phase=="driving" and filterActive)
 advance(2);assert(resets==before+1)
 m.guess(position.lat,position.lon,latest.attempt);m.nextRound();assert(resets==before+2 and not filterActive)
 completeCore();advance(4);assert(latest.phase=="driving" and filterActive);m.cancel()
end
print('Hard/Expert round reset and active recovery filter passed')

-- Profile durations partition update time and survive cancellation and gameplay.
ready=true;core.pending=nil;core.loadingFault=nil;stream.done=false;stream.queued=4
m.clearProfiles();assert(m.enableLobby({seconds=7,stages={{name='Native level loading',seconds=7}}}))
advance(8);assert(m.debugState().profiler.active.kind=='Lobby')
stream.done=true;stream.queued=0;advance(4);local pr=m.debugState().profiler;assert(not pr.active and #pr.history==1 and pr.history[1].launcherSeconds==7 and pr.history[1].peakQueued==4)
local function sumProfile(p) local total=0;for _,v in ipairs(p.stages)do total=total+v.seconds end;assert(math.abs(total-p.seconds)<1e-6);assert(p.wallSeconds>=0);return p end
sumProfile(pr.history[1]);local count=#pr.history
m.configureLobby('na',true,'off',2,5);m.start(false,300,1,'na',8,true,true,true,true,true,true,'start',true,true,'off')
advance(4);position=destination;ready=true;core.pending=nil;stream.done=false;stream.queued=9;advance(6)
stream.done=true;stream.queued=0;position.speed=2;advance(6);position.speed=0;advance(12)
assert(latest.phase=='driving');pr=m.debugState().profiler;assert(not pr.active and #pr.history==count+1)
local p=sumProfile(pr.history[#pr.history]);assert(p.kind=='Round' and p.outcome=='Ready' and p.peakQueued==9)
local stages={};for _,v in ipairs(p.stages) do stages[v.name]=v.seconds end
assert(stages['Waiting for Earth']>0 and stages['Waiting for terrain streaming']>0 and stages['Waiting for vehicle to stop']>0)
assert(p.lat==nil and p.lon==nil and p.cacheStatus=='No matching pre-cache job observed')
advance(20);assert(m.debugState().profiler.history[#pr.history].seconds==p.seconds);m.cancel()
ready=true;core.pending=nil;m.start(false,300,1,'na',8);advance(4);m.clearProfiles();assert(m.debugState().profiler.active.seconds==2 and #m.debugState().profiler.history==0);m.cancel();pr=m.debugState().profiler;assert(not pr.active and #pr.history==1 and sumProfile(pr.history[1]).outcome=='Cancelled / reset')
print('Loading profiler: lobby subtotal, readiness stages, peak queue, matching cache job, no coordinates, gameplay exclusion and cancellation passed')

-- Cache lifecycle report uses existing polls, does not expose bounds or saved area identifiers.
local diagAreas={};local ack=nil;local deleteCount=0;local mode='normal';local listFailure=false
beamngEarth_settings={
 uiAreaAdd=function(s,w,n,e,name,kind,fast)
   if mode=='noid' then return nil end
   diagAreas={{id='private-area-id',name=name,state='queued',lat=s,lon=w,progress={done=0,total=20},filename='private/path'}};return {id=12}
 end,
 uiAreas=function()if listFailure then return nil end;return {areas=diagAreas} end,
 uiAreaResult=function()return ack end,
 uiAreaCmd=function(id,op)assert(id=='private-area-id' and op=='delete');deleteCount=deleteCount+1;diagAreas={};return {id=13} end
}
local function diagStart()
 ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0
 m.clearProfiles();m.start(false,300,3,'na',8,true,true,false,true,true,true,'start',true,true,'world',2,5);completeCore();advance(4);assert(latest.phase=='driving')
end
diagStart();stream.done=false;stream.queued=3;advance(20);assert(m.debugState().profiler.cacheGate.stage=='Waiting for current scenery');stream.done=true;stream.queued=0;advance(8)
local d=m.debugState().profiler.cacheActive;assert(d and d.ack=='Pending' and d.gate.states['Waiting for current scenery']>0 and d.progress['progress.done']==0)
ack={ok=true};diagAreas[1].state='running';diagAreas[1].progress.done=4;advance(8);d=m.debugState().profiler.cacheActive
assert(d.ack=='Result received' and d.firstRunning and d.firstVisible and d.progress['progress.done']==4 and not d.completedAt and not d.progress.lat and not d.progress.lon and not d.name)
listFailure=true;advance(4);listFailure=false;assert(d.listErrors>0)
local saved=diagAreas[1];diagAreas={};advance(4);assert(d.missingPolls>0 and d.visible==false);diagAreas={saved};saved.state='done';saved.progress.done=20;advance(8);assert(d.completedAt and d.progress['progress.done']==20)
m.guess(position.lat,position.lon,latest.attempt);assert(deleteCount==0 and not d.stopReason);advance(4);m.nextRound();local pr=m.debugState().profiler;assert(deleteCount==0 and pr.active.cacheJobId==d.id and pr.active.cacheAtTeleport.completed and pr.active.cacheAtTeleport.progress['progress.done']==20);advance(4);assert(deleteCount==0);completeCore();advance(4);pr=m.debugState().profiler;assert(deleteCount==1 and d.stopReason=='Destination ready' and d.removalObserved and pr.history[#pr.history].cacheAtReady.completed);m.cancel()
ack={ok=false,error='private error text'};diagStart();advance(28);d=m.debugState().profiler.cacheActive;assert(d.ack=='Refused' and not d.completedAt);m.cancel()
mode='noid';diagStart();advance(28);d=m.debugState().profiler.cacheActive;assert(d.ack=='No request ID' and not d.completedAt);m.cancel()
mode='normal';diagStart();stream.done=false;stream.queued=2;advance(20);m.cancel();assert(#m.debugState().profiler.cacheGateHistory==1 and #m.debugState().profiler.cacheHistory==0);m.clearProfiles();assert(#m.debugState().profiler.cacheGateHistory==0)
print('Cache diagnostics: scheduling delay, acknowledgement, progress, completion, missing area, list error, delete observation, matching ID, refusal and no-job windows passed')

-- Shadow local evidence must not loosen the original global terrain readiness gate.
ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0
m.clearProfiles();m.start(false,300,1,'na',8,true,true,false,true,true,true,'start',true,true,'off')
assert(latest.config.cacheRadius==1 and latest.config.cacheDelay==0)
vec3=function(x,y,z)return {x=x,y=y,z=z}end;castRayStatic=function()return 150 end
position=destination;position.x=0;position.y=0;position.z=10;ready=true;core.pending=nil;stream.done=false;stream.queued=7;stream.groups=3
advance(8);local p=m.debugState().profiler.active;assert(p.localCandidateAt~=nil and p.localCandidateWallAt~=nil and latest.loadingDiagnostics.localCandidateWallAt~=nil and p.localCandidateQueued==7 and p.localCandidateGroups==3 and latest.phase=='loading' and latest.elapsed==0)
stream.done=true;stream.queued=0;stream.groups=0;advance(8);assert(latest.phase=='driving');m.cancel();vec3=nil;castRayStatic=nil
print('Shadow local evidence, unchanged full readiness gate and default 1 km / zero delay passed')

assert(m.debugState().loadingDebug==false);m.setLoadingDebug(true);assert(latest.loadingDebug==true and debugData.loadingDebug==true);m.setLoadingDebug(false);assert(latest.loadingDebug==false and debugData.loadingDebug==false);print("Session-local debug loading screen switch passed")

-- Automated benchmark uses fixed imported coordinates, independent cache overrides,
-- normal readiness and timed scoring, and halts on final results.
do
  ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0
  assert(m.enableLobby());local c={};for k,v in pairs(m.state().config) do c[k]=v end
  c.region='na';c.rounds=3;c.seconds=120;c.rangeKm=0;c.cacheMode='world';c.cacheRadius=1;c.cacheDelay=0
  local seed={schema=1,config=c,locations={{lat=10,lon=20},{lat=11,lon=21},{lat=12,lon=22}}}
  assert(not m.startBenchmark('data',1,0,10,2,3,60))
  assert(m.loadSeed(seed));assert(m.startBenchmark('data',1,0,10,2,3,60));assert(not m.startBenchmark('off',1,0,10,2,3,60))
  assert(not m.configureLobby('na',true,'off',1,0));assert(not m.clearSeed());assert(not m.clearProfiles())
  advance(2);assert(latest.phase=='idle');advance(4);assert(latest.phase=='loading' and latest.config.cacheMode=='data' and destination.lat==10)
  local guesses={}
  for i=1,3 do
    assert(destination.lat==seed.locations[i].lat and destination.lon==seed.locations[i].lon)
    advance(4);assert(latest.phase=='loading' and latest.elapsed==0)
    completeCore();assert(latest.phase=='driving')
    local cmd=commands[#commands];assert(cmd:find('ai.setMode') and cmd:find('random') and cmd:find('benchmarkAIAck'))
    -- Check the actual vehicle Lua command and callback against a small mock.
    local aiMode;local ackCode;local env={ai={setMode=function(v)aiMode=v end,setSpeedMode=function()end,setSpeed=function()end},obj={queueGameEngineLua=function(_,v)ackCode=v end},pcall=pcall,tostring=tostring}
    assert(load(cmd,'vehicle command','t',env))();assert(aiMode=='random' and ackCode:find('benchmarkAIAck'))
    m.benchmarkAIAck(latest.attempt,true)
    position={lat=destination.lat+.001,lon=destination.lon,speed=0};advance(20)
    assert(latest.phase==(i==3 and 'finished' or 'result'));assert(latest.results[i].elapsed==10 and latest.results[i].guessLat and latest.results[i].driven>0)
    guesses[i]=latest.results[i].guessLat;assert(commands[#commands]:find('stopping'))
    local br=m.debugState().benchmark;assert(br.runs[i].aiAcknowledged and br.runs[i].automated and not br.runs[i].guessLat)
    if i<3 then advance(4);assert(latest.phase=='result');advance(2);assert(latest.phase=='loading') end
  end
  advance(2);local b=m.debugState().benchmark;assert(b.status=='Completed' and not b.active and #b.runs==3 and b.mode=='data' and b.endedUnix)
  local count=teleports;advance(40);assert(latest.phase=='finished' and teleports==count and m.completedSeed().locations[3].lat==12)
  m.cancel();assert(commands[#commands]:find('disabled'))
  -- Repeat first guess without relying on the global game RNG, and exercise stop.
  ready=true;core.pending=nil;assert(m.enableLobby());assert(m.loadSeed(seed));assert(m.startBenchmark('off',1,0,10,0,0,60));advance(1);completeCore();advance(20)
  assert(latest.results[1].guessLat==guesses[1]);assert(m.stopBenchmark());assert(not m.debugState().benchmark.active and m.debugState().benchmark.status=='Stopped' and latest.phase=='idle')
  ready=true;core.pending=nil;assert(m.enableLobby());assert(m.loadSeed(seed));assert(m.startBenchmark('off',1,0,10,0,0,60));advance(1);advance(122)
  assert(latest.phase=='error' and m.debugState().benchmark.status=='Failed' and #m.debugState().profiler.history>0);m.cancel()
  print('Automated benchmark: fixed seed, explicit cache mode, normal readiness, AI dispatch/ack, deterministic guesses, dwell, final halt, cancellation and timeout passed')
end

-- Extra benchmark config, stationary dispatch and input validation.
do
  ready=true;core.pending=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0;assert(m.enableLobby())
  local c={};for k,v in pairs(m.state().config) do c[k]=v end;c.region='na';c.rounds=1;c.seconds=120;c.rangeKm=0
  local seed={schema=1,config=c,locations={{lat=10,lon=20}}};assert(m.loadSeed(seed))
  assert(not m.startBenchmark('off',1,0,10,0,0,60,'invalid',50,1));assert(not m.startBenchmark('off',1,0,10,0,0,60,'random',121,1));assert(not m.startBenchmark('off',1,0,10,0,0,60,'random',50,0))
  assert(m.startBenchmark('off',1,0,10,0,0,60,'stationary',75,98765));advance(1);completeCore();assert(latest.phase=='driving')
  local b=m.debugState().benchmark;assert(b.driveMode=='stationary' and b.speedKmh==75 and b.guessSeed==98765);local cmd=commands[#commands];assert(cmd:find('stopping') and cmd:find('benchmarkAIAck'))
  advance(20);assert(latest.phase=='finished');advance(2);assert(m.debugState().benchmark.status=='Completed');m.cancel()
  ready=true;core.pending=nil;assert(m.enableLobby());assert(m.loadSeed(seed));assert(m.startBenchmark('off',1,0,10,0,0,60,'random',72,98765));advance(1);completeCore();assert(commands[#commands]:find('pcall(ai.setSpeed,20.000000)',1,true));advance(20);advance(2);assert(m.debugState().benchmark.status=='Completed');m.cancel()
  print('Benchmark stationary, AI speed conversion and configuration validation passed')
end

-- Run six complete games with rotated modes, separate immutable archives and verified saves.
do
  local dirs,files={},{};FS={directoryExists=function(_,p)return dirs[p] end,directoryCreate=function(_,p)dirs[p]=true end}
  jsonWriteFile=function(p,v)files[p]=v;return true end;jsonReadFile=function(p)return files[p]end
  beamngEarth_settings=nil -- no saved-area API is required to exercise suite orchestration
  local function prep()
    ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0
    assert(m.enableLobby());local c={};for k,v in pairs(m.state().config) do c[k]=v end;c.region='na';c.rounds=3;c.seconds=120;c.rangeKm=0
    assert(m.loadSeed({schema=1,config=c,locations={{lat=10,lon=20},{lat=11,lon=21},{lat=12,lon=22}}}))
  end
  prep();assert(not m.startBenchmarkSuite({'off','off'},1,true,2,true,1,0,10,0,0,60,'stationary',50,42))
  assert(m.startBenchmarkSuite({'off','data','world'},2,true,2,true,1,0,10,0,0,60,'stationary',50,42))
  local expected={'off','data','world','data','world','off'};local guess
  for i,mode in ipairs(expected) do
    advance(1);assert(latest.phase=='loading' and latest.config.cacheMode==mode)
    assert(not m.clearProfiles());assert(not m.clearSeed())
    for n=1,3 do
      assert(destination.lat==9+n and destination.lon==19+n);completeCore();assert(latest.phase=='driving');m.benchmarkAIAck(latest.attempt,true);advance(20)
      assert(latest.phase==(n==3 and 'finished' or 'result'))
      if n==1 then guess=guess or latest.results[1].guessLat;assert(latest.results[1].guessLat==guess) end
      if n<3 then advance(1);assert(latest.phase=='loading') end
    end
    advance(1);local q=m.debugState().suite;assert(q.completed==i and q.runs[i].mode==mode and q.runs[i].readyRounds==3 and q.runs[i].saveStatus=='Saved')
    assert(m.selectSuiteReport(i));local r=m.debugState().suiteReport;assert(r.index==i and r.benchmark.mode==mode and r.seed.locations[3].lat==12 and r.status=='Completed')
    local count=0;for _,v in ipairs(r.profiler.history) do if v.kind=='Round' then count=count+1;assert(v.cacheMode==mode) end end;assert(count==3)
    assert(files[q.folder..'/'..q.runs[i].filename]);assert(not m.selectSuiteReport(99));assert(m.selectSuiteReport(0))
    if i<#expected then assert(q.status=='Between runs' and q.active);advance(4);assert(latest.phase=='idle') else assert(q.status=='Completed' and not q.active and latest.phase=='finished');assert(files[q.folder..'/summary.json'].status=='Completed') end
  end
  assert(m.selectSuiteReport(1));assert(m.debugState().suiteReport.benchmark.mode=='off');m.cancel()
  -- Stop on a failed load and do not launch another run. Failed disk writes are nonfatal.
  prep();jsonWriteFile=function()return false end
  assert(m.startBenchmarkSuite({'off','data'},1,false,0,true,1,0,10,0,0,60,'random',50,42));advance(1);advance(122)
  local q=m.debugState().suite;assert(q.status=='Failed' and q.completed==1 and not q.active and q.runs[1].saveStatus:find('Save failed'));assert(latest.phase=='error');m.cancel()
  prep();assert(m.startBenchmarkSuite({'off','data'},1,false,10,false,1,0,10,0,0,60,'stationary',50,42));advance(1);assert(m.stopBenchmark());q=m.debugState().suite;assert(q.status=='Stopped' and not q.active and q.completed==1 and q.runs[1].saveStatus=='Disabled');advance(100);assert(latest.phase=='idle');m.cancel()
  FS=nil;jsonWriteFile=nil;jsonReadFile=nil
  print('Suite: six games, fixed coordinates and guesses, rotated order, per-run archive and verified save, final halt, failure and cancellation passed')
end

-- Custom per-case settings, explicit seeds, paired sampling and independent RNG.
do
  beamngEarth_settings=nil
  local function prep()
    ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0
    assert(m.enableLobby())
  end
  local function cases()
    return {{label='Data small',mode='data',radius=1,delay=0,drive=10,lobby=0,results=0,timeout=60,driveMode='stationary',speed=30,guessSeed=42},
      {label='Data large',mode='data',radius=3,delay=5,drive=12,lobby=0,results=0,timeout=90,driveMode='random',speed=70,guessSeed=43}}
  end
  local function runPlan(policy,opts,repeats)
    prep();assert(m.startBenchmarkPlan(cases(),repeats,true,2,false,opts))
    local out={}
    for i=1,2*repeats do
      advance(1);assert(latest.phase=='loading')
      local first={lat=destination.lat,lon=destination.lon};local coords={}
      local initial=m.debugState();local entry=initial.suite.casePlan[i];assert(latest.config.cacheMode==entry.mode and latest.config.cacheRadius==entry.radius and latest.config.cacheDelay==entry.delay)
      for n=1,latest.config.rounds do
        coords[n]=destination.lat..','..destination.lon;completeCore();assert(latest.phase=='driving');m.benchmarkAIAck(latest.attempt,true);advance(entry.drive*2)
        assert(latest.phase==(n==latest.config.rounds and 'finished' or 'result'))
        if n<latest.config.rounds then advance(1);assert(latest.phase=='loading') end
      end
      advance(1);local q=m.debugState().suite;assert(q.completed==i and q.runs[i].label==entry.label and q.runs[i].seedGroup==entry.seedGroup)
      assert(m.selectSuiteReport(i));local r=m.debugState().suiteReport
      assert(r.seed.locations[1].lat==first.lat and r.seed.locations[1].lon==first.lon and r.seedPolicy==policy and r.benchmark.radius==entry.radius and r.benchmark.driveSeconds==entry.drive and r.benchmark.speedKmh==entry.speed)
      for n,p in ipairs(r.seed.locations) do assert(coords[n]==p.lat..','..p.lon) end
      out[i]=table.concat(coords,';');assert(m.selectSuiteReport(0))
      if i<2*repeats then advance(4);assert(latest.phase=='idle') else assert(q.status=='Completed' and latest.phase=='finished') end
    end
    m.cancel();return out
  end
  prep();assert(not m.startBenchmarkPlan(cases(),1,true,0,false,{policy='fixed',rng=42,region='world',rounds=3}));assert(not m.startBenchmarkPlan(cases(),1,true,0,false,{policy='random',rng=42,region='oc',rounds=3}));m.cancel()
  local opts={policy='paired',rng=38797,region='na',rounds=3};local a=runPlan('paired',opts,2)
  assert(a[1]==a[2] and a[3]==a[4] and a[1]~=a[3]);local b=runPlan('paired',opts,2);assert(table.concat(a,'|')==table.concat(b,'|'))
  opts.policy='random';local c=runPlan('random',opts,2);assert(c[1]~=c[2] and c[3]~=c[4]);local d=runPlan('random',opts,2);assert(table.concat(c,'|')==table.concat(d,'|'))
  prep();local cfg={};for k,v in pairs(m.state().config) do cfg[k]=v end;cfg.region='na';cfg.rounds=1;cfg.rangeKm=0;m.cancel()
  local seed1={schema=1,config=cfg,locations={{lat=10,lon=20}}};local seed2={schema=1,config=cfg,locations={{lat=14,lon=24}}}
  local listed={policy='listed',rng=1,region='world',rounds=5,seeds={seed1,seed2}};local e=runPlan('listed',listed,1);assert(e[1]=='10,20' and e[2]=='14,24')
  local fixed={policy='fixed',rng=1,region='world',rounds=5,seeds={seed2}};local f=runPlan('fixed',fixed,1);assert(f[1]=='14,24' and f[2]=='14,24')
  print('Custom suites: per-case overrides, no lobby seed required for generated/embedded plans, paired and independent deterministic road sampling, listed seeds, per-run archives passed')
end

do
  local dir,opened=false,nil
  FS={directoryExists=function(_,p)return dir end,directoryCreate=function(_,p,recursive)assert(p=='/settings/beamguessr/benchmarks/' and recursive);dir=true end}
  Engine={Platform={exploreFolder=function(p)opened=p end}}
  assert(m.openLogsFolder() and opened=='/settings/beamguessr/benchmarks/')
  Engine.Platform.exploreFolder=function()return false end;assert(not m.openLogsFolder())
  Engine.Platform.exploreFolder=function()error('unavailable')end;assert(not m.openLogsFolder())
  Engine=nil;assert(not m.openLogsFolder());FS=nil
  print('Open logs folder: fixed path, creation, native dispatch, failure handling passed')
end

-- Walking proxy must never be reset or teleported. Re-entry failure keeps round result.
do
  local oldGet,oldGetById,oldEnter=be.getPlayerVehicle,be.getObjectByID,be.enterVehicle
  local oldWalk=gameplay_walk
  local current=vehicle;local walker={getID=function()return 992 end,getJBeamFilename=function()return 'unicycle' end,reset=function()error('walking proxy reset')end}
  vehicle.getID=function()return 991 end;vehicle.getJBeamFilename=function()return 'pickup' end
  be.getPlayerVehicle=function()return current end;be.getObjectByID=function(_,id)if id==991 then return vehicle end end
  gameplay_walk={isWalking=function()return current==walker end}
  be.enterVehicle=function(_,player,car)assert(player==0 and car==vehicle);current=car end
  ready=true;m.start(false,300,3,'na',0);completeCore();m.guess(position.lat,position.lon,latest.attempt);assert(latest.phase=='result')
  current=walker;m.onVehicleSwitched(991,992,0);local count=teleports;m.nextRound();assert(current==vehicle and teleports==count+1 and latest.phase=='loading');completeCore();m.guess(position.lat,position.lon,latest.attempt)
  current=walker;be.enterVehicle=function()end;count=teleports;m.nextRound();assert(teleports==count and latest.phase=='result' and #latest.results==2)
  current=vehicle;m.nextRound();assert(teleports==count+1);completeCore();m.guess(position.lat,position.lon,latest.attempt);assert(latest.phase=='finished')
  current=walker;count=teleports;assert(not m.teleportResult(1,'actual') and teleports==count);be.enterVehicle=function(_,_,car)current=car end;assert(m.teleportResult(1,'actual') and teleports==count+1)
  m.cancel();be.getPlayerVehicle=oldGet;be.getObjectByID=oldGetById;be.enterVehicle=oldEnter;gameplay_walk=oldWalk;vehicle.getID=nil;vehicle.getJBeamFilename=nil
end
print('Walking guard: re-entry, failed switch, preserved results and result teleport passed')

-- Return to start defaults for omitted arguments and explicit override.
assert(m.state().config.home==true)
for _,p in ipairs({{0,true,false},{1500,true,false},{900,true,false},{600,false,false},{300,false,true}}) do
 local plan=assert(m.prepareLaunch({seconds=p[1],rounds=1,region='na',resets=p[2],firstPerson=p[3]}));assert(plan.config.home==p[2])
end
local disabled=assert(m.prepareLaunch({seconds=600,rounds=1,region='na',resets=false,home=false}));assert(not disabled.config.home)
local enabled=assert(m.prepareLaunch({seconds=300,rounds=1,region='na',resets=false,firstPerson=true,home=true}));assert(not enabled.config.home)
-- Returning home preserves the scored round, elapsed time, pin and driving budget.
ready=true;core.pending=nil;core.loadingFault=nil;m.start(false,300,1,'na',0,true,true,false,true,true,true,'start',true,true,'off',1,0,false,false,false,true);completeCore();advance(6)
local homeLat,homeLon=position.lat,position.lon;local homeToken=latest.attempt;position={lat=homeLat+.01,lon=homeLon,speed=0};advance(2)
m.setPin(homeLat,homeLon,homeToken);local oldElapsed,oldDriven=latest.elapsed,latest.driven
assert(not m.returnHome(homeToken+1));assert(m.returnHomeKey());assert(latest.phase=='loading' and latest.returningHome and destination.lat==homeLat and destination.lon==homeLon)
advance(4);assert(latest.elapsed==oldElapsed+2 and latest.driven==oldDriven);completeCore();advance(5);assert(latest.phase=='driving' and latest.attempt==homeToken and latest.round==1 and latest.elapsed>=oldElapsed and latest.driven==oldDriven and latest.pin)
m.guess(homeLat,homeLon,homeToken);assert(latest.total==5000 and #latest.results==1);m.cancel()
ready=true;m.start(false,300,1,'na',0,true,true,false,true,true,true,'start',true,true,'off',1,0,false,false,false,false);completeCore();assert(not latest.config.home and not m.returnHome(latest.attempt));m.cancel()
ready=true;m.start(false,300,1,'na',0,true,true,false,true,true,true,'start',true,false,'off',1,0,false,false,true);completeCore();assert(not latest.config.home and not m.returnHome(latest.attempt));m.cancel()
-- Hard prohibits return to start because recovery is prohibited.
ready=true;m.start(false,600,1,'na',0,true,true,false,true,true,true,'start',true,false,'off',1,0,false,false,false);completeCore();assert(not latest.config.home and not latest.config.resets);assert(not m.returnHome(latest.attempt));m.cancel()
-- Experimental pause retains elapsed, with no extra BeamGuessr reset.
ready=true;core.pending=nil;core.loadingFault=nil;m.start(false,120,1,'na',0,true,true,false,true,true,true,'start',true,true,'off',1,0,false,false,false,true,true);completeCore();advance(6)
local pausedElapsed=latest.elapsed;local resetBefore=resets;assert(latest.config.homePause and m.returnHome(latest.attempt));advance(4);assert(latest.elapsed==pausedElapsed and resets==resetBefore);completeCore();advance(6);assert(latest.phase=='driving');m.cancel()
-- Timeout during return clamps the timer; finish after safe arrival, with saved pin.
ready=true;core.pending=nil;core.loadingFault=nil;m.start(false,120,1,'na',0);completeCore();advance(6);local timeoutToken=latest.attempt;local timeoutLat,timeoutLon=position.lat,position.lon;m.setPin(timeoutLat,timeoutLon,timeoutToken);while latest.elapsed<119 do advance(1) end;assert(m.returnHome(timeoutToken));advance(5);assert(latest.phase=='loading' and latest.remaining==0);completeCore();advance(10);assert(latest.phase=='finished' and latest.results[1].elapsed==120 and latest.total==5000);m.cancel()
print('Return to start: original geographic spawn, preserved timer/distance/pin/attempt, stale token and disabled rules passed')

-- Home release is independent of distant streaming and waits for committed local collision.
do
 local oldRay,oldVec=castRayStatic,vec3
 local collision=true;vec3=function(x,y,z)return {x=x,y=y,z=z}end;castRayStatic=function()return collision and 150 or 400 end
 ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0
 simTimeAuthority={pushPauseRequest=function()paused=true end,popPauseRequest=function()paused=false end,getPause=function()return paused end}
 m.start(false,600,1,'na',0);completeCore();advance(10);assert(latest.phase=='driving')
 local homeCommands=#commands;assert(m.returnHome(latest.attempt) and not paused and not latest.vehicleLocked);position=destination;position.x,position.y,position.z=0,0,0
 ready=true;stream.done=false;stream.queued=12
 for i=1,8 do m.onUpdate(.25) end;assert(latest.phase=='loading' and not paused and #commands==homeCommands)
 core.pending=nil;core.anchorId=core.anchorId+1;ready=false;collision=false;m.onBeamNGEarthTeleported(position)
 for i=1,8 do m.onUpdate(.25) end;assert(latest.phase=='loading' and not paused and #commands==homeCommands)
 collision=true;position.speed=12
 for i=1,7 do m.onUpdate(.25) end;assert(latest.phase=='driving' and not paused and not latest.vehicleLocked and #commands==homeCommands)
 m.cancel();simTimeAuthority=nil;castRayStatic,vec3=oldRay,oldVec;stream.done=true;stream.queued=0;ready=true
end
print('Fast home: pending teleport and missing collision block release; local terrain releases with distant work pending')


-- Experimental release modes require the selected evidence or the full fallback.
do
 local oldMap,oldVec,oldRay,oldTraffic,oldGet=map,vec3,castRayStatic,gameplay_traffic,be.getObjectByID
 vec3=function(x,y,z)return {x=x,y=y,z=z}end;castRayStatic=function()return 150 end
 local roadReady,trafficReady=false,false
 map={getMap=function()return {nodes={a={pos=vec3(-10,0,10)},b={pos=vec3(10,0,10)}}}end,findClosestRoad=function()if roadReady then return 'a','b' end end}
 gameplay_traffic={getTrafficList=function()return trafficReady and {42} or {} end};be.getObjectByID=function(_,id)if id==42 then return {getPosition=function()return vec3(10,0,10)end}end end
 local function setup(mode,coarse)
  ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0;stream.underLevel=-2;stream.exactLevel=-2;stream.underOld=false
  assert(m.setReleaseMode(mode));m.start(false,300,1,'na',0);position=destination;position.x=0;position.y=0;position.z=10;ready=true;core.pending=nil;core.anchorId=core.anchorId+1;m.onBeamNGEarthTeleported(position)
  stream.done=false;stream.queued=7;stream.groups=2;if coarse then stream.underLevel=-1 end;advance(8)
 end
 setup('local');assert(latest.phase=='driving');m.cancel()
 roadReady=false;setup('navigation');assert(latest.phase=='loading' and not latest.loadChecks.navReady);roadReady=true;advance(8);assert(latest.phase=='driving');m.cancel()
 trafficReady=false;setup('traffic',true);assert(latest.phase=='loading' and latest.loadChecks.navReady and not latest.loadChecks.trafficNearby);trafficReady=true;advance(8);assert(latest.phase=='driving');m.cancel()
 -- Traffic release needs only spawn collision; unloaded ground 30 m away must not delay it.
 trafficReady=true;roadReady=false;castRayStatic=function(origin) return origin.x==0 and origin.y==0 and 150 or 400 end
 setup('traffic');assert(latest.phase=='driving');m.cancel()
 -- No collision under the player remains a blocker, even when traffic exists.
 castRayStatic=function()return 400 end;setup('traffic');assert(latest.phase=='loading');m.cancel()
 -- Other early modes still require surrounding collision.
 castRayStatic=function(origin)return origin.x==0 and origin.y==0 and 150 or 400 end
 setup('collision');assert(latest.phase=='loading');m.cancel()
 castRayStatic=function()return 150 end
 -- Custom checks are strict AND, including when full readiness would otherwise pass.
 assert(not m.setCustomReleaseMask(-1) and not m.setCustomReleaseMask(128) and not m.setCustomReleaseMask(1.5))
 assert(m.setCustomReleaseMask(12));roadReady=false;trafficReady=true;setup('custom');assert(latest.phase=='loading' and latest.loadChecks.customMissing[1]=='road network');assert(not m.setCustomReleaseMask(0));stream.done=true;stream.queued=0;stream.groups=0;advance(8);assert(latest.phase=='loading');roadReady=true;advance(8);assert(latest.phase=='driving');m.cancel()
 assert(m.setCustomReleaseMask(0));setup('custom');assert(latest.phase=='driving');m.cancel()
 castRayStatic=function()return 400 end;setup('custom');assert(latest.phase=='loading');m.cancel();castRayStatic=function()return 150 end
 assert(m.setCustomReleaseMask(8))
 local oldAll=getAllVehiclesByType;trafficReady=false;roadReady=false;getAllVehiclesByType=function()return {{isParked='1',getId=function()return 43 end,getPosition=function()return vec3(10,0,10)end}} end;setup('traffic');assert(latest.phase=='driving');m.cancel();getAllVehiclesByType=oldAll;roadReady=true
 -- Usable local ground releases immediately, even without nearby AI roads or traffic.
 trafficReady=false;roadReady=false;setup('traffic');assert(latest.phase=='driving');local reports=m.debugState().profiler.history;assert(reports[#reports].trafficLocalFallback==true);m.cancel()
 roadReady=true;setup('traffic');assert(latest.phase=='driving');m.cancel()
 castRayStatic=function()return 400 end;setup('traffic');advance(200);assert(latest.phase=='loading');m.cancel()
 castRayStatic=function(origin)return origin.x==0 and origin.y==0 and 150 or 400 end;setup('traffic');assert(latest.phase=='loading');m.cancel();castRayStatic=function()return 150 end
 setup('traffic',true);advance(20);assert(latest.phase=='loading');stream.underLevel=-2;advance(8);assert(latest.phase=='driving');m.cancel()
 assert(m.setCustomReleaseMask(8));setup('custom');advance(200);assert(latest.phase=='loading');m.cancel()
 -- Independent readiness requires committed anchor, no pending request and traffic evidence.
 ready=true;core.pending=nil;core.loadingFault=nil;stream.done=true;stream.queued=0;stream.groups=0;stream.transitions=0
 assert(m.setReleaseMode('traffic'));trafficReady=true;roadReady=true;m.start(false,300,1,'na',0)
 position=destination;position.x=0;position.y=0;position.z=10;stream.done=false;stream.queued=7;stream.groups=2
 advance(8);assert(latest.phase=='loading')
 core.anchorId=core.anchorId+1;advance(8);assert(latest.phase=='loading')
 core.pending=nil;advance(8);assert(not ready and latest.phase=='driving')
 local report=m.debugState().profiler.history;assert(report[#report].fullTerrainAtRelease==false)
 position={lat=position.lat+.001,lon=position.lon,speed=0};advance(2);assert(latest.driven>0)
 m.cancel();ready=true;stream.done=true;stream.queued=0;stream.groups=0
 assert(m.setReleaseMode('full'));m.setLoadingDebug('simple');assert(m.debugState().loadingDebugMode=='simple');m.setLoadingDebug('complex');assert(m.debugState().loadingDebugMode=='complex');m.setLoadingDebug('off')
 map,vec3,castRayStatic,gameplay_traffic,be.getObjectByID=oldMap,oldVec,oldRay,oldTraffic,oldGet
end
print('Experimental local, nav, traffic and full fallback release; debug mode synchronization passed')

-- Scoring and skipping remain available during a return, without a competing teleport.
for _,skip in ipairs({false,true}) do
 ready=true;core.pending=nil;core.loadingFault=nil;m.start(false,300,2,'na',0);completeCore();advance(12)
 assert(latest.phase=='driving');local token=latest.attempt;local lat,lon=position.lat,position.lon
 assert(m.returnHome(token));m.setPin(lat,lon,token);m.clearPin(token);m.setPin(lat,lon,token)
 if skip then m.skip(token) else m.guess(lat,lon,token) end
 assert(latest.phase=='result' and latest.returnResultPending and #latest.results==1 and latest.total==(skip and 0 or 5000))
 local count=teleports;m.nextRound();assert(teleports==count);m.guess(lat,lon,token);assert(#latest.results==1)
 completeCore();advance(2);assert(not latest.returnResultPending);m.nextRound();assert(teleports==count+1);m.cancel()
end
print('Guess and skip during return, duplicate rejection and next teleport gate passed')
