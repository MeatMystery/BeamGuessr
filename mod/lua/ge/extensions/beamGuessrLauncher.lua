-- Independent menu launch; no replacement of Earth or stock game scripts.
local M={}
local pending,age=false,0
local plan,selected,vehicleStarted,vehicleAge,oldVehicle,hookRestore,hookUsed,adopted
local vehicles={}
local native={state='idle'}
local nativeRestore,nativeRequest,nativeReturn,nativeAge
local hudAck,playRequested,nextPlayRequest,playRequests=false,false,0,0
local staged,firstFailures,lastFailure,failedLocations=false,0,-100,{}
local HUD="beamGuessrGameplay"
local WELCOME={lat=37.746848972,lon=-119.590367813}
local lobbyArmed,lobbyLoading,lobbyRedirect,lobbyAge,lobbyRestore=false,false,false,0,nil
local watch,repairCooldown,repairs=0,0,0
local lobbyProfile
local lobbyHandoff
local function lobbyProfileTick(dt)
  if not lobbyProfile then return end
  lobbyProfile.seconds=lobbyProfile.seconds+dt
  for _,v in ipairs(lobbyProfile.stages) do if v.name==lobbyProfile.stage then v.seconds=v.seconds+dt;return end end
  lobbyProfile.stages[#lobbyProfile.stages+1]={name=lobbyProfile.stage,seconds=dt}
end
local function lobbyProfileStage(stage)
  if lobbyProfile then lobbyProfile.stage=stage end
end
local function say(level,msg)
  if log then log(level,'BeamGuessrLauncher',msg) end
end
local function earthWorld()
  local filename=type(getMissionFilename)=='function' and getMissionFilename() or ''
  return type(filename)=='string' and filename:lower():find('levels/beamng_earth/',1,true)~=nil
end
local function available()
  return FS and FS:fileExists('/levels/beamng_earth/info.json')
end
local function activeMP()
  return MPCoreNetwork and MPCoreNetwork.isMPSession and MPCoreNetwork.isMPSession()
end
function M.applyLayout()
  if not earthWorld() or activeMP() then return false end
  local gs=core_gamestate
  if not gs or not gs.setGameState then return false end
  local st=gs.state or {}
  if st.appLayout==HUD or st.appLayout=="beamGuessrDiagnostics" or st.appLayout=="beamGuessrBenchmarkHUD" then return true end
  local ok,err=pcall(gs.setGameState,st.state or 'freeroam',HUD,st.menuItems or 'freeroam')
  say(ok and 'I' or 'E',ok and 'Applied BeamGuessr HUD layout' or tostring(err))
  return ok and err~=false
end
local function watchHUD() watch,repairCooldown,repairs=30,1,0 end
local lastStage,lastStatus,lastProgress,lastMessage
local function status(stage,progress,message,force)
  if lastStage==stage and lastMessage==message and not force then return end
  lastStage,lastProgress,lastMessage=stage,progress,message;lastStatus=age
  say(stage=='error' and 'E' or 'I',message)
  if guihooks then guihooks.trigger('BeamGuessrLaunchState',{stage=stage,progress=progress,message=message,elapsed=age}) end
end
-- The stock router owns navigation; returning to Play is not an Escape key simulation.
local function navigate(route)
  if ui_router and type(ui_router.navigate)=='function' then
    local ok,result=pcall(ui_router.navigate,route)
    if ok and result~=false and not (type(result)=='table' and result.success==false) then return true end
  end
  return false
end
local function restoreNative()
  if nativeRestore then nativeRestore();nativeRestore=nil end
end
local function nativeState(state,message)
  native={state=state,message=message}
  say(state=='error' and 'W' or 'I','Native vehicle step: '..state..' '..tostring(message or ''))
  if guihooks then guihooks.trigger('BeamGuessrNativeVehicle',native) end
end
-- Invoke the installed game's vehicle-selector action (Ctrl+E), not the
-- Freeroam wizard. Capture a spawn/replace request while no world is loaded.
-- Exact selector routes vary across game versions; log attempts and retain a
-- local installed-vehicle browser if the stock selector is not usable here.
local function selectorRoute()
  if FS and FS.findFiles and type(jsonReadFile)=='function' then
    local ok,paths=pcall(FS.findFiles,FS,'/lua/ge/extensions/core/input/actions/','*.json',0,false,true)
    if ok and type(paths)=='table' then for _,path in ipairs(paths) do
      local good,d=pcall(jsonReadFile,path);local a=good and d and d.vehicle_selector
      if type(a)=='table' then
        local code=a.onDown or a.onChange
        if type(code)=='string' then
          say('I','Installed vehicle selector action: '..code)
          local route=code:match("ui_router%.navigate%s*%(%s*['\"]([^'\"]+)['\"]")
          if route and navigate(route) then return true end
          -- Invoke the same installed stock action, not a third-party command.
          -- Avoid input placeholders whose meaning requires an actual input event.
          if not code:find('FILTERTYPE',1,true) and not code:find('VALUE',1,true) then
            local compile=loadstring or load;local fn=compile(code)
            if fn then local ran,result=pcall(fn);if ran and result~=false then return true end end
          end
        end
      end
    end end
  end
  for _,route in ipairs({'menu.vehiclesnew','menu.vehicles','pause.vehicles'}) do
    say('I','Trying direct selector route '..route)
    if navigate(route) then return true end
  end
  return false
end
function M.beginNativeVehicle()
  if pending or earthWorld() then return false end
  restoreNative();nativeRequest=nil;nativeReturn=false;nativeAge=0
  if type(setExtensionUnloadMode)=='function' then setExtensionUnloadMode('beamGuessrLauncher','manual') end
  local cv=core_vehicles
  if not cv then nativeState('error','Native selector unavailable. Choose an installed vehicle below.');return false end
  local originals,wrappers={},{}
  for _,key in ipairs({'spawnNewVehicle','replaceVehicle'}) do
    if type(cv[key])=='function' then
      originals[key]=cv[key]
      local original=cv[key]
      wrappers[key]=function(model,opts,...)
        if earthWorld() then restoreNative();return original(model,opts,...) end
        if type(model)~='string' or model=='' then return false end
        -- Store native options (including configuration and colors) unchanged.
        nativeRequest={model=model,options=type(opts)=='table' and opts or {config=opts}}
        restoreNative();nativeReturn=true
        nativeState('selected','Selected vehicle: '..model)
        return true
      end
      cv[key]=wrappers[key]
    end
  end
  if not next(originals) then nativeState('error','Native selector cannot capture a vehicle. Choose an installed vehicle below.');return false end
  nativeRestore=function()for key,fn in pairs(originals) do if cv[key]==wrappers[key] then cv[key]=fn end end end
  nativeState('picking','Opening the built-in vehicle selector…')
  if not selectorRoute() then restoreNative();nativeState('error','Native vehicle selector unavailable before loading a level. Choose an installed vehicle below.');return false end
  return true
end
function M.nativeVehicleStep()
  if native.state=='idle' then return M.beginNativeVehicle() end
  if native.state=='picking' then restoreNative();nativeState('error','Vehicle selection closed before confirmation. Choose a vehicle or retry.');return false end
  if guihooks then guihooks.trigger('BeamGuessrNativeVehicle',native) end
  return true
end
function M.selectCatalogVehicle(model,cfg)
  if pending or not vehicles[model] then return false end
  local found=cfg==nil or cfg==''
  for _,v in ipairs(vehicles[model].configs) do if v.key==cfg then found=true end end
  if not found then return false end
  restoreNative();nativeReturn=false;nativeRequest={model=model,options={config=cfg~='' and cfg or nil}}
  nativeState('selected','Selected vehicle: '..vehicles[model].label);return true
end
function M.useDefaultVehicle()
  restoreNative();nativeRequest=nil;nativeReturn=false;nativeState('default','Default Freeroam vehicle selected')
end
function M.clearNativeVehicle()
  restoreNative();nativeRequest=nil;nativeReturn=false;nativeState('idle')
end
-- Earth startTeleport resolves levelinfo.chosen -> placeId -> places.find.
-- Temporarily expose a virtual place; never persist or modify upstream files.
local function restoreStartup()
  if hookRestore then hookRestore();hookRestore=nil end
end
local function installStartup(p)
  local okL,l=pcall(require,'beamngEarth/levelinfo')
  local okP,ps=pcall(require,'beamngEarth/places')
  if not okL or not okP or type(l.chosen)~='function' or type(l.placeId)~='function' or type(ps.find)~='function' then return false end
  local a,b,c=l.chosen,l.placeId,ps.find
  local key='beamguessr_virtual_start'
  local function chosen() return key end
  local function placeId(v) if v==key then return key end return b(v) end
  local function find(v) if v==key then hookUsed=true;return {id=key,name='BeamGuessr',lat=p.lat,lon=p.lon} end return c(v) end
  l.chosen,l.placeId,ps.find=chosen,placeId,find
  hookRestore=function() if l.chosen==chosen then l.chosen=a end;if l.placeId==placeId then l.placeId=b end;if ps.find==find then ps.find=c end end
  return true
end
local function game()
  if not extensions then return nil end
  if not extensions.beamGuessr and type(extensions.load)=='function' then
    local ok,err=pcall(extensions.load,'beamGuessr')
    if not ok then say('E','Gameplay extension load failed: '..tostring(err));return nil end
  end
  local g=extensions.beamGuessr
  if not g or type(g.enableLobby)~='function' then
    say('E','Gameplay extension unavailable after load; check preceding Lua errors')
    return nil
  end
  if type(setExtensionUnloadMode)=='function' then setExtensionUnloadMode('beamGuessr','manual') end
  return g
end
function M.vehicleList()
  local list={};vehicles={}
  local cv=core_vehicles
  if cv and cv.getModelList then
    local ok,data=pcall(cv.getModelList,true)
    if ok and type(data)=='table' then
      for _,v in pairs(data.models or {}) do
        if type(v)=='table' and type(v.key)=='string' then
          local label=(type(v.Brand)=='string' and v.Brand..' ' or '')..tostring(v.Name or v.name or v.key)
          vehicles[v.key]={key=v.key,label=label,configs={}};list[#list+1]=vehicles[v.key]
        end
      end
    end
    if cv.getConfigList then
      local okC,cs=pcall(cv.getConfigList,true)
      if okC and type(cs)=='table' then for _,v in pairs(cs.configs or {}) do
        if type(v)=='table' and vehicles[v.model_key] and type(v.key)=='string' then
          local listC=vehicles[v.model_key].configs;listC[#listC+1]={key=v.key,label=tostring(v.Configuration or v.Name or v.key)}
        end
      end end
    end
  end
  table.sort(list,function(a,b)return a.label<b.label end)
  for _,v in ipairs(list) do table.sort(v.configs,function(a,b)return a.label<b.label end) end
  if guihooks then guihooks.trigger('BeamGuessrVehicles',list) end
end
local function player() return be and be:getPlayerVehicle(0) end
local function validVehicle(model,cfg)
  if model==nil or model=='' then return true end
  if not vehicles[model] then return false end
  if cfg==nil or cfg=='' then return true end
  for _,v in ipairs(vehicles[model].configs) do if v.key==cfg then return true end end
  return false
end
local function fail(message)
  pending=false;restoreStartup();if adopted or staged then local g=extensions and extensions.beamGuessr;if g and g.cancel then g.cancel() end end;adopted=false;staged=false;plan=nil;status('error',0,message,true);return false
end
-- Let the stock Freeroam wizard own the entire level/vehicle configuration.
-- Only intercept its final Earth level-start call, preserving ALL arguments
-- (including the native vehicle configuration and traffic options).
local function lobbyState(stage,message)
  say(stage=='error' and 'W' or 'I','Welcome lobby: '..message)
  if guihooks then guihooks.trigger('BeamGuessrLobbyState',{stage=stage,message=message}) end
end
local function restoreLobbyStart()
  if lobbyRestore then lobbyRestore();lobbyRestore=nil end
end
local function clearLobby()
  if lobbyProfile and log then log('I','BeamGuessrLauncher',string.format('Lobby launcher profile: %.2fs',lobbyProfile.seconds)) end
  lobbyProfile=nil
  if lobbyHandoff then local g=lobbyHandoff;lobbyHandoff=nil;if g.completeLobbyHandoff then g.completeLobbyHandoff() end end
  lobbyArmed,lobbyLoading,lobbyRedirect,lobbyAge=false,false,false,0
  restoreLobbyStart();restoreStartup()
end
local function isEarthPath(path)
  if type(path)=='string' then return path:lower():find('beamng_earth',1,true)~=nil end
  if type(path)=='table' then return isEarthPath(path.level or path.levelName or path.levelPath or path.mission or path.path or path.name) end
  return false
end
local function startWelcome()
  if lobbyLoading then return end
  lobbyLoading=true;lobbyAge=0;lobbyRedirect=false;hookUsed=false
  lobbyProfile={seconds=0,stages={},stage="Native level loading",wallStarted=os.time()}
  if not installStartup(WELCOME) then say('W','Earth startup override unavailable; will redirect once after readiness') end
  lobbyState('loading','Loading the configuration lobby')
end
function M.armLobby()
  if activeMP() or pending then lobbyState('error','BeamGuessr requires a single-player session');return false end
  if not available() then lobbyState('error','BeamNG.Earth is not mounted. Start Earth first.');return false end
  restoreNative();clearLobby()
  if type(setExtensionUnloadMode)=='function' then setExtensionUnloadMode('beamGuessrLauncher','manual') end
  local fr=freeroam_freeroam
  if not fr or type(fr.startFreeroam)~='function' then lobbyState('error','Native Freeroam launcher unavailable');return false end
  lobbyArmed=true
  -- The installed configurator calls startFreeroamByName. That function calls
  -- a private local startFreeroam, so wrapping only the exported latter misses it.
  local originals,wrappers={},{}
  for _,key in ipairs({'startFreeroamByName','startFreeroam'}) do
    if type(fr[key])=='function' then
      local original=fr[key];originals[key]=original
      wrappers[key]=function(path,...)
        local isWelcome=lobbyArmed and isEarthPath(path)
        if isWelcome then
          restoreLobbyStart();startWelcome()
        elseif lobbyArmed then clearLobby() end
        local result=original(path,...)
        if isWelcome and result==false then clearLobby();lobbyState('error','Native Earth launch rejected') end
        return result
      end
      fr[key]=wrappers[key]
    end
  end
  lobbyRestore=function()for key,fn in pairs(originals) do if fr[key]==wrappers[key] then fr[key]=fn end end end
  lobbyState('armed','Preparing the native Earth vehicle selector')
  return true
end
-- The installed game's configurator exports setSpawnPoint, not setLevel.
-- Initialize its saved configuration first, then select Earth and let the
-- registered vehicles route run its own onEnter/onMount wizard lifecycle.
function M.openLobbyWizard()
  if not M.armLobby() then return false end
  local cfg=freeroam_freeroamConfigurator
  if not cfg and extensions and extensions.load then
    pcall(extensions.load,'freeroam_freeroamConfigurator')
    cfg=freeroam_freeroamConfigurator or extensions.freeroam_freeroamConfigurator
  end
  if cfg and type(cfg.getConfiguration)=='function' and type(cfg.setSpawnPoint)=='function'
      and core_levels and type(core_levels.getLevelByName)=='function' then
    local ok,err=pcall(function()
      local level=core_levels.getLevelByName('beamng_earth')
      if not level then error('Earth level metadata unavailable') end
      cfg.getConfiguration()
      cfg.setSpawnPoint('beamng_earth',level.defaultSpawnPointName)
    end)
    if ok then
      lobbyState('selector','Opening the native Earth vehicle selector')
      if navigate('menu.freeroamLevels.vehicles') then return true end
    else say('W','Native Earth configuration failed: '..tostring(err)) end
  end
  -- Never open the legacy bare selector (its stock setLevel call is obsolete).
  lobbyState('fallback','Direct setup unavailable. Open Freeroam from the stock main menu and select Earth.')
  if navigate('menu') then return true end
  clearLobby();lobbyState('error','Native menu navigation failed; retry BeamGuessr');return false
end
function M.cancelLobby() clearLobby();lobbyState('cancelled','Welcome launch cancelled') end
-- Some native configurators keep a private reference to startFreeroam.
-- The mission hook is a second opportunity to install the temporary place.
function M.onClientPreStartMission(path)
  if not lobbyArmed or lobbyLoading then return end
  if isEarthPath(path) or earthWorld() then restoreLobbyStart();startWelcome()
  elseif type(path)=='string' and path:find('levels/',1,true) then clearLobby() end
end
local function updateLobby(dt)
  if not lobbyArmed then return false end
  lobbyAge=lobbyAge+dt
  lobbyProfileTick(dt)
  if not lobbyLoading and earthWorld() then restoreLobbyStart();startWelcome() end
  if not lobbyLoading then
    if lobbyAge>900 then clearLobby();lobbyState('error','Native setup expired; reopen BeamGuessr') end
    return true
  end
  if lobbyAge>900 then clearLobby();lobbyState('error','Welcome location is taking too long; use the BeamGuessr HUD manually if Earth finishes loading');return true end
  if not earthWorld() then lobbyProfileStage('Native level loading');return true end
  -- Hand the UI to the player as soon as native Freeroam is interactive.
  -- Earth readiness and the welcome redirect are separate Start-game gates.
  if not player() then lobbyProfileStage('Waiting for native vehicle');return true end
  if core_gamestate and core_gamestate.loading and core_gamestate.loading() then lobbyProfileStage('Native loading screen');return true end
  local fr=freeroam_freeroam and freeroam_freeroam.state
  if fr and fr.freeroamActive==false then lobbyProfileStage('Waiting for Freeroam');return true end
  if not lobbyHandoff then
    local g=game()
    if not g then clearLobby();lobbyState('error','BeamGuessr gameplay extension failed to load; check the GE Lua console');return true end
    if not M.applyLayout() then return true end
    navigate('play')
    local ok,enabled=pcall(g.enableLobby,lobbyProfile,true)
    if not ok or enabled~=true then
      say('E','Lobby handoff failed: '..tostring(enabled));clearLobby();lobbyState('error','BeamGuessr lobby initialization failed; check the GE Lua console');return true
    end
    lobbyHandoff=g
    lobbyState('configuring','Configure BeamGuessr while the welcome location initializes.')
  end
  local a=beamngEarth_api
  if not a or not a.inWorld or not a.inWorld() then lobbyProfileStage('Earth world initialization');return true end
  local ready=a.ready and a.ready()==true
  local core=rawget(_G,'beamngEarth_core');local st
  if core and type(core._state)=='function' then local ok,v=pcall(core._state);if ok and type(v)=='table' then st=v end end
  local committed=st and st.anchorId~=nil and not (st.pending or st.teleportRetry or st.rebasing or st.loadingFault) and a.connected and a.connected()==true and not (a.rebasing and a.rebasing())
  if (st and (st.pending or st.teleportRetry or st.rebasing or st.loadingFault)) or (a.rebasing and a.rebasing()) or (not ready and not ((hookUsed or lobbyRedirect) and committed)) then lobbyProfileStage(lobbyRedirect and 'Lobby redirect / Earth readiness' or 'Earth world readiness');return true end
  lobbyProfileStage('Lobby destination / HUD handoff')
  local p=a.pose and a.pose()
  if not p or type(p.lat)~='number' or type(p.lon)~='number' then return true end
  local dlat,dlon=math.rad(p.lat-WELCOME.lat),math.rad(p.lon-WELCOME.lon)
  local h=math.sin(dlat/2)^2+math.cos(math.rad(p.lat))*math.cos(math.rad(WELCOME.lat))*math.sin(dlon/2)^2
  if 12742*math.asin(math.sqrt(math.max(0,math.min(1,h))))>=.25 then
    if not ready then lobbyProfileStage('Waiting for welcome destination');return true end
    restoreStartup()
    if not lobbyRedirect then
      lobbyRedirect=true;lobbyState('loading','Redirecting to the configuration lobby')
      local ok,result=pcall(a.teleport,WELCOME.lat,WELCOME.lon,'BeamGuessr welcome')
      if not ok or not result then clearLobby();lobbyState('error','Welcome teleport rejected; open BeamGuessr HUD manually');return true end
      return true
    end
    return true
  end
  restoreStartup()
  clearLobby();watchHUD();lobbyState('ready','Configure BeamGuessr in the HUD.')
  return true
end
function M.launch(options,model,vehicleConfig,useNative)
  if pending then status('loading',30,'Earth launch is already in progress',true);return false end
  status('prepare',10,'Checking BeamNG.Earth installation',true)
  if type(setExtensionUnloadMode)=='function' then setExtensionUnloadMode('beamGuessrLauncher','manual') end
  if not available() then return fail('BeamNG.Earth level not mounted. Start Earth normally first.') end
  if activeMP() then return fail('BeamGuessr is single-player only') end
  if options then
    if useNative and (not nativeRequest or earthWorld()) then return fail('Native vehicle request unavailable; select the vehicle again') end
    if not useNative and not validVehicle(model,vehicleConfig) then return fail('Selected vehicle is unavailable; reopen vehicle selection') end
    local g=game();if not g then return fail('BeamGuessr gameplay extension failed to load; check the GE Lua console') end;local reason;plan,reason=g.prepareLaunch(options)
    if not plan then return fail(reason or 'Unable to select a mystery location') end
    staged,firstFailures,lastFailure,failedLocations=false,0,-100,{}
    selected={model=model,config=vehicleConfig,native=useNative==true};if useNative then selected.model=nativeRequest.model;selected.options=nativeRequest.options end;vehicleStarted,vehicleAge,oldVehicle,hookUsed,adopted=false,0,nil,false,false
    hudAck,playRequested,nextPlayRequest,playRequests=false,false,0,0
    if not earthWorld() and not installStartup(plan) then return fail('This Earth version does not expose the expected startup-place interface') end
  else plan=nil end
  if earthWorld() and not plan then
    if M.applyLayout() then watchHUD();status('ready',100,'BeamGuessr HUD ready',true);return true end
    return fail('Could not apply BeamGuessr HUD layout')
  end
  if not freeroam_freeroam or not freeroam_freeroam.startFreeroam then return fail('Freeroam launcher unavailable') end
  pending,age=true,0
  status('loading',30,'Launching BeamNG.Earth',true)
  local ok,err=true,nil
  if not earthWorld() then
    restoreNative()
    ok,err=pcall(freeroam_freeroam.startFreeroam,'levels/beamng_earth/')
  end
  if not ok or err==false then return fail('Earth launch failed: '..tostring(err)) end
  return true
end
function M.hudReady(token)
  if pending and staged and playRequested then local g=extensions and extensions.beamGuessr;if g and g.launchToken and g.launchToken()==tonumber(token) then hudAck=true end end
end
function M.onUpdate(dt)
  dt=math.max(0,tonumber(dt) or 0)
  if updateLobby(dt) then return end
  if nativeReturn then
    nativeReturn=false
    if not navigate('menu.beamguessr') then nativeState('error','Could not reopen BeamGuessr settings; open More > BeamGuessr again') end
  end
  if nativeRestore then
    nativeAge=(nativeAge or 0)+dt
    if nativeAge>600 then restoreNative();nativeState('error','Vehicle selection expired. Reopen BeamGuessr to retry.') end
  end
  if not pending then
    -- Earth may apply its Freeroam layout after our initial switch. Repair only
    -- during a bounded launch window, only for the known Earth/legacy layouts.
    if watch<=0 then return end
    if not earthWorld() or activeMP() then watch=0;return end
    watch=watch-dt;repairCooldown=repairCooldown-dt
    local st=core_gamestate and core_gamestate.state or {}
    if repairCooldown<=0 and repairs<3 and (st.appLayout=='beamngEarth' or st.appLayout=='beamGuessr' or st.appLayout=='beamGuessrClean' or st.appLayout=='beamGuessrCleanV2' or st.appLayout=='beamGuessrCleanV3' or st.appLayout=='beamGuessrCleanV4' or st.appLayout=='beamGuessrCleanV5' or st.appLayout=='beamGuessrCleanV6' or st.appLayout=='beamGuessrDebugHUDV2' or st.appLayout=='beamGuessrCleanV7' or st.appLayout=='beamGuessrDebugHUDV3') then
      repairs=repairs+1;repairCooldown=2
      say('I','Reapplying clean HUD after Earth/legacy layout switch')
      M.applyLayout()
    end
    return
  end
  age=age+dt
  if lastStage and age-(lastStatus or 0)>=1 then
    lastStatus=age
    if guihooks then guihooks.trigger('BeamGuessrLaunchState',{stage=lastStage,progress=lastProgress,message=lastMessage,elapsed=age}) end
  end
  if age>900 then return fail('Timed out awaiting Earth; choose BeamGuessr HUD layout manually') end
  if not earthWorld() then return end
  if not vehicleStarted and not (plan and plan.redirected) then status('world',55,'Waiting for Earth world readiness') end
  local a=beamngEarth_api
  if not a or not a.inWorld or not a.inWorld() then return end
  local g
  if plan then
    g=game();if not g then return fail('BeamGuessr gameplay extension failed to load; check the GE Lua console') end
    if staged and not adopted and not g.launchStaged() then return M.cancel() end
    if not staged then staged=g.stageLaunch(plan);if not staged then return fail('Could not stage first round') end end
    -- Avoid repeatedly rebuilding HUD apps while the native loading route is active.
    -- Layout is applied at the explicit Play handoff below.
    local c=beamngEarth_core;local st=c and c._state and c._state()
    if st and st.loadingFault and not (st.pending or st.teleportRetry or st.rebasing) and a.connected and a.connected() and age-lastFailure>=3 then
      if firstFailures>=3 then return fail('Repeated first-round location loading failures; retry game') end
      restoreStartup();if plan.index then failedLocations[plan.index]=true end
      local replacement,reason=g.prepareLaunch(plan.config,failedLocations)
      if not replacement then return fail(reason or 'No replacement location') end
      firstFailures=firstFailures+1;lastFailure=age;replacement.failed=failedLocations;plan=replacement;staged=g.stageLaunch(plan)
      if not staged then return fail('Could not stage replacement location') end
      status('replacement',55,'First location failed; loading replacement (no round used)',true)
      local ok,result=pcall(a.teleport,plan.lat,plan.lon,'BeamGuessr')
      if not ok or not result then say('W','Replacement teleport refused; waiting for Earth recovery') end
      return
    end
  end
  if not a.ready or not a.ready() then return end
  if core_gamestate and core_gamestate.loading and core_gamestate.loading() then return end
  local fr=freeroam_freeroam and freeroam_freeroam.state
  if fr and fr.freeroamActive==false then return end
  if plan then
    if hookRestore then say('I','Startup coordinate lookup used: '..tostring(hookUsed)) end
    restoreStartup()
    -- Replace the vehicle only once the first terrain is present, before the round timer.
    if selected and selected.native and not player() then status('vehicle',70,'Waiting for selected native vehicle');return end
    if selected and selected.model and selected.model~='' then
      if not vehicleStarted then
        status('vehicle',70,'Preparing selected vehicle')
        oldVehicle=player();vehicleStarted=true;vehicleAge=0
        local opts={};for k,v in pairs(selected.options or {}) do opts[k]=v end; if selected.config and selected.config~='' then opts.config=selected.config end
        if not core_vehicles or not core_vehicles.replaceVehicle then return fail('Vehicle replacement unavailable') end
        local ok,result=pcall(core_vehicles.replaceVehicle,selected.model,opts)
        if not ok or result==false then return fail('Selected vehicle could not be spawned') end
        return
      end
      vehicleAge=vehicleAge+dt
      local v=player();if not v or (v==oldVehicle and vehicleAge<2) then if vehicleAge>30 then return fail('Selected vehicle did not become ready') end;return end
      if type(v.getJBeamFilename)=='function' then
        local actual=tostring(v:getJBeamFilename() or ''):gsub('\\','/'):gsub('%.jbeam$',''):match('([^/]+)$')
        if actual and actual~=selected.model and v==oldVehicle then if vehicleAge>30 then return fail('Selected vehicle did not become ready') end;return end
      end
    end
    local pose=a.pose and a.pose()
    if not pose or type(pose.lat)~='number' or type(pose.lon)~='number' then return end
    local dlat=math.rad(pose.lat-plan.lat);local dlon=math.rad(pose.lon-plan.lon)
    local h=math.sin(dlat/2)^2+math.cos(math.rad(pose.lat))*math.cos(math.rad(plan.lat))*math.sin(dlon/2)^2
    local km=12742*math.asin(math.sqrt(math.max(0,math.min(1,h))))
    if km>=2 then
      -- Never silently score an unrelated staging location. If the startup hook
      -- was ignored, request the original planned coordinate once, explicitly.
      if not plan.redirected then
        plan.redirected=true;status('redirect',65,'Earth did not use startup coordinate; redirecting to round one',true)
        local ok,result=pcall(a.teleport,plan.lat,plan.lon,'BeamGuessr')
        if not ok or not result then return fail('Earth rejected the first-round coordinate') end
      end
      return
    end
    -- Apply the HUD once, request the actual gameplay route, then hold the
    -- startup gate until the app receives and acknowledges this round's token.
    -- If the router is missing, keep a compatibility path for older versions.
    if not M.applyLayout() then return end
    if not playRequested then
      playRequested=true;hudAck=false;playRequests=1;nextPlayRequest=age+5
      status('hud',85,'Opening gameplay and waiting for BeamGuessr HUD',true)
      if ui_router and type(ui_router.navigate)=='function' then
        navigate('play')
      else hudAck=true end
      g.state()
    end
    if not hudAck then
      if age>=nextPlayRequest and playRequests<3 then
        playRequests=playRequests+1;nextPlayRequest=age+5;navigate('play')
      end
      -- A remounted HUD will receive the game's published state; do not start
      -- the timer just because the native level finished loading.
      return
    end
    if not adopted then adopted=g.adoptLaunch(plan);if not adopted then return fail('Could not initialize first round') end end
  end
  status('hud',85,'Applying BeamGuessr HUD')
  if M.applyLayout() then pending=false;plan=nil;adopted=false;staged=false;nativeRequest=nil;native.state='idle';watchHUD();status('ready',100,'BeamGuessr HUD ready') end
end
function M.onClientEndMission() watch=0;if pending and staged then M.cancel() end end
function M.cancel()clearLobby();pending=false;watch=0;restoreStartup();restoreNative();nativeRequest=nil;nativeReturn=false;native.state='idle';if adopted or staged then local g=extensions and extensions.beamGuessr;if g and g.cancel then g.cancel() end end;adopted=false;staged=false;plan=nil;status('error',0,'Launch cancelled',true) end
function M.onExtensionUnloaded() clearLobby();restoreStartup();restoreNative();nativeRequest=nil;nativeReturn=false;if pending and (adopted or staged) then local g=extensions and extensions.beamGuessr;if g and g.cancel then g.cancel() end end;pending=false end
return M
