-- Independent menu launch; no replacement of Earth or stock game scripts.
local M={}
local pending,age=false,0
local HUD="beamGuessrClean"
local watch,repairCooldown,repairs=0,0,0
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
  if st.appLayout==HUD then return true end
  local ok,err=pcall(gs.setGameState,st.state or 'freeroam',HUD,st.menuItems or 'freeroam')
  say(ok and 'I' or 'E',ok and 'Applied BeamGuessr HUD layout' or tostring(err))
  return ok and err~=false
end
local function watchHUD() watch,repairCooldown,repairs=30,1,0 end
local lastStage
local function status(stage,progress,message,force)
  if lastStage==stage and not force then return end
  lastStage=stage
  say(stage=='error' and 'E' or 'I',message)
  if guihooks then guihooks.trigger('BeamGuessrLaunchState',{stage=stage,progress=progress,message=message}) end
end
local function fail(message)
  pending=false;status('error',0,message,true);return false
end
function M.launch()
  if pending then status('loading',30,'Earth launch is already in progress',true);return false end
  status('prepare',10,'Checking BeamNG.Earth installation',true)
  if type(setExtensionUnloadMode)=='function' then setExtensionUnloadMode('beamGuessrLauncher','manual') end
  if not available() then return fail('BeamNG.Earth level not mounted. Start Earth normally first.') end
  if activeMP() then return fail('BeamGuessr is single-player only') end
  if earthWorld() then
    if M.applyLayout() then watchHUD();status('ready',100,'BeamGuessr HUD ready',true);return true end
    return fail('Could not apply BeamGuessr HUD layout')
  end
  if not freeroam_freeroam or not freeroam_freeroam.startFreeroam then return fail('Freeroam launcher unavailable') end
  pending,age=true,0
  status('loading',30,'Launching BeamNG.Earth',true)
  local ok,err=pcall(freeroam_freeroam.startFreeroam,'levels/beamng_earth/')
  if not ok or err==false then return fail('Earth launch failed: '..tostring(err)) end
  return true
end
function M.onUpdate(dt)
  dt=math.max(0,tonumber(dt) or 0)
  if not pending then
    -- Earth may apply its Freeroam layout after our initial switch. Repair only
    -- during a bounded launch window, only for the known Earth/legacy layouts.
    if watch<=0 then return end
    if not earthWorld() or activeMP() then watch=0;return end
    watch=watch-dt;repairCooldown=repairCooldown-dt
    local st=core_gamestate and core_gamestate.state or {}
    if repairCooldown<=0 and repairs<3 and (st.appLayout=='beamngEarth' or st.appLayout=='beamGuessr') then
      repairs=repairs+1;repairCooldown=2
      say('I','Reapplying clean HUD after Earth/legacy layout switch')
      M.applyLayout()
    end
    return
  end
  age=age+dt
  if age>900 then return fail('Timed out awaiting Earth; choose BeamGuessr HUD layout manually') end
  if not earthWorld() then return end
  status('world',55,'Waiting for Earth world readiness')
  local a=beamngEarth_api
  if not a or not a.inWorld or not a.inWorld() or not a.ready or not a.ready() then return end
  if core_gamestate and core_gamestate.loading and core_gamestate.loading() then return end
  local fr=freeroam_freeroam and freeroam_freeroam.state
  if fr and fr.freeroamActive==false then return end
  status('hud',85,'Applying BeamGuessr HUD')
  if M.applyLayout() then pending=false;watchHUD();status('ready',100,'BeamGuessr HUD ready') end
end
function M.onClientEndMission() watch=0 end
function M.cancel()pending=false;watch=0;status('error',0,'Launch cancelled',true) end
return M
