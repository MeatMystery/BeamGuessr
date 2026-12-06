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
-- Perfect-score radius, calibrated power decay and smooth zero endpoint.
assert(m.score(0)==5000 and m.score(0.999)==5000 and m.score(1)==5000)
assert(m.score(1.000001)==4999 and m.score(2)==4996)
assert(m.score(101)==4616 and m.score(501)==3282 and m.score(1001)==2018 and m.score(1600)==1000 and m.score(5001)==0)
assert(m.score(3500)==7 and m.score(3999)==0 and m.score(4000)==0 and m.score(4000.000001)==0 and m.score(4001)==0)
local previous=5000
for km=1,20000 do local pts=m.score(km);assert(pts<=previous and pts>=0 and pts%1==0);previous=pts end
print('Scoring: 1 km full-credit radius, smooth zero endpoint, decay samples and monotonicity passed')
local function advance(n)for i=1,n do m.onUpdate(.5)end end
local function arrive()position=destination;ready=true;m.onBeamNGEarthTeleported(position);advance(3)end
local seen={};m.start(false,300,5,'na',8);assert(latest.phase=='loading' and latest.config.splash and latest.config.cacheMode=='world' and latest.poolSize==5);assert(teleports==1);advance(5);assert(latest.elapsed==0 and latest.vehicleLocked)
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
m.guess(position.lat,position.lon,latest.attempt);assert(latest.phase=='result' and not filterActive and deletions==1 and #areas==1)
m.nextRound();assert(math.abs(destination.lat-lat)<1e-8 and math.abs(destination.lon-lon)<1e-8 and additions==1)
completeCore();advance(16);assert(additions==2 and filterActive);m.cancel();assert(not filterActive and deletions==2 and #areas==1)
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
assert(m.enableLobby());assert(latest.phase=='idle' and latest.lobby and latest.round==0 and latest.total==0 and latest.config.cacheMode=='world')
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
local cfg=m.state().config;cfg.rounds=3;cfg.seconds=120;cfg.rangeKm=3;cfg.resets=false;cfg.freecam=false
local seed,err=m.saveSeed(cfg);assert(seed and not err and #seed.locations==3 and seed.config.seconds==120 and not seed.config.resets)
local original={};for i,p in ipairs(seed.locations) do original[i]={lat=p.lat,lon=p.lon} end
assert(not m.loadSeed({schema=2,config=cfg,locations=original}))
local invalid={{lat=0,lon=0},original[2],original[3]};assert(not m.loadSeed({schema=1,config=cfg,locations=invalid}))
for replay=1,2 do
 ready=true;core.pending=nil;core.loadingFault=nil
 assert(m.loadSeed(seed))
 m.start(false,120,3,'na',3,true,true,false,true,true,true,'start',true,false,'off',2,5,false,false)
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
position.speed=0;advance(3);assert(latest.phase=='loading' and latest.loadChecks.warmupRemaining==2)
advance(3);assert(latest.phase=='loading' and latest.remaining==300);advance(1);assert(latest.phase=='driving' and not latest.vehicleLocked and latest.remaining==300)
m.guess(position.lat,position.lon,latest.attempt);m.nextRound();assert(paused);m.cancel();assert(not paused and not homeBlocked)
ready=true;core.pending=nil;m.start(false,300,1,'na',8,true,true,false,true,true,true,'start',true,true,'off',2,5,false,true);completeCore();advance(2);assert(not paused and latest.awaitingBegin);advance(10);assert(latest.awaitingBegin and latest.remaining==300);assert(m.confirmRound(latest.attempt));advance(1);assert(latest.phase=='loading');stream.done=false;stream.queued=2;advance(1);assert(not paused and latest.phase=='loading');stream.done=true;stream.queued=0;advance(3);assert(latest.awaitingBegin);assert(m.confirmRound(latest.attempt));advance(5);assert(latest.phase=='driving' and latest.remaining==300);m.cancel();assert(pushes==pops)
print('Pause deadlock regression, unpaused settling, manual confirmation and cleanup passed')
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
 played[i]={lat=destination.lat,lon=destination.lon};completeCore();assert(not m.completedSeed())
 position={lat=played[i].lat+0.001,lon=played[i].lon,speed=0}
 if i==2 then m.skip(latest.attempt) else m.guess(position.lat,position.lon,latest.attempt) end
 if i<3 then assert(not m.completedSeed());m.nextRound() end
end
local completed=m.completedSeed();assert(completed and completed.config.guessTarget=='current' and #completed.locations==3)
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
