angular.module('beamng.apps').directive('beamGuessrBenchmark', ['$interval', function($interval) {
  return {restrict:'EA', replace:true, scope:true, templateUrl:'/ui/modules/apps/BeamGuessrBenchmark/app.html', link:function(scope,element){
    scope.d={}; scope.received=false; scope.collapsed=false; scope.togglePanel=function(){scope.collapsed=!scope.collapsed;};
    var lastReceived=0;
    scope.bench={mode:'data',radius:1,delay:0,drive:180,lobby:120,results:15,timeout:900,driveMode:'random',speed:50,guessSeed:1729};
    scope.suite={enabled:false,custom:false,modes:{off:true,data:true,world:true},repeats:1,rotate:true,gap:15,autoSave:true,seedPolicy:'fixed',locationRng:1729,region:'world',rounds:5,gameSeedsText:''};
    // BG1/BG2/BG3 game seed decoding, kept in sync with the gameplay HUD.
    var seedFlags=['freecam','firstPerson','labels','skip','notes','roads','roadOnly','splash','resets','lightMap','confirmStart'];
    var seedAlphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_';
    var seedTimes=[0,120,300,600,900,1200,1500],seedCounts=[1,3,5,10],seedRanges=[0,1,2,3,5,8,10,11.4,15,17,22.8,25,33,34.2,50,57,100,250,500];
    var seedRegions=['world','na','sa','eu','af','as','oc','country:united-states-of-america','country:united-kingdom'];
    var seedModes=['off','data','world'],seedRadii=[1,2,3,5],seedDelays=[0,5,15,30];
    // Six-bit streaming writer/reader avoid 32-bit JS truncation of 38/39-bit coordinates.
    function seedWriter(){var out='',acc=0,n=0;return {put:function(v,bits){if(!Number.isSafeInteger(v)||v<0||v>=Math.pow(2,bits))throw Error('Seed value out of range');while(bits){var k=Math.min(6-n,bits),q=Math.pow(2,bits-k);acc=acc*Math.pow(2,k)+Math.floor(v/q);v%=q;bits-=k;n+=k;if(n===6){out+=seedAlphabet[acc];acc=0;n=0;}}},finish:function(){return out+(n?seedAlphabet[acc*Math.pow(2,6-n)]:'');}};}
    function seedReader(b){var i=0,acc=0,n=0;return {get:function(bits){var v=0;while(bits){if(!n){if(i>=b.length)throw Error('Truncated seed');acc=seedAlphabet.indexOf(b[i++]);if(acc<0)throw Error('Invalid seed character');n=6;}var k=Math.min(n,bits),q=Math.pow(2,n-k);v=v*Math.pow(2,k)+Math.floor(acc/q);acc%=q;n-=k;bits-=k;}return v;},done:function(){return i===b.length&&acc===0;}};}
    function seedCheck(b){var h=0xffff;for(var i=0;i<b.length;i++){h^=seedAlphabet.indexOf(b[i])<<8;for(var j=0;j<8;j++)h=((h<<1)^((h&0x8000)?0x1021:0))&0xffff;}var w=seedWriter();w.put(h,16);return w.finish();}
    function seedEnum(a,v){var i=a.indexOf(v);if(i<0)throw Error('Unknown seed option');return i;}
    function seedGetEnum(r,a,b){var i=r.get(b);if(i>=a.length)throw Error('Unknown seed option');return a[i];}
    function seedCoordValid(p){return p&&Number.isFinite(p.lat)&&Number.isFinite(p.lon)&&Math.abs(p.lat)<=90&&Math.abs(p.lon)<=180;}
    function decodeSeed3(code){var b=code.slice(4,-3);if(!b||!/^[A-Za-z0-9_-]+$/.test(b)||seedCheck(b)!==code.slice(-3))throw Error('Invalid seed checksum');var r=seedReader(b);
      var c={seconds:seedGetEnum(r,seedTimes,3),rounds:seedGetEnum(r,seedCounts,2),rangeKm:seedGetEnum(r,seedRanges,5)},flags=r.get(11);
      seedFlags.forEach(function(k,i){c[k]=!!(flags&(1<<i));});c.guessTarget=r.get(1)?'current':'start';c.cacheMode=seedGetEnum(r,seedModes,2);c.cacheRadius=seedGetEnum(r,seedRadii,2);c.cacheDelay=seedGetEnum(r,seedDelays,2);var raw=!!r.get(1),region=r.get(4);if(raw===c.roadOnly)throw Error('Invalid coordinate format');
      if(region===15){var n=r.get(7);c.region='';while(n--)c.region+=String.fromCharCode(r.get(7));if(!/^[a-z0-9:-]+$/.test(c.region))throw Error('Invalid region');}else{if(region>=seedRegions.length)throw Error('Invalid region');c.region=seedRegions[region];}
      var view=new DataView(new ArrayBuffer(8)),locations=[];function float(){view.setUint32(0,r.get(32));view.setUint32(4,r.get(32));return view.getFloat64(0);}
      for(var i=0;i<c.rounds;i++){var p=raw?{lat:float(),lon:float()}:{lat:(r.get(38)-90000000000)/1e9,lon:(r.get(39)-180000000000)/1e9};if(!seedCoordValid(p))throw Error('Invalid coordinate');locations.push(p);}
      c.home=c.resets;c.homePause=false;if(!r.done()){var extra=r.get(6);if(extra<1||extra>3||!r.done())throw Error('Trailing seed data');if(extra&1)c.home=!c.resets;c.homePause=!!(extra&2);}return {schema:1,config:c,locations:locations};
    }
    function decodeSeed(code){if(code.indexOf('BG3:')===0)return decodeSeed3(code);if(code.indexOf('BG1:')===0)return JSON.parse(atob(code.slice(4)));if(code.indexOf('BG2:')!==0)throw Error();var b=code.slice(4);if(!/^[A-Za-z0-9_-]+$/.test(b))throw Error();b=b.replace(/-/g,'+').replace(/_/g,'/');while(b.length%4)b+='=';var a=JSON.parse(atob(b));if(!Array.isArray(a)||[1,3,5,10].indexOf(a[1])<0||a.length!==9+2*a[1]||!Number.isInteger(a[4])||a[4]<0||a[4]>=1<<seedFlags.length||[0,1].indexOf(a[5])<0||[0,1,2].indexOf(a[6])<0)throw Error();var c={seconds:a[0],rounds:a[1],region:a[2],rangeKm:a[3],guessTarget:a[5]?'current':'start',cacheMode:['off','data','world'][a[6]],cacheRadius:a[7],cacheDelay:a[8]};seedFlags.forEach(function(k,i){c[k]=!!(a[4]&(1<<i));});var p=[];for(var i=9;i<a.length;i+=2){if(typeof a[i]!=='number'||!Number.isFinite(a[i])||Math.abs(a[i])>90||typeof a[i+1]!=='number'||!Number.isFinite(a[i+1])||Math.abs(a[i+1])>180)throw Error();p.push({lat:a[i],lon:a[i+1]});}return {schema:1,config:c,locations:p};}
    var initial={mode:'data',radius:1,delay:0,drive:180,lobby:120,results:15,timeout:900,driveMode:'random',speed:50,guessSeed:1729};
    var keys=Object.keys(initial);
    var ranges={drive:[10,1500],lobby:[0,600],results:[0,120],timeout:[60,3600],speed:[5,120],guessSeed:[1,2147483646]};
    var choices={mode:['off','data','world'],radius:[1,2,3,5],delay:[0,5,15,30],driveMode:['random','stationary']};
    function integer(v,lo,hi){return Number.isInteger(v)&&v>=lo&&v<=hi;}
    function validField(k,v){return choices[k]?choices[k].indexOf(v)>=0:!!ranges[k]&&integer(v,ranges[k][0],ranges[k][1]);}
    function isObject(x){return x!==null&&typeof x==='object'&&!Array.isArray(x);}
    function allowed(x,fields){return isObject(x)&&Object.keys(x).every(function(k){return fields.indexOf(k)>=0;});}
    function validLabel(x){return typeof x==='string'&&/^[A-Za-z0-9 _.\-]{1,60}$/.test(x);}
    function cleanCase(c){var out={label:c.label,mode:c.mode};keys.forEach(function(k){if(k!=='mode'&&c[k]!==undefined&&c[k]!==null)out[k]=c[k];});return out;}
    function resolve(c,defaults){var out={label:c.label};keys.forEach(function(k){out[k]=c[k]===undefined||c[k]===null?defaults[k]:c[k];});return out;}
    function validRun(c){return validLabel(c.label)&&keys.every(function(k){return validField(k,c[k]);});}
    scope.suite.cases=[{label:'Off baseline',mode:'off'},{label:'Medium 1km',mode:'data',radius:1},{label:'High 1km',mode:'world',radius:1}];
    scope.configIO={text:'',message:''};scope.caseEditor={index:-1};
    scope.overrideFields=[{key:'radius',label:'Radius (km)',options:choices.radius},{key:'delay',label:'Cache delay (s)',options:choices.delay},{key:'driveMode',label:'Activity',options:choices.driveMode},{key:'drive',label:'Round time (s)',min:10,max:1500},{key:'lobby',label:'Lobby (s)',min:0,max:600},{key:'results',label:'Results (s)',min:0,max:120},{key:'timeout',label:'Timeout (s)',min:60,max:3600},{key:'speed',label:'AI speed (km/h)',min:5,max:120},{key:'guessSeed',label:'Guess RNG',min:1,max:2147483646}];
    scope.effectiveCase=function(c){return resolve(c,scope.bench);};
    scope.addCase=function(){if(scope.isRunning()||scope.suite.cases.length>=15)return;scope.suite.cases.push({label:'Case '+(scope.suite.cases.length+1),mode:scope.bench.mode});scope.caseEditor.index=scope.suite.cases.length-1;};
    scope.duplicateCase=function(i){if(scope.isRunning()||scope.suite.cases.length>=15)return;var c=cleanCase(scope.suite.cases[i]);c.label=(c.label+' copy').slice(0,60);scope.suite.cases.splice(i+1,0,c);scope.caseEditor.index=i+1;};
    scope.removeCase=function(i){if(scope.isRunning()||scope.suite.cases.length<=1)return;scope.suite.cases.splice(i,1);scope.caseEditor.index=-1;};
    scope.moveCase=function(i,d){var a=scope.suite.cases,j=i+d;if(scope.isRunning()||j<0||j>=a.length)return;var c=a.splice(i,1)[0];a.splice(j,0,c);scope.caseEditor.index=j;};
    scope.loadModeCases=function(){if(scope.isRunning())return;scope.suite.cases=scope.selectedModes().map(function(m){return {label:m,mode:m};});if(!scope.suite.cases.length)scope.suite.cases=[{label:'Case 1',mode:'data'}];scope.suite.custom=true;scope.caseEditor.index=-1;};
    scope.gameCount=function(){return (scope.suite.custom?scope.suite.cases.length:scope.selectedModes().length)*scope.suite.repeats;};
    scope.planCases=function(){return scope.suite.custom?scope.suite.cases.map(function(c){return resolve(c,scope.bench);}):scope.selectedModes().map(function(m){return resolve({label:m,mode:m},scope.bench);});};
    scope.previewPlan=function(){var c=scope.planCases(),out=[];if(!integer(scope.suite.repeats,1,5)||c.length*scope.suite.repeats>15)return out;for(var r=0;r<scope.suite.repeats;r++)for(var i=0;i<c.length;i++)out.push(c[(i+(scope.suite.rotate?r:0))%c.length].label);return out;};
    function validLocations(q){return ['fixed','paired','random','listed'].indexOf(q.seedPolicy)>=0&&integer(q.locationRng,1,2147483646)&&typeof q.region==='string'&&/^(world|na|sa|eu|af|as|oc|country:[a-z0-9-]+|state:[a-z]{2})$/.test(q.region)&&q.region.length<=127&&[1,3,5,10].indexOf(q.rounds)>=0;}
    function seedCodes(q){return typeof q.gameSeedsText==='string'?q.gameSeedsText.trim().split(/\s+/).filter(Boolean):[];}
    function validateCodes(q,count){var codes=seedCodes(q);if(q.seedPolicy==='fixed'&&codes.length>1||q.seedPolicy==='listed'&&codes.length!==count||['random','paired'].indexOf(q.seedPolicy)>=0&&codes.length)return false;try{return codes.every(function(code){var v=code.length<=24000&&decodeSeed(code);return !!(v&&v.schema===1&&v.config&&Array.isArray(v.locations)&&[1,3,5,10].indexOf(v.config.rounds)>=0&&v.locations.length===v.config.rounds&&v.locations.every(seedCoordValid));});}catch(e){return false;}}
    function luaJSON(v){return "jsonDecode('"+JSON.stringify(v).replace(/\\/g,'\\\\').replace(/'/g,"\\'")+"')";}
    scope.setSeedPolicy=function(p){if(scope.isRunning())return;scope.suite.seedPolicy=p;if(p==='paired'||p==='random')scope.suite.gameSeedsText='';};
    scope.newLocationRng=function(){if(!scope.isRunning())scope.suite.locationRng=1+Math.floor(Math.random()*2147483646);};
    function validSuite(q,cases){return validLocations(q)&& integer(q.repeats,1,5)&&integer(q.gap,0,600)&&typeof q.rotate==='boolean'&&typeof q.autoSave==='boolean'&&cases.length>=1&&cases.length*q.repeats<=15&&cases.every(validRun)&&validateCodes(q,cases.length*q.repeats);}
    function configFromUI(){var q=scope.suite;return {schema:1,defaults:scope.bench,cases:q.enabled?(q.custom?q.cases.map(cleanCase):scope.selectedModes().map(function(m){return {label:m,mode:m};})): [{label:'Single run',mode:scope.bench.mode}],repeats:q.enabled?q.repeats:1,rotate:q.enabled?q.rotate:false,gap:q.enabled?q.gap:0,autoSave:q.autoSave,seedPolicy:q.enabled?q.seedPolicy:'fixed',locationRng:q.locationRng,region:q.region,rounds:q.rounds,gameSeeds:q.enabled?seedCodes(q):[]};}
    function parseConfig(text){
      if(typeof text!=='string'||text.length>24000)throw Error('Config is missing or too large.');
      text=text.trim();if(text.slice(0,5)==='BGS1:')text=text.slice(5).trim();
      var q=JSON.parse(text);
      if(!allowed(q,['schema','defaults','cases','repeats','rotate','gap','autoSave','seedPolicy','locationRng','region','rounds','gameSeeds','timingPreset'])||q.schema!==1||!Array.isArray(q.cases))throw Error('Expected schema 1 and a cases array.');
      var d=q.defaults===undefined?{}:q.defaults;
      if(!allowed(d,keys)||!Object.keys(d).every(function(k){return validField(k,d[k]);}))throw Error('Invalid shared defaults or unknown setting.');
      var base=Object.assign({},initial),presets={smoke:[10,0,0,900],quick:[30,15,5,900],standard:[180,120,15,900],extended:[300,180,30,1800]};if(q.timingPreset!==undefined){if(!Object.prototype.hasOwnProperty.call(presets,q.timingPreset))throw Error('Unknown timing preset.');['drive','lobby','results','timeout'].forEach(function(k,i){base[k]=presets[q.timingPreset][i];});}keys.forEach(function(k){if(d[k]!==undefined)base[k]=d[k];});
      var cases=q.cases.map(function(c,i){if(!allowed(c,['label'].concat(keys))||!validLabel(c.label)||!validField('mode',c.mode)||!Object.keys(c).every(function(k){return k==='label'||validField(k,c[k]);}))throw Error('Invalid case '+(i+1)+' (check label, mode and settings).');return cleanCase(c);});
      var out={schema:1,defaults:base,cases:cases,repeats:q.repeats===undefined?1:q.repeats,rotate:q.rotate===undefined?true:q.rotate,gap:q.gap===undefined?15:q.gap,autoSave:q.autoSave===undefined?true:q.autoSave,seedPolicy:q.seedPolicy===undefined?'fixed':q.seedPolicy,locationRng:q.locationRng===undefined?1729:q.locationRng,region:q.region===undefined?'world':q.region,rounds:q.rounds===undefined?5:q.rounds};
      if(q.gameSeeds!==undefined&&(!Array.isArray(q.gameSeeds)||!q.gameSeeds.every(function(v){return typeof v==='string'&&v.length<=24000&&!/\s/.test(v);})||q.gameSeeds.length>15))throw Error('Invalid gameSeeds list.');
      out.gameSeeds=q.gameSeeds||[];out.gameSeedsText=out.gameSeeds.join('\n');
      if(!validSuite(out,cases.map(function(c){return resolve(c,base);})))throw Error('Invalid suite options or more than 15 games.');return out;
    }
    scope.exportConfig=function(pretty){if(scope.isRunning())return;try{var q=parseConfig(JSON.stringify(configFromUI()));delete q.gameSeedsText;scope.configIO.text=(pretty?'':'BGS1:')+JSON.stringify(q,null,pretty?2:0);scope.configIO.message='Configuration generated. Select and copy or save as text.';}catch(e){scope.configIO.message=e.message;}};
    scope.importConfig=function(){if(scope.isRunning())return;try{var q=parseConfig(scope.configIO.text);scope.bench=q.defaults;scope.suite.enabled=true;scope.suite.custom=true;scope.suite.cases=q.cases;scope.suite.repeats=q.repeats;scope.suite.rotate=q.rotate;scope.suite.gap=q.gap;scope.suite.autoSave=q.autoSave;scope.suite.seedPolicy=q.seedPolicy;scope.suite.locationRng=q.locationRng;scope.suite.region=q.region;scope.suite.rounds=q.rounds;scope.suite.gameSeedsText=q.gameSeedsText;scope.caseEditor.index=-1;scope.configIO.message='Loaded '+q.cases.length+' cases. '+(q.gameSeeds.length?'Embedded game seeds loaded.':q.seedPolicy==='fixed'?'Import the desired game seed separately.':'Locations will be generated at start.');}catch(e){scope.configIO.message='Import rejected: '+e.message;}};
    scope.selectConfig=function(){if(element){var a=element[0].querySelector('.bgb-config-text');if(a){a.focus();a.select();scope.configIO.message='Selected; press Ctrl+C.';}}};
    scope.isRunning=function(){return !!((scope.d.benchmark&&scope.d.benchmark.active)||(scope.d.suite&&scope.d.suite.active));};
    scope.selectedModes=function(){return ['off','data','world'].filter(function(m){return scope.suite.modes[m]===true;});};
    scope.applyPreset=function(name,all){if(scope.isRunning())return;var presets={smoke:[10,0,0,900],quick:[30,15,5,900],standard:[180,120,15,900],extended:[300,180,30,1800]};var p=presets[name];if(p){scope.bench.drive=p[0];scope.bench.lobby=p[1];scope.bench.results=p[2];scope.bench.timeout=p[3];if(all)scope.suite.cases.forEach(function(c){['drive','lobby','results','timeout'].forEach(function(k){delete c[k];});});}};
    scope.benchModes=[{label:'Off',value:'off'},{label:'Medium',value:'data'},{label:'High',value:'world'}];
    scope.startBenchmark=function(){
      if(!scope.canStart())return;
      var b=scope.bench,nums=[b.radius,b.delay,b.drive,b.lobby,b.results,b.timeout];
      if(['off','data','world'].indexOf(b.mode)<0||nums.some(function(n){return typeof n!=='number'||!Number.isInteger(n);}))return;
      var args=nums.join(',')+','+JSON.stringify(b.driveMode)+','+b.speed+','+b.guessSeed;
      if(scope.suite.enabled&&(scope.suite.custom||scope.suite.seedPolicy!=='fixed'||seedCodes(scope.suite).length)){var q=scope.suite;var seedOptions={policy:q.seedPolicy,rng:q.locationRng,region:q.region,rounds:q.rounds,seeds:seedCodes(q).map(decodeSeed),codes:seedCodes(q)};bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.startBenchmarkPlan('+luaJSON(scope.planCases())+','+q.repeats+','+q.rotate+','+q.gap+','+q.autoSave+','+luaJSON(seedOptions)+') end');}
      else if(scope.suite.enabled){var q=scope.suite;var modes='{'+scope.selectedModes().map(function(mode){return JSON.stringify(mode);}).join(',')+'}';bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.startBenchmarkSuite('+modes+','+q.repeats+','+(q.rotate===true)+','+q.gap+','+(q.autoSave===true)+','+args+') end');}
      else bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.startBenchmark('+JSON.stringify(b.mode)+','+args+') end');
      scope.refresh(true);
    };
    scope.stopBenchmark=function(){if(!scope.received||!scope.isRunning())return;bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.stopBenchmark() end');scope.refresh(true);};
    scope.canStart=function(){
      var b=scope.bench;
      return !!(scope.received&&(scope.d.benchmarkSeedReady||(scope.suite.enabled&&(scope.suite.seedPolicy!=='fixed'||seedCodes(scope.suite).length>0)&&scope.d.benchmarkLobbyReady))&&!scope.isRunning()&&keys.every(function(k){return validField(k,b[k]);})&&(!scope.suite.enabled||validSuite(scope.suite,scope.planCases())));
    };
    scope.completedRounds=function(){return ((scope.d.benchmark||{}).runs||[]).filter(function(r){return r.endedUnix!==undefined&&r.endedUnix!==null;}).length;};
    scope.refresh=function(force){
      // Reuse the debug app's broadcast when present, instead of requesting two full reports per second.
      if(force||Date.now()-lastReceived>1500)bngApi.engineLua('if not extensions.beamGuessr then extensions.load("beamGuessr") end; if extensions.beamGuessr then extensions.beamGuessr.debugState() end');
    };
    scope.$on('BeamGuessrDebug',function(e,data){if(!data)return;lastReceived=Date.now();scope.$evalAsync(function(){scope.received=true;scope.d=data;});});
    var timer=$interval(function(){scope.refresh(false);},1000);scope.refresh(true);
    scope.$on('$destroy',function(){$interval.cancel(timer);});
  }};
}]);
