angular.module('beamng.apps').directive('beamGuessr', ['$http', '$interval', function($http, $interval) {
  return {restrict:'EA', replace:true, templateUrl:'/ui/modules/apps/BeamGuessr/app.html', link:function(scope, element) {
    var canvas=element[0].querySelector('canvas'), ctx=canvas.getContext('2d'), world=[], divisions=[], center=[0,0], scale=1, drag=null, disposed=false;
    // CEF may suppress native title tooltips. Render a noninteractive tooltip outside
    // the scrolling app, and clamp its position to the visible viewport.
    var tipRoot=element[0], tipNode=null, tipAnchor=null;
    function hideTooltip(){if(tipNode&&tipNode.parentNode)tipNode.parentNode.removeChild(tipNode);tipNode=tipAnchor=null;}
    function tooltipTarget(node){while(node&&node!==tipRoot){if(node.getAttribute&&node.getAttribute('data-bg-tooltip'))return node;node=node.parentNode;}return null;}
    function showTooltip(e){
      var anchor=tooltipTarget(e.target);if(!anchor||anchor===tipAnchor)return;
      hideTooltip();if(typeof document==='undefined'||!document.body)return;
      tipAnchor=anchor;tipNode=document.createElement('div');tipNode.id='beamguessr-tooltip';tipNode.setAttribute('role','tooltip');
      tipNode.style.cssText='position:fixed;z-index:2147483645;pointer-events:none;box-sizing:border-box;max-width:min(300px,calc(100vw - 16px));padding:9px 12px;background:#243445;color:#f2f5f8;border:1px solid #71869a;border-radius:6px;box-shadow:0 4px 12px rgba(0,0,0,.45);font:13px/1.4 Arial,sans-serif;white-space:normal;overflow-wrap:break-word;text-align:left;';
      tipNode.textContent=anchor.getAttribute('data-bg-tooltip');document.body.appendChild(tipNode);
      var r=anchor.getBoundingClientRect(),t=tipNode.getBoundingClientRect(),w=window.innerWidth||document.documentElement.clientWidth,h=window.innerHeight||document.documentElement.clientHeight;
      var x=Math.max(8,Math.min(w-t.width-8,r.left+(r.width-t.width)/2));
      var y=r.bottom+8;if(y+t.height>h-8)y=r.top-t.height-8;y=Math.max(8,Math.min(h-t.height-8,y));
      tipNode.style.left=x+'px';tipNode.style.top=y+'px';
    }
    function leaveTooltip(e){if(tooltipTarget(e.relatedTarget)!==tipAnchor)hideTooltip();}
    var tooltipEvents={mouseover:showTooltip,mouseout:leaveTooltip,focusin:showTooltip,focusout:leaveTooltip,scroll:hideTooltip,click:hideTooltip};
    Object.keys(tooltipEvents).forEach(function(k){tipRoot.addEventListener(k,tooltipEvents[k],k==='scroll');});
    function removeTooltips(){hideTooltip();Object.keys(tooltipEvents).forEach(function(k){tipRoot.removeEventListener(k,tooltipEvents[k],k==='scroll');});}
    scope.s={};
    // Keep simulation and seeds in kilometers; only the presentation follows BeamNG.
    scope.distanceText=function(km,precision){if(km===null||km===undefined||!isFinite(km))return "—";var imperial=scope.s.units==="imperial",v=Number(km)/(imperial?1.609344:1);var text=v.toFixed(precision===undefined?0:precision);if(text.indexOf(".")!==-1)text=text.replace(/0+$/,"").replace(/\.$/,"");return text+(imperial?" mi":" km");};
    scope.drivingDistanceText=function(driven,c){var distance=scope.distanceText(driven);return c&&c.rangeKm?distance.replace(/ (mi|km)$/, "")+" / "+scope.distanceText(c.rangeKm):distance+" / Unlimited";};
    scope.roundAllowance=function(c){return c&&c.rangeKm?scope.distanceText(c.rangeKm)+' driving limit':'Unlimited driving';};
    scope.roundInfo=function(c){return (c&&c.seconds?c.seconds/60+' min':'Unlimited time')+' · '+scope.roundAllowance(c);};
    scope.rangeOptions=[0,1,2,3,5,8,10,11.4,15,17,22.8,25,33,34.2,50,57,100,250,500];
    scope.customTimes=[0,120,300,600,900,1200,1500];scope.customRounds=[1,3,5,10];scope.customTargets=['start','current'];
    scope.setCustom=function(k,v){var allowed={seconds:scope.customTimes,rounds:scope.customRounds,rangeKm:scope.rangeOptions,guessTarget:scope.customTargets};if(scope.selectedMode==='Custom'&&allowed[k]&&allowed[k].indexOf(v)!==-1)scope.cfg[k]=v;};
    scope.cfg={seconds:1500,rounds:5,region:'country:united-states-of-america',rangeKm:57,freecam:true,firstPerson:false,labels:true,skip:true,notes:true,roads:true,roadOnly:true,guessTarget:'start',splash:true,resets:true,cacheMode:'world',cacheRadius:2,cacheDelay:5,lightMap:false,confirmStart:false};
    scope.modes=[{seconds:0,rangeKm:0,freecam:true,resets:true,name:'Practice'},{seconds:1500,rangeKm:57,freecam:true,resets:true,name:'Easy'},{seconds:900,rangeKm:34.2,freecam:false,resets:true,name:'Normal'},{seconds:600,rangeKm:22.8,freecam:false,resets:false,name:'Hard'},{seconds:300,rangeKm:11.4,freecam:false,resets:false,firstPerson:true,name:'Expert'},{name:'Custom',custom:true}];
    scope.selectedMode='Easy';scope.tips={open:false};scope.toggleTips=function(){scope.tips.open=!scope.tips.open;};scope.performance={open:false,info:false};
    scope.togglePerformance=function(){scope.performance.open=!scope.performance.open;};
    scope.togglePerformanceInfo=function(){scope.performance.info=!scope.performance.info;};
    scope.closePerformanceInfo=function(){scope.performance.info=false;};
    scope.setPerformance=function(k,v){var allowed={cacheMode:['off','data','world'],cacheRadius:[1,2,3,5],cacheDelay:[0,5,15,30],confirmStart:[true,false]};if(allowed[k]&&allowed[k].indexOf(v)!==-1)scope.cfg[k]=v;};
    scope.preset=function(m){scope.selectedMode=m.name;if(m.custom)return;scope.cfg={seconds:m.seconds,rounds:5,region:scope.cfg.region,rangeKm:m.rangeKm,freecam:m.freecam,firstPerson:!!m.firstPerson,labels:true,skip:true,notes:true,roads:true,roadOnly:true,guessTarget:'start',splash:true,resets:m.resets,cacheMode:scope.cfg.cacheMode,cacheRadius:scope.cfg.cacheRadius,cacheDelay:scope.cfg.cacheDelay,lightMap:scope.cfg.lightMap,confirmStart:scope.cfg.confirmStart};};
    scope.isPreset=function(m){return scope.selectedMode===m.name;};
    scope.resetCfg=function(){scope.cfg.region='country:united-states-of-america';scope.cfg.cacheMode='world';scope.cfg.cacheRadius=2;scope.cfg.cacheDelay=5;scope.cfg.confirmStart=false;scope.preset(scope.modes[1]);};
    scope.notePins=[];
    scope.clearNotes=function(){scope.notePins=[];draw();};
    scope.clearGuess=function(){scope.pin=null;call('clearPin('+scope.s.attempt+')');draw();};
    function choosePin(g,asNote){if(scope.s.phase!=='driving')return;if(asNote&&scope.s.config.notes){if(scope.notePins.length<30)scope.notePins.push(g);draw();}else if(!asNote)setPin(g);}
    scope.undoNote=function(){scope.notePins.pop();draw();};
    scope.primaryRegions=[{id:'country:united-states-of-america',name:'United States'},{id:'world',name:'Worldwide'},{id:'na',name:'North America'},{id:'eu',name:'Europe'},{id:'country:united-kingdom',name:'United Kingdom'}];
    scope.continents=[{id:'sa',name:'South America'},{id:'af',name:'Africa'},{id:'as',name:'Asia'},{id:'oc',name:'Oceania'}];
    scope.moreRegions=false;
    scope.toggleRegions=function(){scope.moreRegions=!scope.moreRegions;};
    scope.countFor=function(id){return Number(scope.s.regionCounts&&scope.s.regionCounts[id])||0;};
    scope.regionCount=function(){return scope.countFor(scope.cfg.region);};
    scope.selectRegion=function(id){if(scope.cfg.roadOnly&&(id==='world'||scope.countFor(id)))scope.cfg.region=id;};
    scope.regionName=function(){if(!scope.cfg.roadOnly)return 'Worldwide';var list=scope.primaryRegions.concat(scope.continents,scope.s.countries||[]);for(var i=0;i<list.length;i++)if(list[i].id===scope.cfg.region)return list[i].name;return scope.cfg.region;};
    // Append to the UI document, outside the resizable app and its clipping area.
    var lobbyCover=null, enableLobbyCover=false;
    function hideLobbyCover(){if(lobbyCover&&lobbyCover.parentNode)lobbyCover.parentNode.removeChild(lobbyCover);lobbyCover=null;}
    function syncLobbyCover(s){
      if(!enableLobbyCover||s.phase!=='idle'||s.lobbyReady===true||!s.lobby){hideLobbyCover();return;}
      if(lobbyCover||typeof document==='undefined'||!document.body)return;
      lobbyCover=document.createElement('div');lobbyCover.id='beamguessr-lobby-cover';lobbyCover.style.cssText='position:fixed;inset:0;z-index:2147483646;background:#101923;color:#eaf1f8;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:16px;font:16px Arial,sans-serif;text-align:center;pointer-events:auto;padding:24px;';
      var brand=document.createElement('div');brand.textContent='BeamGuessr';brand.style.cssText='font-size:clamp(36px,6vw,80px);font-weight:800;color:#f18a43';lobbyCover.appendChild(brand);
      var msg=document.createElement('div');msg.textContent='Preparing configuration lobby — waiting for scenery';lobbyCover.appendChild(msg);
      document.body.appendChild(lobbyCover);
    }
    var splashNode=null,splashStage=null,splashRound=null,splashFill=null,splashTrack=null,splashMeta=null,splashBegin=null,splashRows=[];
    function hideSplash(){if(splashNode&&splashNode.parentNode)splashNode.parentNode.removeChild(splashNode);splashNode=splashStage=splashRound=splashFill=splashTrack=splashMeta=splashBegin=null;splashRows=[];}
    function showSplash(s){
      if(typeof document==='undefined'||!document.body)return;
      if(!splashNode){
        splashNode=document.createElement('div');splashNode.id='beamguessr-loading-splash';
        splashNode.style.cssText='position:fixed;inset:0;z-index:2147483646;background:#101923;color:#eaf1f8;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:16px;font:16px Arial,sans-serif;text-align:center;pointer-events:auto;overflow:auto;box-sizing:border-box;padding:24px;';
        splashNode.setAttribute('role','status');
        function text(parent,style){var el=document.createElement('div');el.style.cssText=style||'';parent.appendChild(el);return el;}
        var brand=text(splashNode,'font-size:clamp(36px,6vw,80px);font-weight:800;letter-spacing:-2px;color:#f18a43;flex-shrink:0');brand.textContent='BeamGuessr';
        splashRound=text(splashNode,'color:#eaf1f8');
        var panel=document.createElement('div');panel.style.cssText='width:80vw;max-width:560px;flex-shrink:0;text-align:left;box-sizing:border-box;';splashNode.appendChild(panel);
        splashStage=text(panel,'font-size:17px;font-weight:600;margin-bottom:10px;color:#eaf1f8');
        splashTrack=document.createElement('div');splashTrack.style.cssText='width:100%;height:14px;background:#344659;border-radius:5px;overflow:hidden;';splashTrack.setAttribute('role','progressbar');splashTrack.setAttribute('aria-valuemin','0');splashTrack.setAttribute('aria-valuemax','100');splashFill=document.createElement('div');splashFill.style.cssText='height:100%;width:0%;background:#f18a43;transition:width .25s ease';splashTrack.appendChild(splashFill);panel.appendChild(splashTrack);
        splashMeta=text(panel,'font-size:12px;color:#b9ccdc;margin:8px 0 14px;');
        ['Earth world','Destination / vehicle lock','Terrain streaming','Nearby collision','Stable spawn'].forEach(function(label){var row=document.createElement('div');row.style.cssText='display:flex;justify-content:space-between;align-items:baseline;gap:16px;padding:7px 0;border-bottom:1px solid #263746;font-size:14px;';var name=text(row,'color:#d4e1ed');name.textContent=label;var value=text(row,'text-align:right;color:#aab8c5');panel.appendChild(row);splashRows.push(value);});
        var cancel=document.createElement('button');cancel.textContent='Cancel game';cancel.style.cssText='margin-top:12px;padding:9px 16px;color:white;background:#344659;border:1px solid #52677d;border-radius:4px;cursor:pointer;flex-shrink:0';cancel.addEventListener('click',function(e){e.stopPropagation();scope.cancel();});splashNode.appendChild(cancel);
        splashBegin=document.createElement('button');splashBegin.textContent='Begin round';splashBegin.style.cssText='padding:12px 28px;color:#101923;background:#f18a43;border:0;border-radius:5px;font-weight:bold;cursor:pointer;display:none';splashBegin.addEventListener('click',function(e){e.stopPropagation();scope.confirmRound();});splashNode.appendChild(splashBegin);
        document.body.appendChild(splashNode);
      }
      splashRound.textContent='Round '+(s.round||1)+' / '+(s.rounds||scope.cfg.rounds)+(s.awaitingBegin?'  |  Ready to begin':'  |  Loading mystery location')+' · '+scope.roundInfo(s.config||scope.cfg);
      var c=s.loadChecks||{}, stage=c.stage||'Preparing world', world=s.ready===true, dest=world&&c.destinationReady===true&&s.vehicleLocked===true;
      var terrain=dest&&c.streaming===true&&c.terrainReady===true;
      var fallback=dest&&c.streaming===false&&c.groundAvailable===true&&c.ground===true;
      var collision=dest&&c.groundAvailable===true&&c.ground===true;
      var collisionFallback=dest&&c.groundAvailable===false&&terrain;
      var required=Math.max(1,Number(s.settleRequired)||3), stable=(stage==='Confirming stable spawn'||c.warmupRemaining!=null||s.awaitingBegin)?Math.min(required,Math.max(0,Number(s.settling)||0)):0;
      var completed=Number(world)+Number(dest)+Number(terrain||fallback)+Number(collision||collisionFallback);
      var progress=Math.round((completed+stable/required)*20);
      // Milestones, not a byte/download estimate. A check can become pending again.
      splashFill.style.width=progress+'%';splashTrack.setAttribute('aria-valuenow',String(progress));
      splashStage.textContent=s.awaitingBegin?'Scenery ready. Press Begin round when ready.':(c.warmupRemaining!=null?'Physics resumed — starting in '+Math.ceil(c.warmupRemaining)+'s':stage+'…');splashBegin.style.display=s.awaitingBegin?'block':'none';splashBegin.disabled=!s.awaitingBegin;
      var seconds=Math.max(0,Math.floor(Number(s.loading)||0));
      splashMeta.textContent=progress+'% of readiness checks  |  '+Math.floor(seconds/60)+':'+('0'+seconds%60).slice(-2)+' loading elapsed · Round timer stopped (0 round time used)'+(s.replacements?'  |  Replacement '+s.replacements+' (no round used)':'')+(s.slowLoading?'  |  Slow load: Earth may need several minutes to recover. No round time used.':'');
      splashMeta.style.color=s.slowLoading?'#f2a566':'#b9ccdc';
      function status(i,value,kind){splashRows[i].textContent=value;splashRows[i].style.color=kind==='done'?'#83d2a7':kind==='active'?'#f2a566':'#aab8c5';}
      status(0,world?'Ready':'Waiting',world?'done':'active');
      status(1,dest?'Arrived / locked':world?'Waiting for arrival':'Pending',dest?'done':world?'active':'');
      var counts=[];if(typeof c.queued==='number')counts.push(c.queued+' queued');if(typeof c.groups==='number')counts.push(c.groups+' groups');if(typeof c.transitions==='number')counts.push(c.transitions+' transitions');
      var detail=counts.length?counts.join(' / '):'Checking tiles';
      if(!dest)status(2,'Pending','');else if(terrain)status(2,'Ready','done');else if(fallback)status(2,'Collision fallback','done');else if(c.streaming===false)status(2,'Metrics unavailable','active');else status(2,detail+(c.nearExact===false?' / local detail pending':''),'active');
      status(3,collision?'Ready':collisionFallback?'Not reported (terrain fallback)':dest?'Checking ground':'Pending',collision||collisionFallback?'done':dest?'active':'');
      status(4,stable?stable+' / '+required+' checks':stage==='Resuming physics for vehicle settling'?'Resuming physics':dest&&c.stopped===false?'Waiting for vehicle to stop':'Pending',stable===required?'done':dest?'active':'');
    }
    function syncSplash(s){syncLobbyCover(s);if(s.phase==='loading'&&s.config&&(s.config.splash!==false||s.awaitingBegin||s.startupGate||s.config.confirmStart&&s.loadChecks&&s.loadChecks.warmupRemaining!=null))showSplash(s);else hideSplash();}
    scope.confirmRound=function(){if(scope.s.phase==='loading'&&scope.s.awaitingBegin&&typeof scope.s.attempt==='number')call('confirmRound('+scope.s.attempt+')');};
    scope.gameLength=function(){return scope.cfg.seconds ? (scope.cfg.seconds*scope.cfg.rounds/60)+' min' : 'Unlimited';};
    function setPin(g){if(scope.s.phase!=='driving'||typeof scope.s.attempt!=='number')return;scope.pin=g;call('setPin('+g.lat.toFixed(8)+','+g.lon.toFixed(8)+','+scope.s.attempt+')');draw();}
    scope.mapOpen=false; scope.hudCollapsed=false; scope.pin=null; scope.selectedResult=1; scope.selectedPoint="actual"; scope.resultMessage="";
    scope.toggleHud=function(){hideTooltip();scope.hudCollapsed=!scope.hudCollapsed;};
    function call(expr){ bngApi.engineLua('extensions.beamGuessr.'+expr); }
    function init(){ bngApi.engineLua('extensions.load("beamGuessr"); extensions.beamGuessr.state()'); }
    function isResult(){return scope.s.phase==='result'||scope.s.phase==='finished';}
    function merc(lat){var r=Math.max(-85.05112878,Math.min(85.05112878,lat))*Math.PI/180;return Math.log(Math.tan(Math.PI/4+r/2))*180/Math.PI;}
    function invMerc(y){return (2*Math.atan(Math.exp(y*Math.PI/180))-Math.PI/2)*180/Math.PI;}
    function fit(){return Math.min(canvas.clientWidth,canvas.clientHeight)/360*scale;}
    function xy(lon,lat){var f=fit();return [canvas.clientWidth/2+(lon-center[0])*f,canvas.clientHeight/2-(merc(lat)-center[1])*f];}
    function geo(x,y){var f=fit();return {lon:center[0]+(x-canvas.clientWidth/2)/f,lat:invMerc(center[1]-(y-canvas.clientHeight/2)/f)};}
    function clamp(){center[0]=Math.max(-180,Math.min(180,center[0]));center[1]=Math.max(-180,Math.min(180,center[1]));}
    function mark(lon,lat,color){var a=xy(lon,lat);ctx.beginPath();ctx.arc(a[0],a[1],5,0,Math.PI*2);ctx.fillStyle=color;ctx.fill();ctx.strokeStyle='#fff';ctx.lineWidth=1.5;ctx.stroke();}
    function draw(){
      if(disposed||scope.hudCollapsed||!canvas.clientWidth||!canvas.clientHeight||!(scope.mapOpen||isResult()))return;
      var w=canvas.clientWidth,h=canvas.clientHeight,dpr=window.devicePixelRatio||1;
      if(canvas.width!==Math.round(w*dpr)||canvas.height!==Math.round(h*dpr)){canvas.width=Math.round(w*dpr);canvas.height=Math.round(h*dpr);}
      ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,w,h);{ctx.fillStyle=scope.mapLayer==='sat'||scope.mapLayer==='offline'?'#254d6b':'#ffffff';ctx.fillRect(0,0,w,h);
      ctx.strokeStyle=scope.mapLayer==='sat'?'rgba(180,205,222,.18)':'#e4e8eb';ctx.lineWidth=.5;var step=scale>8?5:scale>3?10:30;
      for(var l=-180;l<=180;l+=step){var a=xy(l,-90),b=xy(l,90);ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();}
      for(var p=-90;p<=90;p+=step){var a=xy(-180,p),b=xy(180,p);ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();}
      world.forEach(function(f){ctx.beginPath();f[4].forEach(function(r){r.forEach(function(pt,i){var a=xy(pt[0],pt[1]);if(i===0)ctx.moveTo(a[0],a[1]);else ctx.lineTo(a[0],a[1]);});ctx.closePath();});ctx.fillStyle='#e1e8dd';ctx.fill();ctx.strokeStyle='#b3beb4';ctx.lineWidth=.6;ctx.stroke();});
      }
      paintRoad();
      if(scope.mapLayer==='offline'||scope.borderOverlay){
        var sat=scope.mapLayer==='sat', edge=sat?'#f4e7b8':'#3d535d', sub=sat?'rgba(255,255,255,.75)':'#819099';
        function line(points,closed){ctx.beginPath();points.forEach(function(pt,i){var p=xy(pt[0],pt[1]);if(!i)ctx.moveTo(p[0],p[1]);else ctx.lineTo(p[0],p[1]);});if(closed)ctx.closePath();ctx.stroke();}
        if(scale>=2){ctx.strokeStyle=sub;ctx.lineWidth=1;var sw=geo(0,h),ne=geo(w,0);divisions.forEach(function(r){if(r[2]>=sw.lon&&r[0]<=ne.lon&&r[3]>=sw.lat&&r[1]<=ne.lat)line(r[4],false);});}
        ctx.strokeStyle=edge;ctx.lineWidth=1.4;world.forEach(function(f){f[4].forEach(function(r){line(r,true);});});
      }
      ctx.font='11px Arial';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillStyle='#263b35';
      if(!scope.s.config||scope.s.config.labels)world.forEach(function(f){if(f[3]*fit()*fit()<550||f[0]==='Antarctica')return;var a=xy(f[1],f[2]);if(a[0]>0&&a[0]<w&&a[1]>0&&a[1]<h){ctx.strokeStyle='rgba(255,255,255,.9)';ctx.lineWidth=3;ctx.strokeText(f[0],a[0],a[1]);ctx.fillText(f[0],a[0],a[1]);}});
      if(isResult()&&scope.last){var history=scope.s.phase==='finished'?(scope.s.results||[]):[scope.last];history.forEach(function(r){var b=xy(r.actualLon,r.actualLat),selected=scope.s.phase!=='finished'||r.round===scope.selectedResult;
        if(!r.noGuess&&typeof r.guessLon==='number'&&typeof r.guessLat==='number'){var a=xy(r.guessLon,r.guessLat);ctx.strokeStyle=selected?'#f28b39':'rgba(242,139,57,.72)';ctx.lineWidth=selected?2:1;ctx.setLineDash([5,5]);if(Math.abs(r.guessLon-r.actualLon)<=180){ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();}ctx.setLineDash([]);mark(r.guessLon,r.guessLat,'#f28b39');}
        mark(r.actualLon,r.actualLat,'#56d69a');if(scope.s.phase==='finished'){var label=String(r.round);ctx.font='bold 12px Arial';ctx.strokeStyle='#14212c';ctx.lineWidth=3;ctx.strokeText(label,b[0]+11,b[1]-9);ctx.fillStyle='#fff';ctx.fillText(label,b[0]+11,b[1]-9);if(selected){var q=scope.selectedPoint==='guess'&&!r.noGuess?xy(r.guessLon,r.guessLat):b;ctx.beginPath();ctx.arc(q[0],q[1],10,0,Math.PI*2);ctx.strokeStyle='#fff';ctx.lineWidth=2;ctx.stroke();}}
      });}
      else {if(scope.pin)mark(scope.pin.lon,scope.pin.lat,'#f28b39');scope.notePins.forEach(function(p){mark(p.lon,p.lat,'#4ec5ff');});}
      if(!world.length&&scope.mapLayer==='offline'){ctx.fillStyle='#344659';ctx.fillText('Loading map data...',w/2,h/2);}
    }
    function zoomAt(k,x,y){if(!canvas.clientWidth)return;var a=geo(x,y);scale=Math.max(1,Math.min(262144,scale*k));var b=geo(x,y);center[0]+=a.lon-b.lon;center[1]+=merc(a.lat)-merc(b.lat);clamp();draw();}
    function coords(e){var r=canvas.getBoundingClientRect();return [e.clientX-r.left,e.clientY-r.top];}
    function down(e){if(e.button!==0)return;var p=coords(e);drag={x:p[0],y:p[1],cx:center[0],cy:center[1],moved:false};if(canvas.setPointerCapture)canvas.setPointerCapture(e.pointerId);e.stopPropagation();}
    function move(e){if(!drag)return;var p=coords(e),dx=p[0]-drag.x,dy=p[1]-drag.y;if(Math.abs(dx)+Math.abs(dy)>5)drag.moved=true;if(drag.moved){center=[drag.cx-dx/fit(),drag.cy+dy/fit()];clamp();draw();}e.stopPropagation();}
    function up(e){if(!drag)return;var p=coords(e),moved=drag.moved;drag=null;if(!moved&&scope.s.phase==='driving'&&scope.mapOpen){var g=geo(p[0],p[1]);if(Math.abs(g.lat)<=90&&Math.abs(g.lon)<=180){var token=scope.s.attempt;scope.$evalAsync(function(){if(scope.s.attempt===token)choosePin(g,false);});}}else if(!moved&&scope.s.phase==='finished'){var nearest=null,best=20; (scope.s.results||[]).forEach(function(r){['actual','guess'].forEach(function(k){if(k==='guess'&&r.noGuess)return;var q=xy(r[k+'Lon'],r[k+'Lat']),d=Math.hypot(q[0]-p[0],q[1]-p[1]);if(d<best){best=d;nearest={r:r,k:k};}});});if(nearest)scope.$evalAsync(function(){scope.selectResult(nearest.r.round,nearest.k,false);});}e.stopPropagation();}
    function noteContext(e){e.preventDefault();e.stopPropagation();if(scope.s.phase!=='driving'||!scope.mapOpen||!scope.s.config.notes)return;var p=coords(e),g=geo(p[0],p[1]),token=scope.s.attempt;if(Math.abs(g.lat)<=90&&Math.abs(g.lon)<=180)scope.$evalAsync(function(){if(scope.s.attempt===token)choosePin(g,true);});}
    function cancelDrag(){drag=null;}
    function wheel(e){e.preventDefault();e.stopPropagation();var p=coords(e);zoomAt(e.deltaY<0?1.35:1/1.35,p[0],p[1]);}
    canvas.addEventListener('contextmenu',noteContext);canvas.addEventListener('pointerdown',down);canvas.addEventListener('pointermove',move);canvas.addEventListener('pointerup',up);canvas.addEventListener('pointercancel',cancelDrag);canvas.addEventListener('wheel',wheel,{passive:false});
    $http.get('/ui/modules/apps/BeamGuessr/map.json').then(function(r){world=r.data;draw();},function(){scope.mapError=true;});
    $http.get('/ui/modules/apps/BeamGuessr/borders.json').then(function(r){divisions=r.data;draw();},function(){scope.borderDataError=true;});
    scope.resetMap=function(){center=[0,0];scale=1;draw();};
    scope.zoom=function(k){zoomAt(k,canvas.clientWidth/2,canvas.clientHeight/2);};
    scope.toggleMap=function(){if(scope.s.phase!=='driving')return;scope.hudCollapsed=false;scope.mapOpen=!scope.mapOpen;};
    scope.$on('BeamGuessrToggleGuess',function(e,token){scope.$evalAsync(function(){if(scope.s.phase==='driving'&&scope.s.attempt===token){if(scope.hudCollapsed){scope.hudCollapsed=false;scope.mapOpen=true;}else scope.toggleMap();}});});
    var lastLobbyConfig='';
    function syncLobby(){if(seedAction)return;if(typeof loadedSignature!=='undefined'&&loadedSignature&&scope.s.phase==='idle')checkSeed();if(!scope.s.lobby||scope.s.phase!=='idle'){lastLobbyConfig='';return;}var c=scope.cfg;var args=[JSON.stringify(c.roadOnly?c.region:'world'),c.roadOnly?'true':'false',JSON.stringify(c.cacheMode||'off'),Number(c.cacheRadius),Number(c.cacheDelay)].join(',');if(args!==lastLobbyConfig){lastLobbyConfig=args;call('configureLobby('+args+')');}}
    scope.$watch(function(){var c=scope.cfg;return [c.region,c.roadOnly,c.cacheMode,c.cacheRadius,c.cacheDelay,scope.s.lobby,scope.s.phase,JSON.stringify(c)].join('|');},syncLobby);
    scope.seed={dialog:'',code:'',message:'',active:false,busy:false};
    function seedCfg(){var c=Object.assign({},scope.cfg);if(!c.roadOnly)c.region='world';if(c.firstPerson)c.freecam=false;return c;}
    function seedSignature(){var c=seedCfg();return JSON.stringify(Object.keys(c).sort().map(function(k){return [k,c[k]];}));}
    var loadedSignature=null,seedAction=null;
    function luaJSON(v){return "jsonDecode('"+JSON.stringify(v).replace(/\\/g,'\\\\').replace(/'/g,"\\'")+"')";}
    // BG3 packs stable configuration enums and coordinates directly into URL-safe six-bit digits.
    // Do not reorder or change these codebooks; append new options in a future schema.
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
    function encodeSeed(v){
      var c=v.config,w=seedWriter(),flags=0,region=seedRegions.indexOf(c.region),raw=!c.roadOnly;
      seedFlags.forEach(function(k,i){if(c[k])flags|=1<<i;});
      if(v.locations.length!==c.rounds||!v.locations.every(seedCoordValid))throw Error('Invalid seed locations');
      w.put(seedEnum(seedTimes,c.seconds),3);w.put(seedEnum(seedCounts,c.rounds),2);w.put(seedEnum(seedRanges,c.rangeKm),5);w.put(flags,11);w.put(c.guessTarget==='current'?1:0,1);w.put(seedEnum(seedModes,c.cacheMode),2);w.put(seedEnum(seedRadii,c.cacheRadius),2);w.put(seedEnum(seedDelays,c.cacheDelay),2);w.put(raw?1:0,1);
      w.put(region<0?15:region,4);if(region<0){if(typeof c.region!=='string'||!c.region.length||c.region.length>127||!/^[a-z0-9:-]+$/.test(c.region))throw Error('Invalid region');w.put(c.region.length,7);for(var i=0;i<c.region.length;i++)w.put(c.region.charCodeAt(i),7);}
      var view=new DataView(new ArrayBuffer(8));
      v.locations.forEach(function(p){if(raw){[p.lat,p.lon].forEach(function(x){view.setFloat64(0,x);w.put(view.getUint32(0),32);w.put(view.getUint32(4),32);});}else{w.put(Math.round(p.lat*1e9)+90000000000,38);w.put(Math.round(p.lon*1e9)+180000000000,39);}});
      var b=w.finish();return 'BG3:'+b+seedCheck(b);
    }
    function decodeSeed3(code){var b=code.slice(4,-3);if(!b||!/^[A-Za-z0-9_-]+$/.test(b)||seedCheck(b)!==code.slice(-3))throw Error('Invalid seed checksum');var r=seedReader(b);
      var c={seconds:seedGetEnum(r,seedTimes,3),rounds:seedGetEnum(r,seedCounts,2),rangeKm:seedGetEnum(r,seedRanges,5)},flags=r.get(11);
      seedFlags.forEach(function(k,i){c[k]=!!(flags&(1<<i));});c.guessTarget=r.get(1)?'current':'start';c.cacheMode=seedGetEnum(r,seedModes,2);c.cacheRadius=seedGetEnum(r,seedRadii,2);c.cacheDelay=seedGetEnum(r,seedDelays,2);var raw=!!r.get(1),region=r.get(4);if(raw===c.roadOnly)throw Error('Invalid coordinate format');
      if(region===15){var n=r.get(7);c.region='';while(n--)c.region+=String.fromCharCode(r.get(7));if(!/^[a-z0-9:-]+$/.test(c.region))throw Error('Invalid region');}else{if(region>=seedRegions.length)throw Error('Invalid region');c.region=seedRegions[region];}
      var view=new DataView(new ArrayBuffer(8)),locations=[];function float(){view.setUint32(0,r.get(32));view.setUint32(4,r.get(32));return view.getFloat64(0);}
      for(var i=0;i<c.rounds;i++){var p=raw?{lat:float(),lon:float()}:{lat:(r.get(38)-90000000000)/1e9,lon:(r.get(39)-180000000000)/1e9};if(!seedCoordValid(p))throw Error('Invalid coordinate');locations.push(p);}
      if(!r.done())throw Error('Trailing seed data');return {schema:1,config:c,locations:locations};
    }
    function decodeSeed(code){if(code.indexOf('BG3:')===0)return decodeSeed3(code);if(code.indexOf('BG1:')===0)return JSON.parse(atob(code.slice(4)));if(code.indexOf('BG2:')!==0)throw Error();var b=code.slice(4);if(!/^[A-Za-z0-9_-]+$/.test(b))throw Error();b=b.replace(/-/g,'+').replace(/_/g,'/');while(b.length%4)b+='=';var a=JSON.parse(atob(b));if(!Array.isArray(a)||[1,3,5,10].indexOf(a[1])<0||a.length!==9+2*a[1]||!Number.isInteger(a[4])||a[4]<0||a[4]>=1<<seedFlags.length||[0,1].indexOf(a[5])<0||[0,1,2].indexOf(a[6])<0)throw Error();var c={seconds:a[0],rounds:a[1],region:a[2],rangeKm:a[3],guessTarget:a[5]?'current':'start',cacheMode:['off','data','world'][a[6]],cacheRadius:a[7],cacheDelay:a[8]};seedFlags.forEach(function(k,i){c[k]=!!(a[4]&(1<<i));});var p=[];for(var i=9;i<a.length;i+=2){if(typeof a[i]!=='number'||!Number.isFinite(a[i])||Math.abs(a[i])>90||typeof a[i+1]!=='number'||!Number.isFinite(a[i+1])||Math.abs(a[i+1])>180)throw Error();p.push({lat:a[i],lon:a[i+1]});}return {schema:1,config:c,locations:p};}
    scope.saveSeed=function(){if(scope.seed.busy)return;scope.seed.dialog='save';scope.seed.code='';scope.seed.message='Generating seed...';scope.seed.busy=true;seedAction='save';call('saveSeed('+luaJSON(seedCfg())+')');};
    scope.openLoadSeed=function(){if(scope.seed.busy)return;scope.seed.dialog='load';scope.seed.code='';scope.seed.message='';try{scope.seed.code=window.localStorage.getItem('beamguessr.seed.v1')||'';}catch(e){}};
    scope.closeSeed=function(){if(!scope.seed.busy)scope.seed.dialog='';};
    scope.loadSeed=function(){if(scope.seed.busy)return;try{var code=scope.seed.code.trim();if(code.length>24000)throw Error();var v=decodeSeed(code);scope.seed.busy=true;seedAction='load';call('loadSeed('+luaJSON(v)+')');}catch(e){scope.seed.message='Invalid seed code.';}};
    scope.clearSeed=function(){loadedSignature=null;scope.seed.active=false;scope.seed.message='Random locations enabled.';call('clearSeed()');};
    function checkSeed(){if(loadedSignature&&loadedSignature!==seedSignature())scope.clearSeed();}
    scope.$on('BeamGuessrSeed',function(e,r){scope.$evalAsync(function(){scope.seed.busy=false;if(!r||r.error||!r.seed){seedAction=null;scope.seed.message=r&&r.error||'Seed request failed.';return;}try{scope.seed.code=encodeSeed(r.seed);}catch(err){seedAction=null;scope.seed.message='Unable to encode this seed configuration.';return;}if(seedAction==='load'){scope.cfg=Object.assign({},r.seed.config);scope.selectedMode='Custom';loadedSignature=seedSignature();scope.seed.active=true;scope.seed.dialog='';scope.seed.message='Seed loaded.';}else if(seedAction==='save'){try{window.localStorage.setItem('beamguessr.seed.v1',scope.seed.code);scope.seed.message='Saved locally. Copy to share; load to play this seed.';}catch(e){scope.seed.message='Copy to share; local storage unavailable.';}}seedAction=null;});});
    scope.start=function(){if(scope.seed.busy||scope.seed.dialog||!scope.canStart())return;checkSeed();syncLobby();var c=scope.cfg;if(c.splash&&scope.s.ready&&(!c.roadOnly||scope.regionCount()))showSplash({round:1,rounds:c.rounds});call('start('+['false',Number(c.seconds),Number(c.rounds),JSON.stringify(c.roadOnly?c.region:"world"),Number(c.rangeKm),c.labels?'true':'false',c.skip?'true':'false',c.freecam&&!c.firstPerson?'true':'false',c.notes?'true':'false',c.roads?'true':'false',c.roadOnly?'true':'false',JSON.stringify(c.guessTarget==='current'?'current':'start'),c.splash?'true':'false',c.resets?'true':'false',JSON.stringify(c.cacheMode||'off'),Number(c.cacheRadius),Number(c.cacheDelay),c.lightMap?'true':'false',c.confirmStart?'true':'false',c.firstPerson?'true':'false'].join(',')+')');};
    function coverNext(n){if(scope.s.config&&scope.s.config.splash!==false)showSplash({round:n,rounds:scope.s.rounds});}scope.next=function(){coverNext((scope.s.round||0)+1);call('nextRound()');};scope.retry=function(){coverNext(scope.s.round||1);call('retry(false)');};scope.skip=function(){if(scope.s.phase==='driving'&&scope.s.config&&scope.s.config.skip)call('skip('+scope.s.attempt+')');};scope.endResults=function(){if(scope.s.phase==='result')call('endResults()');};scope.cancel=function(){loadedSignature=null;scope.seed.active=false;call('cancel()');};
    scope.submit=function(){if(scope.pin&&scope.s.phase==='driving'){call('guess('+scope.pin.lat.toFixed(8)+','+scope.pin.lon.toFixed(8)+','+scope.s.attempt+')');}};
    scope.time=function(s){s=Math.max(0,Math.floor(s||0));return Math.floor(s/60)+':'+('0'+s%60).slice(-2);};
    scope.countdown=function(s){return scope.time(Math.ceil(s||0));};
    scope.resultTime=function(s){if(s===undefined||s===null||!Number.isFinite(s))return '—';s=Math.max(0,Math.floor(s));var h=Math.floor(s/3600),m=Math.floor(s/60)%60;return h?h+'h '+('0'+m).slice(-2)+'m '+('0'+s%60).slice(-2)+'s':m+'m '+('0'+s%60).slice(-2)+'s';};
    scope.selectResult=function(n,kind,focus){var r=(scope.s.results||[]).find(function(x){return x.round===n;});if(!r)return;scope.selectedResult=n;scope.selectedPoint=kind==='guess'&&!r.noGuess?'guess':'actual';if(focus){center=[r[scope.selectedPoint+'Lon'],merc(r[scope.selectedPoint+'Lat'])];scale=Math.max(scale,8);clamp();}draw();};
    scope.allResults=function(){scope.resetMap();};
    scope.selectedHistory=function(){return (scope.s.results||[]).find(function(r){return r.round===scope.selectedResult;});};
    scope.teleportResult=function(){if(scope.s.phase==='finished'&&scope.s.ready){scope.resultMessage='Requesting teleport...';call('teleportResult('+Number(scope.selectedResult)+','+JSON.stringify(scope.selectedPoint)+')');}};
    scope.projectUrl='https://github.com/MeatMystery/BeamGuessr';
    scope.copyProjectLink=function(){scope.projectMessage='';call('copyProjectLink()');};
    scope.$on('BeamGuessrProjectAction',function(e,r){scope.$evalAsync(function(){scope.projectMessage=r&&r.message||'';});});
    scope.lobbyWaiting=function(){return !scope.s.phase;};
    scope.canStart=function(){return scope.s.ready && (!scope.s.lobby || scope.s.lobbyReady===true) && (!scope.cfg.roadOnly || scope.regionCount());};
    scope.startStatus=function(){var s=scope.s,l=s.lobbyStatus||{};if(scope.seed.busy||scope.seed.dialog)return 'Finish seed configuration';if(s.catalogReady===false)return 'Road catalog missing';if(!s.ready||s.lobby&&!l.earth)return 'Initializing world...';if(s.lobby&&!s.lobbyReady){if(!l.vehicle)return 'Waiting for vehicle...';return 'Loading assets...'+(l.streaming?' '+(l.queued||0)+' queued requests':'');}if(scope.cfg.roadOnly&&!scope.regionCount())return 'Select a region with available locations';return 'Ready to play';};
    scope.startLoading=function(){return /^(Initializing|Waiting|Loading)/.test(scope.startStatus());};
    scope.copyGameSeed=function(){if(scope.s.phase==='finished'){scope.resultMessage='Preparing game seed...';call('requestCompletedSeed()');}};
    scope.$on('BeamGuessrCompletedSeed',function(e,r){scope.$evalAsync(function(){
      if(scope.s.phase!=='finished'||!r||r.attempt!==scope.s.attempt)return;
      if(!r.seed){scope.resultMessage=r.error||'Completed game seed unavailable.';return;}
      try{scope.resultSeedCode=encodeSeed(r.seed);}catch(err){scope.resultMessage='Unable to encode completed game seed.';return;}
      try{window.localStorage.setItem('beamguessr.seed.v1',scope.resultSeedCode);}catch(err){}
      call('copyCompletedSeed('+JSON.stringify(scope.resultSeedCode)+','+Number(r.attempt)+')');
    });});
    scope.copyPosition=function(){if(scope.s.phase==='finished')call('copyResultPosition()');};
    scope.playAgain=function(){if(scope.s.phase!=='finished'||!scope.s.ready)return;scope.cfg=Object.assign({},scope.s.config);scope.seed.active=false;loadedSignature=null;coverNext(1);call('playAgain()');};
    scope.$on('BeamGuessrResultAction',function(e,r){scope.$evalAsync(function(){scope.resultMessage=r&&r.message||'';});});
    scope.summary=function(){return (scope.s.results||[]).map(function(r){return 'R'+r.round+': '+r.score;}).join(' · ');};
    scope.$on('BeamGuessrState',function(e,s){scope.$evalAsync(function(){var old=scope.s.phase,oldRound=scope.s.round,oldAttempt=scope.s.attempt;scope.s=s||{};if(old!==scope.s.phase)hideTooltip();syncSplash(scope.s);if(scope.s.startupGate&&scope.s.phase==='loading'&&typeof scope.s.attempt==='number'){bngApi.engineLua('if extensions.beamGuessrLauncher then extensions.beamGuessrLauncher.hudReady('+scope.s.attempt+') end');}var rs=scope.s.results||[];scope.last=rs.length?rs[rs.length-1]:null;if(old!==scope.s.phase||oldRound!==scope.s.round||oldAttempt!==scope.s.attempt){scope.hudCollapsed=false;scope.mapOpen=false;scope.resultMessage="";scope.resultSeedCode="";if(scope.s.phase==='finished'){scope.selectedResult=scope.s.round;scope.selectedPoint="actual";}scope.pin=scope.s.pin||null;scope.notePins=[];if(oldAttempt!==scope.s.attempt||scope.s.phase==='idle'){if(!old||old==='idle'||scope.s.phase==='idle'||(old==='finished'&&scope.s.phase==='loading'&&scope.s.round===1)){scope.borderOverlay=true;scope.roadsOverlay=true;scope.setMapLayer(scope.s.config&&scope.s.config.roads===false?'map':'sat');}scope.resetMap();}else if(isResult()){scope.resetMap();}}});});
    // Native Earth raster tile files, not external requests, WebGL or iframes.
    var tileImages=Object.create(null),tileFailures=Object.create(null),pending=false,epoch=0,lastStatus='',tilePoll=0,requestAt=0,requestId=0,unavailableUntil=0;
    scope.mapLayer='sat';scope.roadStatus='Satellite map';scope.mapLayers=[{id:'sat',name:'Satellite'},{id:'map',name:'Roads'},{id:'offline',name:'Borders'}];scope.borderOverlay=true;scope.roadsOverlay=true;scope.toggleBorders=function(){if(scope.mapLayer==='offline')return;scope.borderOverlay=!scope.borderOverlay;draw();};scope.toggleRoads=function(){scope.roadsOverlay=!scope.roadsOverlay;refreshMapLayers();};
    function roadStatus(t){if(t!==lastStatus){lastStatus=t;scope.$evalAsync(function(){scope.roadStatus=t;});}}
    function visibleRoad(){
      var f=fit(),w=canvas.clientWidth,h=canvas.clientHeight;
      if(!w||!h||!f)return [];
      var z=Math.max(0,Math.min(18,Math.round(Math.log(f*360/256)/Math.LN2))),n=Math.pow(2,z),size=f*360/n;
      var left=w/2+(-180-center[0])*f,top=h/2-(180-center[1])*f;
      var x0=Math.max(0,Math.floor(-left/size)),x1=Math.min(n-1,Math.floor((w-left)/size));
      var y0=Math.max(0,Math.floor(-top/size)),y1=Math.min(n-1,Math.floor((h-top)/size));
      var out=[];for(var y=y0;y<=y1;y++)for(var x=x0;x<=x1;x++)out.push({z:z,x:x,y:y,left:left+x*size,top:top+y*size,size:size});
      out.sort(function(a,b){function d(t){return Math.pow(t.left+size/2-w/2,2)+Math.pow(t.top+size/2-h/2,2);}return d(a)-d(b);});return out.slice(0,64);
    }
    function tileKey(t,L){return L+'/'+t.z+'/'+t.x+'/'+t.y;}
    function tilePath(k){var parts=k.split('/'),L=parts.shift();return '/temp/beamngEarth/maptiles/'+(L==='sat'?'':L==='satp'?'prov/':L+'/')+parts.join('/')+(L==='labels'?'.png':'.jpg');}
    function layers(){var ls=scope.mapLayer==='offline'?[]:[scope.mapLayer];if(scope.roadsOverlay)ls.push('labels');return ls;}
    // Draw a cached ancestor cropped to this tile until the sharper image arrives.
    function paintRoad(){
      var ts=visibleRoad();
      if(scope.mapLayer!=='offline')ts.forEach(function(t){
        for(var z=t.z;z>=0;z--){var d=Math.pow(2,t.z-z),x=Math.floor(t.x/d),y=Math.floor(t.y/d),suffix=z+'/'+x+'/'+y;
          var it=tileImages[scope.mapLayer+'/'+suffix];if(scope.mapLayer==='sat'&&(!it||!it.loaded))it=tileImages['satp/'+suffix];
          if(!it||!it.loaded)continue;it.used=tilePoll;
          var iw=it.img.naturalWidth||256,ih=it.img.naturalHeight||256;
          try{if(d===1)ctx.drawImage(it.img,t.left,t.top,t.size+1,t.size+1);else ctx.drawImage(it.img,(t.x%d)*iw/d,(t.y%d)*ih/d,iw/d,ih/d,t.left,t.top,t.size+1,t.size+1);}catch(e){}break;
        }
      });
      if(scope.roadsOverlay)ts.forEach(function(t){var it=tileImages[tileKey(t,'labels')];if(it&&it.loaded){it.used=tilePoll;try{ctx.drawImage(it.img,t.left,t.top,t.size,t.size);}catch(e){}}});
    }
    // Keep the v0.1.x Earth paths; retry failed or hung image loads with a fresh URL.
    function failedTile(k,it){if(tileImages[k]!==it)return;delete tileImages[k];var old=tileFailures[k];var count=(old?old.count:0)+1;tileFailures[k]={count:count,retry:Date.now()+Math.min(4000,250*Math.pow(2,Math.min(count,4)))};}
    function loadTile(k,path){if(tileImages[k])return;var failure=tileFailures[k];if(failure&&Date.now()<failure.retry)return;
      var img=new Image(),it={img:img,loaded:false,used:tilePoll,started:Date.now()};tileImages[k]=it;
      img.onload=function(){if(disposed||tileImages[k]!==it)return;it.loaded=true;delete tileFailures[k];draw();};
      img.onerror=function(){if(!disposed)failedTile(k,it);};
      img.src=(typeof path==='string'&&/^\/temp\/beamngEarth\//.test(path)?path:tilePath(k))+(failure?'?bgRetry='+Date.now():'');
    }
    function syncRoad(){
      if(disposed||scope.hudCollapsed||!(scope.mapOpen||isResult()))return;
      if(scope.mapLayer==='offline'&&!scope.roadsOverlay){roadStatus('Borders · offline');return;}
      tilePoll++;var now=Date.now(),ts=visibleRoad(),ls=layers(),want=[],needed=Object.create(null),loaded=0,provisional=0,waiting=0,failed=0;
      ts.forEach(function(t){ls.forEach(function(L){var k=tileKey(t,L),it=tileImages[k];needed[k]=true;
        if(L==='sat'){var pk=tileKey(t,'satp'),pi=tileImages[pk];needed[pk]=true;if(pi&&pi.loaded){pi.used=tilePoll;if(!it||!it.loaded)provisional++;}}
        if(it&&!it.loaded&&now-it.started>=8000){failedTile(k,it);it=null;}
        if(it&&it.loaded){it.used=tilePoll;loaded++;}else if(it){waiting++;}else {if(tileFailures[k])failed++;want.push([t.z,t.x,t.y,L]);}
      });});
      Object.keys(tileImages).forEach(function(k){var it=tileImages[k];if(!it.loaded&&now-it.started>=8000)failedTile(k,it);else if(!needed[k]&&tilePoll-it.used>480)delete tileImages[k];});
      Object.keys(tileFailures).forEach(function(k){if(!needed[k]&&now>tileFailures[k].retry+120000)delete tileFailures[k];});
      if(!ts.length)return;
      var label=scope.mapLayer==='sat'?'satellite':scope.mapLayer==='map'?'road':'Borders + roads overlay',detail='Earth '+label+' tiles: '+loaded+'/'+(ts.length*ls.length)+' loaded'+(provisional?' / '+provisional+' preview':'')+(waiting?' / '+waiting+' decoding':'')+(failed?' / '+failed+' image retries':'');
      if(!want.length){roadStatus(waiting?detail:'Earth '+label+' map ready ('+loaded+' tiles)');return;}
      if(now<unavailableUntil)return;
      if(pending&&now-requestAt<5000)return;
      pending=true;requestAt=now;var requestEpoch=epoch,id=++requestId;
      roadStatus(detail);
      var key=JSON.stringify(want);
      try{bngApi.engineLua('extensions.beamGuessr.mapTiles(jsonDecode(\''+key+'\'))',function(r){
        if(id!==requestId)return;pending=false;if(disposed||requestEpoch!==epoch)return;
        if(typeof r==='string'){try{r=JSON.parse(r);}catch(e){r=null;}}
        if(!r||!r.available){unavailableUntil=Date.now()+4000;roadStatus('Earth tile API unavailable; retrying / offline outlines');return;}
        var arr=r.ready||[],count=0;Object.keys(arr).forEach(function(i){var k=arr[i];if(typeof k==='string'&&needed[k]&&/^(sat|satp|map|labels)\/\d+\/\d+\/\d+$/.test(k)){count++;loadTile(k,r.paths&&r.paths[k]);}});
        if(!count)roadStatus(detail+' / Earth preparing tiles');
      });}catch(e){pending=false;unavailableUntil=Date.now()+1000;roadStatus('Earth tile bridge failed; retrying');}
    }
    function refreshMapLayers(){epoch++;pending=false;requestId++;unavailableUntil=0;roadStatus(scope.mapLayer==='offline'?(scope.roadsOverlay?'Borders + roads overlay':'Borders · offline'):scope.mapLayer==='sat'?'Satellite map':'Road map');syncRoad();draw();}
    scope.setMapLayer=function(layer){if(['sat','map','offline'].indexOf(layer)<0)return;scope.mapLayer=layer;refreshMapLayers();};
    var refresh=$interval(function(){if(tipAnchor&&(!tipAnchor.isConnected||!tipAnchor.getClientRects().length))hideTooltip();syncRoad();draw();},250,0,false);init();
    scope.$on('$destroy',function(){removeTooltips();hideSplash();hideLobbyCover();disposed=true;epoch++;tileImages=Object.create(null);tileFailures=Object.create(null);$interval.cancel(refresh);canvas.removeEventListener('contextmenu',noteContext);canvas.removeEventListener('pointerdown',down);canvas.removeEventListener('pointermove',move);canvas.removeEventListener('pointerup',up);canvas.removeEventListener('pointercancel',cancelDrag);canvas.removeEventListener('wheel',wheel);/* HUD remounts do not cancel the game. Mission end and explicit Cancel own cleanup. */});
  }};
}]);
