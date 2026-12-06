// Runtime Vue mod entry. Diagnostics distinguish discovery, routes, and menu events.
import { useBridge } from "@/bridge"
import { h, ref, onMounted, onUnmounted, Teleport } from "vue"
const { lua, events } = useBridge()
const source = "BeamGuessr.routes"
const routeName = "menu.beamguessr"
function report(message, detail) {
  console.warn("[BeamGuessrMenu 0.2.26] " + message, detail === undefined ? "" : detail)
}
report("entry evaluated")
// Initialize the stock configurator and open its verified native vehicle route.
const LaunchView = {
  name:"BeamGuessrLaunchView",
  setup(){
    const message=ref("Opening BeamNG's native Freeroam setup…"),fallback=ref(false),failed=ref(false)
    let timer=null
    function command(expr){window.bngApi.engineLua("extensions.load('beamGuessrLauncher'); extensions.beamGuessrLauncher."+expr)}
    function open(){fallback.value=false;failed.value=false;message.value="Preparing the native Earth vehicle selector…";command("openLobbyWizard()");clearTimeout(timer);timer=setTimeout(()=>{if(!failed.value){fallback.value=true;message.value="The native selector has not opened. Retry or use the stock main menu."}},5000)}
    function onState(s){message.value=s?.message||message.value; if(s?.stage==="fallback"||s?.stage==="error"){fallback.value=true;failed.value=s.stage==="error"}}
    function stockMenu(){window.bngApi.engineLua("ui_router.navigate('menu')")}
    function cancel(){command("cancelLobby()");stockMenu()}
    onMounted(()=>{events.on("BeamGuessrLobbyState",onState);open()})
    onUnmounted(()=>{clearTimeout(timer);events.off("BeamGuessrLobbyState",onState)})
    const control={padding:"12px 18px",background:"#344659",border:"1px solid #52677d",borderRadius:"5px",color:"white",cursor:"pointer"}
    const button=(label,fn)=>h("button",{type:"button",onClick:fn,style:control},label)
    return ()=>h(Teleport,{to:"body"},[h("main",{style:{position:"fixed",inset:"0",zIndex:2147483647,background:"#101923",display:"flex",alignItems:"center",justifyContent:"center",color:"#eaf1f8",fontFamily:"Arial,sans-serif",textAlign:"center"}},[h("section",{style:{width:"min(600px,85vw)",background:"#172432",borderRadius:"10px",padding:"28px"}},[h("h1",{style:{fontSize:"44px",color:"#f18a43",margin:"0 0 20px"}},"BeamGuessr"),h("p",{role:"status",style:{lineHeight:"1.5"}},message.value),fallback.value?h("div",{style:{display:"flex",justifyContent:"center",gap:"12px",flexWrap:"wrap",marginTop:"20px"}},[button("Retry",open),button("Open main menu",stockMenu),button("Cancel",cancel)]):null])])])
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
