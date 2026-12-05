// Runtime Vue mod entry. Diagnostics distinguish discovery, routes, and menu events.
import { useBridge } from "@/bridge"
import { h, ref, onMounted, onUnmounted, Teleport } from "vue"
const { lua, events } = useBridge()
const source = "BeamGuessr.routes"
const routeName = "menu.beamguessr"
function report(message, detail) {
  console.warn("[BeamGuessrMenu 0.1.21] " + message, detail === undefined ? "" : detail)
}
report("entry evaluated")
const LaunchView = {
  name: "BeamGuessrLaunchView",
  setup() {
    const message = ref("Preparing BeamNG.Earth...")
    const failed = ref(false), progress = ref(5), complete = ref(false)
    let busy = false, watchdog = null
    function clearWatchdog() { if (watchdog !== null) clearTimeout(watchdog); watchdog = null }
    function fail(reason) { clearWatchdog(); busy = false; failed.value = true; message.value = reason; report("launch failed", reason) }
    function onStatus(state) {
      if (!state || !busy) return
      clearWatchdog()
      message.value = state.message || "Loading BeamNG.Earth..."
      progress.value = Math.max(0, Math.min(100, Number(state.progress) || 0))
      if (state.stage === "error") { fail(message.value); return }
      if (state.stage === "ready") { busy = false; complete.value = true; return }
      watchdog = setTimeout(() => fail("No further launch status received. Check beamng.log for BeamGuessrLauncher."), 920000)
    }
    function launch() {
      if (busy) return
      busy = true; complete.value = false; failed.value = false; progress.value = 5; message.value = "Preparing BeamNG.Earth..."
      try {
        const api = window.bngApi
        if (!api || typeof api.engineLua !== "function") throw Error("Engine Lua bridge unavailable")
        // Fire-and-forget: the callback bridge expects an expression, not a Lua chunk with return.
        watchdog = setTimeout(() => fail("No launch acknowledgement received. Check beamng.log for BeamGuessrLauncher."), 15000)
        api.engineLua("extensions.load('beamGuessrLauncher'); extensions.beamGuessrLauncher.launch()")
      } catch (err) { fail(String(err?.message || err)) }
    }
    onMounted(() => { events.on("BeamGuessrLaunchState", onStatus); launch() })
    onUnmounted(() => { clearWatchdog(); events.off("BeamGuessrLaunchState", onStatus) })
    return () => complete.value ? null : h(Teleport, {to:"body"}, [h("main", {style:{position:"fixed",inset:"0",zIndex:2147483647,background:"#101923",display:"flex",flexDirection:"column",alignItems:"center",justifyContent:"center",gap:"1.25rem",color:"#eaf1f8",fontFamily:"Arial,sans-serif",textAlign:"center",pointerEvents:"auto"}}, [
      h("h1", {style:{color:"#f18a43",fontSize:"clamp(42px,7vw,100px)",margin:"0",fontWeight:"800",letterSpacing:"-2px"}}, "BeamGuessr"),
      h("div", {role:"progressbar","aria-label":"Launch stages","aria-valuemin":0,"aria-valuemax":100,"aria-valuenow":progress.value,style:{width:"min(480px,75vw)",height:"8px",background:"#344659",borderRadius:"8px",overflow:"hidden"}}, [h("div", {style:{width:progress.value+"%",height:"100%",background:"#f18a43",transition:"width .3s ease"}})]),
      h("p", {role:"status",style:{margin:"0",maxWidth:"min(600px,85vw)"}}, message.value),
      failed.value ? h("button", {onClick:launch,style:{padding:"10px 18px",color:"white",background:"#344659",border:"1px solid #52677d",borderRadius:"4px",cursor:"pointer"}}, "Retry launch") : null,
      failed.value ? h("button", {onClick:()=>{try{window.bngApi.engineLua("ui_router.navigate('menu')")}catch(err){report("back failed",err)}},style:{padding:"8px 16px",color:"white",background:"#344659",border:"1px solid #52677d",borderRadius:"4px"}}, "Back to menu") : null
    ])])
  }
}
const route = {path:"/menu/beamguessr", name:routeName, component:LaunchView,
  meta:{luaRoute:{title:"BeamGuessr",backTarget:"menu",scopeTree:{"beamguessr-route":{}}}}}
const { component, ...luaRoute } = route
const shared = window.__beamGuessrMenuLifecycle || (window.__beamGuessrMenuLifecycle = {chain:Promise.resolve(), generation:0, handler:null, installed:false, registered:false})
let generation = 0
function addButton(register) {
  report("MainMenuButtons event received", typeof register)
  try { register({title:"BeamGuessr", iconId:"globeSimplified", action:routeName}); report("button submitted") }
  catch(err) { report("button registration failed", err) }
}
function clearListener() { if(shared.handler) events.off("MainMenuButtons",shared.handler); shared.handler=null }
function refresh() { events.emit("BroadcastMainMenuButtons"); report("menu refresh requested") }
async function cleanup() {
  clearListener()
  if(shared.installed) { window.bngRoutes.remove([source]); shared.installed=false }
  if(shared.registered) { await lua.extensions.ui_router_routeManager.unregisterModRoutes(source,{fallbackRoute:"menu"}); shared.registered=false }
}
function queue(work) { shared.chain=shared.chain.catch(()=>{}).then(work).catch(err=>report("lifecycle failure",err)); return shared.chain }
export function onLoad() {
  const ticket=generation=++shared.generation
  report("onLoad entered")
  return queue(async()=>{
    if(ticket!==shared.generation)return
    if(shared.installed || shared.registered) await cleanup()
    // Do not remove a nonexistent matcher on initial startup.
    try {
      window.bngRoutes.add([{path:source,routes:[route]}]); shared.installed=true; report("Vue route added")
      const result=await lua.extensions.ui_router_routeManager.registerModRoutes(source,[luaRoute]); report("Lua route result",result)
      if(!result?.success) throw Error("Lua route rejected: "+JSON.stringify(result))
      shared.registered=true
      if(ticket!==shared.generation)return
      shared.handler=addButton; events.on("MainMenuButtons",addButton); report("menu listener installed")
      refresh()
    } catch(err) { report("registration failed",err); await cleanup(); refresh() }
  })
}
export function onUnload() {
  if(generation!==shared.generation)return Promise.resolve()
  const ticket=++shared.generation
  report("onUnload entered")
  return queue(async()=>{if(ticket!==shared.generation)return;await cleanup();refresh()})
}
