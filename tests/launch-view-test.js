const vm=require('vm'),fs=require('fs'),assert=require('assert');
let mounted,unmounted,commands=[],timers=new Map(),seq=0,listeners=new Map();
const events={on(n,f){listeners.set(n,f)},off(n,f){assert.equal(f,listeners.get(n));listeners.delete(n)}};
const src=fs.readFileSync('mod/ui/ui-vue/mods/beamGuessr/index.js','utf8').replace(/^import .*$/gm,'').replace(/export function /g,'function ')+'\n;({LaunchView})';
let router={getRoutes:()=>[{name:'menu.freeroam',path:'/menu/freeroam'},{name:'menu.freeroam.vehicle',path:'/menu/freeroam/vehicle'},{name:'menu.freeroam.detail',path:'/menu/freeroam/:id'},{name:'menu.beamguessr',path:'/menu/beamguessr'}]};
const view=vm.runInNewContext(src,{window:{bngApi:{engineLua(...a){commands.push(a)}}},useBridge:()=>({lua:{},events}),h:(tag,props,children)=>({tag,props,children}),ref:value=>({value}),getCurrentInstance:()=>({proxy:{$router:router}}),onMounted:f=>mounted=f,onUnmounted:f=>unmounted=f,Teleport:'teleport',console:{warn(){}},setTimeout:f=>{timers.set(++seq,f);return seq},clearTimeout:id=>timers.delete(id)});

const render=view.LaunchView.setup();mounted();assert(commands[0][0].includes('openLobbyWizard()'));
function nodes(n){if(!n||typeof n!=='object')return [];return [n,...(Array.isArray(n.children)?n.children.flatMap(nodes):[])];}
function click(label){const n=nodes(render()).find(n=>n.tag==='button'&&n.children===label);assert(n,label);n.props.onClick();}
assert(!nodes(render()).some(n=>n.children==='Start game'));listeners.get('BeamGuessrLobbyState')({stage:'fallback',message:'Use stock wizard'});click('Open main menu');assert(commands.at(-1)[0].includes("ui_router.navigate('menu')"));click('Cancel');assert(commands.at(-2)[0].includes('cancelLobby()'));unmounted();assert(!listeners.size&&timers.size===0);
console.log('Native vehicle route request, stock main menu fallback, cancellation and cleanup passed');
