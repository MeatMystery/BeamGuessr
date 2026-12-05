angular.module('beamng.apps').directive('beamGuessr', ['$http', '$interval', function($http, $interval) {
  return {restrict:'EA', replace:true, templateUrl:'/ui/modules/apps/BeamGuessr/app.html', link:function(scope, element) {
    var canvas=element[0].querySelector('canvas'), ctx=canvas.getContext('2d'), world=[], center=[0,0], scale=1, drag=null, disposed=false;
    scope.s={};
    scope.cfg={seconds:300,rounds:5,region:'world',rangeKm:8,freecam:false,labels:true,skip:true,notes:true,roads:true,roadOnly:true,guessTarget:'start',splash:true};
    scope.modes=[{seconds:0,rangeKm:0,freecam:true,name:'Beginner'},{seconds:600,rangeKm:17,freecam:false,name:'Easy'},{seconds:300,rangeKm:8,freecam:false,name:'Normal'},{seconds:120,rangeKm:3,freecam:false,name:'Hard'},{name:'Custom',custom:true}];
    scope.selectedMode='Normal';
    scope.preset=function(m){scope.selectedMode=m.name;if(m.custom)return;scope.cfg={seconds:m.seconds,rounds:5,region:scope.cfg.region,rangeKm:m.rangeKm,freecam:m.freecam,labels:true,skip:true,notes:true,roads:true,roadOnly:true,guessTarget:'start',splash:true};};
    scope.isPreset=function(m){return scope.selectedMode===m.name;};
    scope.resetCfg=function(){scope.cfg.region='world';scope.preset(scope.modes[2]);};
    scope.notePins=[];
    scope.clearNotes=function(){scope.notePins=[];draw();};
    scope.clearGuess=function(){scope.pin=null;call('clearPin('+scope.s.attempt+')');draw();};
    function choosePin(g,asNote){if(scope.s.phase!=='driving')return;if(asNote&&scope.s.config.notes){if(scope.notePins.length<30)scope.notePins.push(g);draw();}else if(!asNote)setPin(g);}
    scope.undoNote=function(){scope.notePins.pop();draw();};
    scope.primaryRegions=[{id:'world',name:'Worldwide'},{id:'country:united-states-of-america',name:'United States'},{id:'na',name:'North America'},{id:'eu',name:'Europe'},{id:'country:united-kingdom',name:'United Kingdom'}];
    scope.continents=[{id:'sa',name:'South America'},{id:'af',name:'Africa'},{id:'as',name:'Asia'},{id:'oc',name:'Oceania'}];
    scope.moreRegions=false;
    scope.toggleRegions=function(){scope.moreRegions=!scope.moreRegions;};
    scope.countFor=function(id){return Number(scope.s.regionCounts&&scope.s.regionCounts[id])||0;};
    scope.regionCount=function(){return scope.countFor(scope.cfg.region);};
    scope.selectRegion=function(id){if(scope.cfg.roadOnly&&(id==='world'||scope.countFor(id)))scope.cfg.region=id;};
    scope.regionName=function(){if(!scope.cfg.roadOnly)return 'Worldwide';var list=scope.primaryRegions.concat(scope.continents,scope.s.countries||[]);for(var i=0;i<list.length;i++)if(list[i].id===scope.cfg.region)return list[i].name;return scope.cfg.region;};
    // Append to the UI document, outside the resizable app and its clipping area.
    var splashNode=null,splashStage=null,splashRound=null,splashFill=null,splashTrack=null,splashMeta=null,splashRows=[];
    function hideSplash(){if(splashNode&&splashNode.parentNode)splashNode.parentNode.removeChild(splashNode);splashNode=splashStage=splashRound=splashFill=splashTrack=splashMeta=null;splashRows=[];}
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
        document.body.appendChild(splashNode);
      }
      splashRound.textContent='Round '+(s.round||1)+' / '+(s.rounds||scope.cfg.rounds)+'  |  Loading mystery location';
      var c=s.loadChecks||{}, stage=c.stage||'Preparing world', world=s.ready===true, dest=world&&c.destinationReady===true&&s.vehicleLocked===true;
      var terrain=dest&&c.streaming===true&&c.terrainReady===true;
      var fallback=dest&&c.streaming===false&&c.groundAvailable===true&&c.ground===true;
      var collision=dest&&c.groundAvailable===true&&c.ground===true;
      var collisionFallback=dest&&c.groundAvailable===false&&terrain;
      var required=Math.max(1,Number(s.settleRequired)||3), stable=stage==='Confirming stable spawn'?Math.min(required,Math.max(0,Number(s.settling)||0)):0;
      var completed=Number(world)+Number(dest)+Number(terrain||fallback)+Number(collision||collisionFallback);
      var progress=Math.round((completed+stable/required)*20);
      // Milestones, not a byte/download estimate. A check can become pending again.
      splashFill.style.width=progress+'%';splashTrack.setAttribute('aria-valuenow',String(progress));
      splashStage.textContent=stage+'…';
      var seconds=Math.max(0,Math.floor(Number(s.loading)||0));
      splashMeta.textContent=progress+'% of readiness checks  |  '+Math.floor(seconds/60)+':'+('0'+seconds%60).slice(-2)+' elapsed'+(s.replacements?'  |  Replacement '+s.replacements+' (no round used)':'')+(s.slowLoading?'  |  Slow load: Earth may need several minutes to recover. No round time used.':'');
      splashMeta.style.color=s.slowLoading?'#f2a566':'#b9ccdc';
      function status(i,value,kind){splashRows[i].textContent=value;splashRows[i].style.color=kind==='done'?'#83d2a7':kind==='active'?'#f2a566':'#aab8c5';}
      status(0,world?'Ready':'Waiting',world?'done':'active');
      status(1,dest?'Arrived / locked':world?'Waiting for arrival':'Pending',dest?'done':world?'active':'');
      var counts=[];if(typeof c.queued==='number')counts.push(c.queued+' queued');if(typeof c.groups==='number')counts.push(c.groups+' groups');if(typeof c.transitions==='number')counts.push(c.transitions+' transitions');
      var detail=counts.length?counts.join(' / '):'Checking tiles';
      if(!dest)status(2,'Pending','');else if(terrain)status(2,'Ready','done');else if(fallback)status(2,'Collision fallback','done');else if(c.streaming===false)status(2,'Metrics unavailable','active');else status(2,detail+(c.nearExact===false?' / local detail pending':''),'active');
      status(3,collision?'Ready':collisionFallback?'Not reported (terrain fallback)':dest?'Checking ground':'Pending',collision||collisionFallback?'done':dest?'active':'');
      status(4,stable?stable+' / '+required+' checks':dest&&c.stopped===false?'Waiting for vehicle to stop':'Pending',stable===required?'done':dest?'active':'');
    }
    function syncSplash(s){if(s.phase==='loading'&&s.config&&s.config.splash!==false)showSplash(s);else hideSplash();}
    scope.gameLength=function(){return scope.cfg.seconds ? (scope.cfg.seconds*scope.cfg.rounds/60)+' min' : 'Unlimited';};
    function setPin(g){if(scope.s.phase!=='driving'||typeof scope.s.attempt!=='number')return;scope.pin=g;call('setPin('+g.lat.toFixed(8)+','+g.lon.toFixed(8)+','+scope.s.attempt+')');draw();}
    scope.mapOpen=false; scope.pin=null;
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
      if(disposed||!canvas.clientWidth||!canvas.clientHeight||!(scope.mapOpen||isResult()))return;
      var w=canvas.clientWidth,h=canvas.clientHeight,dpr=window.devicePixelRatio||1;
      if(canvas.width!==Math.round(w*dpr)||canvas.height!==Math.round(h*dpr)){canvas.width=Math.round(w*dpr);canvas.height=Math.round(h*dpr);}
      ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,w,h);{ctx.fillStyle=scope.mapLayer==='sat'?'#254d6b':'#ffffff';ctx.fillRect(0,0,w,h);
      ctx.strokeStyle=scope.mapLayer==='sat'?'rgba(180,205,222,.18)':'#e4e8eb';ctx.lineWidth=.5;var step=scale>8?5:scale>3?10:30;
      for(var l=-180;l<=180;l+=step){var a=xy(l,-90),b=xy(l,90);ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();}
      for(var p=-90;p<=90;p+=step){var a=xy(-180,p),b=xy(180,p);ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();}
      world.forEach(function(f){ctx.beginPath();f[4].forEach(function(r){r.forEach(function(pt,i){var a=xy(pt[0],pt[1]);if(i===0)ctx.moveTo(a[0],a[1]);else ctx.lineTo(a[0],a[1]);});ctx.closePath();});ctx.fillStyle='#e1e8dd';ctx.fill();ctx.strokeStyle='#b3beb4';ctx.lineWidth=.6;ctx.stroke();});
      }
      if(scope.mapLayer!=='offline')paintRoad();
      ctx.font='11px Arial';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillStyle='#263b35';
      if(!scope.s.config||scope.s.config.labels)world.forEach(function(f){if(f[3]*fit()*fit()<550||f[0]==='Antarctica')return;var a=xy(f[1],f[2]);if(a[0]>0&&a[0]<w&&a[1]>0&&a[1]<h){ctx.strokeStyle='rgba(255,255,255,.9)';ctx.lineWidth=3;ctx.strokeText(f[0],a[0],a[1]);ctx.fillText(f[0],a[0],a[1]);}});
      if(isResult()&&scope.last){var r=scope.last,b=xy(r.actualLon,r.actualLat);if(!r.noGuess&&typeof r.guessLon==='number'&&typeof r.guessLat==='number'){var a=xy(r.guessLon,r.guessLat);ctx.strokeStyle='#fff';ctx.lineWidth=1.3;ctx.setLineDash([5,5]);if(Math.abs(r.guessLon-r.actualLon)<=180){ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();}ctx.setLineDash([]);mark(r.guessLon,r.guessLat,'#f28b39');}mark(r.actualLon,r.actualLat,'#56d69a');}
      else {if(scope.pin)mark(scope.pin.lon,scope.pin.lat,'#f28b39');scope.notePins.forEach(function(p){mark(p.lon,p.lat,'#4ec5ff');});}
      if(!world.length&&scope.mapLayer==='offline'){ctx.fillStyle='#344659';ctx.fillText('Loading map data...',w/2,h/2);}
    }
    function zoomAt(k,x,y){if(!canvas.clientWidth)return;var a=geo(x,y);scale=Math.max(1,Math.min(262144,scale*k));var b=geo(x,y);center[0]+=a.lon-b.lon;center[1]+=merc(a.lat)-merc(b.lat);clamp();draw();}
    function coords(e){var r=canvas.getBoundingClientRect();return [e.clientX-r.left,e.clientY-r.top];}
    function down(e){if(e.button!==0)return;var p=coords(e);drag={x:p[0],y:p[1],cx:center[0],cy:center[1],moved:false};if(canvas.setPointerCapture)canvas.setPointerCapture(e.pointerId);e.stopPropagation();}
    function move(e){if(!drag)return;var p=coords(e),dx=p[0]-drag.x,dy=p[1]-drag.y;if(Math.abs(dx)+Math.abs(dy)>5)drag.moved=true;if(drag.moved){center=[drag.cx-dx/fit(),drag.cy+dy/fit()];clamp();draw();}e.stopPropagation();}
    function up(e){if(!drag)return;var p=coords(e),moved=drag.moved;drag=null;if(!moved&&scope.s.phase==='driving'&&scope.mapOpen){var g=geo(p[0],p[1]);if(Math.abs(g.lat)<=90&&Math.abs(g.lon)<=180){var token=scope.s.attempt;scope.$evalAsync(function(){if(scope.s.attempt===token)choosePin(g,false);});}}e.stopPropagation();}
    function noteContext(e){e.preventDefault();e.stopPropagation();if(scope.s.phase!=='driving'||!scope.mapOpen||!scope.s.config.notes)return;var p=coords(e),g=geo(p[0],p[1]),token=scope.s.attempt;if(Math.abs(g.lat)<=90&&Math.abs(g.lon)<=180)scope.$evalAsync(function(){if(scope.s.attempt===token)choosePin(g,true);});}
    function cancelDrag(){drag=null;}
    function wheel(e){e.preventDefault();e.stopPropagation();var p=coords(e);zoomAt(e.deltaY<0?1.35:1/1.35,p[0],p[1]);}
    canvas.addEventListener('contextmenu',noteContext);canvas.addEventListener('pointerdown',down);canvas.addEventListener('pointermove',move);canvas.addEventListener('pointerup',up);canvas.addEventListener('pointercancel',cancelDrag);canvas.addEventListener('wheel',wheel,{passive:false});
    $http.get('/ui/modules/apps/BeamGuessr/map.json').then(function(r){world=r.data;draw();},function(){scope.mapError=true;});
    scope.resetMap=function(){center=[0,0];scale=1;draw();};
    scope.zoom=function(k){zoomAt(k,canvas.clientWidth/2,canvas.clientHeight/2);};
    scope.toggleMap=function(){scope.mapOpen=!scope.mapOpen;};
    scope.start=function(){var c=scope.cfg;if(c.splash&&scope.s.ready&&(!c.roadOnly||scope.regionCount()))showSplash({round:1,rounds:c.rounds});call('start('+['false',Number(c.seconds),Number(c.rounds),JSON.stringify(c.roadOnly?c.region:"world"),Number(c.rangeKm),c.labels?'true':'false',c.skip?'true':'false',c.freecam?'true':'false',c.notes?'true':'false',c.roads?'true':'false',c.roadOnly?'true':'false',JSON.stringify(c.guessTarget==='current'?'current':'start'),c.splash?'true':'false'].join(',')+')');};
    function coverNext(n){if(scope.s.config&&scope.s.config.splash!==false)showSplash({round:n,rounds:scope.s.rounds});}scope.next=function(){coverNext((scope.s.round||0)+1);call('nextRound()');};scope.retry=function(){coverNext(scope.s.round||1);call('retry(false)');};scope.skip=function(){if(scope.s.phase==='driving'&&scope.s.config&&scope.s.config.skip)call('skip('+scope.s.attempt+')');};scope.cancel=function(){call('cancel()');};
    scope.submit=function(){if(scope.pin&&scope.s.phase==='driving'){call('guess('+scope.pin.lat.toFixed(8)+','+scope.pin.lon.toFixed(8)+','+scope.s.attempt+')');}};
    scope.time=function(s){s=Math.max(0,Math.floor(s||0));return Math.floor(s/60)+':'+('0'+s%60).slice(-2);};
    scope.countdown=function(s){return scope.time(Math.ceil(s||0));};
    scope.summary=function(){return (scope.s.results||[]).map(function(r){return 'R'+r.round+': '+r.score;}).join(' · ');};
    scope.$on('BeamGuessrState',function(e,s){scope.$evalAsync(function(){var old=scope.s.phase,oldRound=scope.s.round,oldAttempt=scope.s.attempt;scope.s=s||{};syncSplash(scope.s);var rs=scope.s.results||[];scope.last=rs.length?rs[rs.length-1]:null;if(old!==scope.s.phase||oldRound!==scope.s.round||oldAttempt!==scope.s.attempt){scope.mapOpen=false;scope.pin=scope.s.pin||null;scope.notePins=[];if(oldAttempt!==scope.s.attempt||scope.s.phase==='idle'){if(!old||old==='idle'||scope.s.phase==='idle')scope.setMapLayer(scope.s.config&&scope.s.config.roads===false?'map':'sat');scope.resetMap();}else if(isResult()){scope.resetMap();}}});});
    // Native Earth raster tile files, not external requests, WebGL or iframes.
    var tileImages=Object.create(null),pending=false,epoch=0,lastStatus='',tilePoll=0,requestAt=0,requestId=0,unavailableUntil=0;
    scope.mapLayer='sat';scope.roadStatus='Satellite map';scope.mapLayers=[{id:'sat',name:'Satellite'},{id:'map',name:'Roads'}];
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
    function layers(){if(scope.mapLayer==='sat')return ['sat'];if(scope.mapLayer==='map')return (!scope.s.config||scope.s.config.labels)?['map','labels']:['map'];return [];}
    // Draw a cached ancestor cropped to this tile until the sharper image arrives.
    function paintRoad(){
      visibleRoad().forEach(function(t){
        for(var z=t.z;z>=0;z--){var d=Math.pow(2,t.z-z),x=Math.floor(t.x/d),y=Math.floor(t.y/d),suffix=z+'/'+x+'/'+y;
          var it=tileImages[scope.mapLayer+'/'+suffix];if(scope.mapLayer==='sat'&&(!it||!it.loaded))it=tileImages['satp/'+suffix];
          if(!it||!it.loaded)continue;it.used=tilePoll;
          var iw=it.img.naturalWidth||256,ih=it.img.naturalHeight||256;
          try{if(d===1)ctx.drawImage(it.img,t.left,t.top,t.size+1,t.size+1);else ctx.drawImage(it.img,(t.x%d)*iw/d,(t.y%d)*ih/d,iw/d,ih/d,t.left,t.top,t.size+1,t.size+1);}catch(e){}break;
        }
      });
      if(scope.mapLayer==='map'&&(!scope.s.config||scope.s.config.labels))visibleRoad().forEach(function(t){var it=tileImages[tileKey(t,'labels')];if(it&&it.loaded){it.used=tilePoll;try{ctx.drawImage(it.img,t.left,t.top,t.size,t.size);}catch(e){}}});
    }
    function loadTile(k){if(tileImages[k])return;var img=new Image(),it={img:img,loaded:false,used:tilePoll};tileImages[k]=it;
      img.onload=function(){if(disposed||tileImages[k]!==it)return;it.loaded=true;draw();};
      img.onerror=function(){if(tileImages[k]===it){delete tileImages[k];roadStatus('Local tile failed to load; retrying');}};
      img.src=tilePath(k);
    }
    function syncRoad(){
      if(disposed||scope.mapLayer==='offline'||!(scope.mapOpen||isResult()))return;
      tilePoll++;var ts=visibleRoad(),ls=layers(),want=[],needed=Object.create(null),loaded=0;
      ts.forEach(function(t){ls.forEach(function(L){var k=tileKey(t,L),it=tileImages[k];needed[k]=true;if(it&&it.loaded){it.used=tilePoll;loaded++;}else if(!it)want.push([t.z,t.x,t.y,L]);});});
      // Bound the image cache; never ask for unseen tiles or reveal player position.
      Object.keys(tileImages).forEach(function(k){if(!needed[k]&&tilePoll-tileImages[k].used>480)delete tileImages[k];});
      if(!ts.length)return;
      if(Date.now()<unavailableUntil)return;
      var label=scope.mapLayer==='sat'?'satellite':'road';var key=JSON.stringify(want);if(!want.length){roadStatus('Earth '+label+' map ready ('+loaded+' tiles)');return;}
      if(pending&&Date.now()-requestAt<5000)return;pending=true;requestAt=Date.now();var requestEpoch=epoch,id=++requestId;
      roadStatus('Earth '+label+' tiles: '+loaded+'/'+(ts.length*ls.length)+' loaded');
      bngApi.engineLua('extensions.beamGuessr.mapTiles(jsonDecode(\''+key+'\'))',function(r){
        if(id!==requestId)return;pending=false;if(disposed||requestEpoch!==epoch)return;
        if(!r||!r.available){unavailableUntil=Date.now()+4000;roadStatus('Earth map tile API unavailable; offline map in use');return;}
        var arr=r.ready||[];Object.keys(arr).forEach(function(i){var k=arr[i];if(typeof k==='string'&&needed[k.replace(/^satp\//,'sat/')]&&/^(sat|satp|map|labels)\/\d+\/\d+\/\d+$/.test(k))loadTile(k);});
      });
    }
    scope.setMapLayer=function(layer){if(['sat','map','offline'].indexOf(layer)<0)return;scope.mapLayer=layer;epoch++;pending=false;requestId++;unavailableUntil=0;roadStatus(layer==='offline'?'Offline map':layer==='sat'?'Satellite map':'Road map');syncRoad();draw();};
    var refresh=$interval(function(){syncRoad();draw();},250,0,false);init();
    scope.$on('$destroy',function(){hideSplash();disposed=true;epoch++;tileImages=Object.create(null);$interval.cancel(refresh);canvas.removeEventListener('contextmenu',noteContext);canvas.removeEventListener('pointerdown',down);canvas.removeEventListener('pointermove',move);canvas.removeEventListener('pointerup',up);canvas.removeEventListener('pointercancel',cancelDrag);canvas.removeEventListener('wheel',wheel);try{call('cancel()');}catch(e){}});
  }};
}]);
