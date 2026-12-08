angular.module('beamng.apps').directive('beamGuessrDebug', ['$interval', function($interval) {
  return {restrict:'EA', replace:true, scope:true, templateUrl:'/ui/modules/apps/BeamGuessrDebug/app.html', link:function(scope,element){
    var area=element[0].querySelector('textarea'), lastSeq=-1;
    scope.previewChoices=[{id:'off',name:'Live UI'},{id:'lobby',name:'Lobby (ready)'},{id:'lobby-loading',name:'Lobby (initializing)'},{id:'loading',name:'Round loading'},{id:'loading-inline',name:'Round loading (inline)'},{id:'confirm',name:'Round confirmation'},{id:'driving',name:'Driving HUD'},{id:'map',name:'Guessing map'},{id:'return',name:'Return to start'},{id:'result',name:'Round result'},{id:'finished',name:'Game summary'},{id:'error',name:'Loading error'}];
    scope.previewChoice='off';scope.previewStatus='';
    scope.requestPreview=function(){if(!scope.$root)return;scope.previewStatus=scope.previewChoice==='off'?'Returning to live UI...':'Waiting for BeamGuessr HUD...';scope.$root.$broadcast('BeamGuessrPreviewRequest',scope.previewChoice);};
    scope.$on('BeamGuessrPreviewStatus',function(e,data){scope.$evalAsync(function(){scope.previewChoice=data.id;scope.previewStatus=data.message||(data.id==='off'?'Live UI':'Preview active · sample data');});});
    scope.collapsed=false; scope.togglePanel=function(){scope.collapsed=!scope.collapsed;};
    scope.d={}; scope.output='Waiting for BeamGuessr Lua...'; scope.paused=false; scope.received=false; scope.copyStatus=''; scope.showProfiler=true; scope.logOutput='Waiting for BeamGuessr Lua...'; scope.profileOutput='Waiting for loading profiles...';
    function formatProfile(data){
      var pr=data.profiler||{}, all=(pr.history||[]).slice(), lines=['BeamGuessr '+data.version+' | Earth '+data.earthVersion+' | API '+data.apiVersion,'Loading profiler — real update time (seconds)','Observed readiness gates; not individual worker timings or cache hit rates.','Current cache: '+(data.cacheStatus||'Off'),''];
      if(data.benchmark){var b=data.benchmark;
        lines.push('AUTOMATED BENCHMARK | '+b.status+(b.reason?' | '+b.reason:''),'  UTC start: '+b.startedUnix+(b.endedUnix!==undefined?' | end: '+b.endedUnix:''),'  Settings: '+b.mode+' / '+b.radius+' km / '+b.delay+' s delay | drive '+b.driveSeconds+' s | lobby '+b.lobbySeconds+' s | results '+b.resultSeconds+' s | load timeout '+b.loadTimeout+' s','  Round profiles start at #'+b.firstProfileId+' | '+b.totalRounds+' planned rounds','  Vehicle activity: '+(b.driveMode==='stationary'?'Stationary (AI stopping requested)':'Random routes, requested speed limit '+(b.speedKmh||50)+' km/h; actual route not deterministic.')+' | guess RNG seed '+(b.guessSeed||1729));
        (b.runs||[]).forEach(function(r){lines.push('  Round '+r.round+' | goal '+seconds(r.goalSeconds)+' | actual '+seconds(r.elapsed)+' | driven '+(r.drivenKm===undefined?'not observed':Number(r.drivenKm).toFixed(3)+' km')+' | AI command '+(r.aiRequested?'queued':'not queued')+' | vehicle acknowledgement '+(r.aiAcknowledged===undefined?'not observed':r.aiAcknowledged?'accepted':'failed')+(r.endedUnix?' | '+(r.automated?'auto guess':'manual/other')+' | '+r.score+' pts':'')+(r.limitStopped?' | driving limit reached':'')+(r.startedUnix!==undefined?' | UTC '+r.startedUnix+(r.endedUnix!==undefined?'–'+r.endedUnix:''):'')+(r.stopRequested!==undefined?' | stop command '+(r.stopRequested?'queued':'failed'):''));});lines.push('');
      }
      if(pr.completedSeed){try{lines.push('Completed game benchmark seed (BG1, contains locations): BG1:'+btoa(JSON.stringify(pr.completedSeed)),'');}catch(e){lines.push('Completed seed unavailable in this UI.','');}}
      if(pr.active)all.push(pr.active);
      if(!all.length)lines.push('No loads recorded. Start a lobby or round.');
      all.reverse().forEach(function(p){
        lines.push('#'+p.id+' '+p.kind+(p.round?' '+p.round:'')+' | '+p.outcome+' | '+Number(p.seconds||0).toFixed(2)+' s');
        if(p.wallSeconds!==undefined)lines.push('  Wall elapsed (whole seconds): '+p.wallSeconds+' s');
        if(p.startedUnix!==undefined)lines.push('  UTC start (Unix seconds): '+p.startedUnix+(p.endedUnix!==undefined?' | end: '+p.endedUnix:''));
        if(p.resources){var r=p.resources;lines.push('  GE Lua heap MiB (shared VM, not process RAM): first '+Number(r.firstMiB).toFixed(2)+' / last '+Number(r.lastMiB).toFixed(2)+' / peak '+Number(r.peakMiB).toFixed(2)+' | samples '+r.samples);}
        else lines.push('  GE Lua heap: not observed');
        if(p.maxUpdateMs!==undefined)lines.push('  Max observed update delta: '+Number(p.maxUpdateMs).toFixed(2)+' ms | updates >=100 ms: '+(p.updatesOver100ms||0));
        Object.keys(p.signals||{}).sort().forEach(function(k){lines.push('  First signal '+k+': '+seconds(p.signals[k]));});
        if(p.lastChecks)lines.push('  Last observed readiness: '+(Object.keys(p.lastChecks).sort().map(function(k){return k+'='+p.lastChecks[k];}).join(', ')||'not observed'));
        if(p.outcome==='Loading')lines.push('  Current gate: '+p.stage);
        if(p.lobbyStartAt!==undefined)lines.push('  Manual Start game available: '+seconds(p.lobbyStartAt)+' | wall '+seconds(p.lobbyStartWallAt));
        if(p.launcherSeconds!==undefined)lines.push('  Native launcher subtotal: '+Number(p.launcherSeconds).toFixed(2)+' s');
        if(p.cacheMode)lines.push('  Pre-cache: '+p.cacheMode+' / '+p.cacheRadius+' km / '+p.cacheDelay+' s delay');
        if(p.cacheStatus)lines.push('  Prior job: '+(p.cacheJobId?'#C'+p.cacheJobId+' | ':'')+p.cacheStatus+(p.cacheSeconds!==undefined?' ('+Number(p.cacheSeconds).toFixed(2)+' s observed)':''));
        function snapshot(label,v){if(v)lines.push('  '+label+': '+v.state+' | job age '+seconds(v.seconds)+' | counters '+counters(v.progress)+' | completion '+(v.completed?'observed':'not observed')+' | last list observation '+seconds(v.observedAt));}
        snapshot('Cache at teleport',p.cacheAtTeleport);snapshot('Cache at ready',p.cacheAtReady);
        lines.push('  Local detail + nearby collision candidate: '+seconds(p.localCandidateAt)+(p.localCandidateAt!==undefined?' | queued / groups '+[p.localCandidateQueued,p.localCandidateGroups].join(' / '):'')+' | wall '+seconds(p.localCandidateWallAt)+' (shadow check only)');
        if(p.releaseMode)lines.push('  Release checkpoint: '+p.releaseMode+' | full terrain at release: '+(p.fullTerrainAtRelease===undefined?'not observed':p.fullTerrainAtRelease)+' | fallback: '+(p.releaseFallback===true));
        if(p.wallSignals)lines.push('  Navigation (wall): '+seconds(p.wallSignals.navigation)+' | nearby traffic: '+seconds(p.wallSignals.nearbyTraffic)+' | selected checkpoint: '+seconds(p.wallSignals.releaseCheckpoint));
        if(p.wallSignals)lines.push('  Earth public readiness before release: '+seconds(p.wallSignals.earthReady));
        if(p.postRelease)lines.push('  After release (from load start): Earth ready '+seconds(p.postRelease.earthReadyAt)+' | streaming drained '+seconds(p.postRelease.streamingDrainedAt));
        if(p.wallSignals)lines.push('  First full terrain ready (wall): '+seconds(p.wallSignals.streamingDone)+' | vehicle stopped: '+seconds(p.wallSignals.vehicleStopped));
        lines.push('  Peak queued / groups / transitions: '+[p.peakQueued,p.peakGroups,p.peakTransitions].join(' / '));
        var manual=(p.stages||[]).filter(function(v){return v.name==='Ready to begin round';}).reduce(function(sum,v){return sum+v.seconds;},0);
        if(manual>0)lines.push('  Player confirmation wait: '+manual.toFixed(2)+' s (included in total)');
        (p.stages||[]).forEach(function(v){lines.push('  '+v.name+': '+Number(v.seconds||0).toFixed(2)+' s');});lines.push('');
      });
      function seconds(n){return n===undefined||n===null?'not observed':Number(n).toFixed(2)+' s';}
      function counters(o){return Object.keys(o||{}).sort().map(function(k){return k+'='+o[k];}).join(', ')||'none exposed';}
      function gate(g){
        if(!g)return;
        lines.push('  Scheduling: '+g.context+' | first poll at playable age '+seconds(g.ageAtFirstPoll)+' | observed '+seconds(g.seconds));
        Object.keys(g.states||{}).sort().forEach(function(k){lines.push('    '+k+': '+seconds(g.states[k]));});
        lines.push('    Last gate: '+g.stage+(g.stopReason?' | '+g.stopReason:''));
        if(g.queued!==undefined)lines.push('    Last blocking queued / groups / transitions: '+[g.queued,g.groups,g.transitions].join(' / '));
      }
      lines.push('CACHE JOB DIAGNOSTICS','Job age is not worker time. States and counters are sampled, not guaranteed cache hits.','');
      if(pr.cacheGate){lines.push('Current scheduling window (no job yet)');gate(pr.cacheGate);lines.push('');}
      var jobs=(pr.cacheHistory||[]).slice();if(pr.cacheActive)jobs.push(pr.cacheActive);
      if(!jobs.length)lines.push('No cache jobs observed.');
      jobs.reverse().forEach(function(j){
        lines.push('#C'+j.id+' '+j.source+' -> round '+j.targetRound+' | '+(j.stopReason||'Active')+' | '+seconds(j.seconds)+' (wall '+seconds(j.wallSeconds)+')');
        lines.push('  Settings: '+j.mode+' / '+j.radius+' km / '+j.delay+' s delay');gate(j.gate);
        lines.push('  Request: '+j.ack+' | acknowledgement at '+seconds(j.ackAt)+' | result polls '+j.resultPolls);
        lines.push('  First listed: '+seconds(j.firstVisible)+' | first running: '+seconds(j.firstRunning)+' | completion: '+seconds(j.completedAt));
        lines.push('  Last Earth state: '+(j.state||'not observed')+' | listed: '+(j.visible===undefined?'unknown':j.visible?'yes':'no')+' | list polls '+j.areaPolls+' | missing '+j.missingPolls+' | list errors '+j.listErrors);
        lines.push('  Observed state/counter changes: '+j.changes+' | last change at '+seconds(j.lastChange)+(j.lastChange!==undefined?' | unchanged for '+seconds(Math.max(0,j.seconds-j.lastChange)) : ''));
        lines.push('  First counters: '+counters(j.firstProgress));lines.push('  Latest counters: '+counters(j.progress));
        if(j.stopReason)lines.push('  Final status: '+(j.finalStatus||'unknown')+' | delete attempts '+(j.deleteAttempts||0)+' | '+(j.deleteStatus||'No delete acknowledgement')+' | disappearance '+(j.removalObserved?'observed':'not observed'));
        (j.events||[]).forEach(function(e){lines.push('    +'+seconds(e.at)+' '+e.kind+': '+e.detail);});
        if(j.droppedEvents)lines.push('    '+j.droppedEvents+' older events omitted');lines.push('');
      });
      if((pr.cacheGateHistory||[]).length){lines.push('SCHEDULING WINDOWS WITHOUT A JOB');pr.cacheGateHistory.slice().reverse().forEach(gate);}
      return lines.join('\n');
    }
    scope.openLogsFolder=function(){scope.folderStatus='Opening logs folder...';bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.openLogsFolder() end');};
    scope.$on('BeamGuessrLogsFolder',function(e,data){scope.$evalAsync(function(){scope.folderStatus=data&&data.ok?'Folder open requested':'Open manually in user folder: settings/beamguessr/benchmarks/';});});
    scope.selectSuiteReport=function(index){if(!Number.isInteger(index)||index<0)return;bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.selectSuiteReport('+index+') end');scope.copyStatus='';};
    scope.setLoadingDebug=function(mode){if(!scope.received||['off','simple','complex'].indexOf(mode)<0)return;bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.setLoadingDebug('+JSON.stringify(mode)+') end');};
    scope.toggleLoadingDebug=function(){if(!scope.received)return;bngApi.engineLua('if extensions.beamGuessr then extensions.beamGuessr.setLoadingDebug('+(scope.d.loadingDebug===true?'false':'true')+') end');};
    scope.setView=function(show){scope.showProfiler=show;scope.output=show?scope.profileOutput:scope.logOutput;scope.copyStatus='';};
    scope.clearProfiles=function(){bngApi.engineLua('extensions.beamGuessr.clearProfiles()');scope.copyStatus='';};
    scope.refresh=function(force){if(force||!scope.paused){bngApi.engineLua('if not extensions.beamGuessr then extensions.load("beamGuessr") end; if extensions.beamGuessr then extensions.beamGuessr.debugState() end');}};
    scope.clearLog=function(){lastSeq=-1;bngApi.engineLua('extensions.beamGuessr.clearDebug()');scope.copyStatus='';};
    scope.selectLog=function(){area.focus();area.select();scope.copyStatus='Selected; press Ctrl+C';};
    scope.copyLog=function(){
      scope.selectLog();
      try{if(document.execCommand('copy')){scope.copyStatus='Copied';return;}}catch(e){}
      if(navigator.clipboard && navigator.clipboard.writeText){navigator.clipboard.writeText(scope.output).then(function(){scope.$evalAsync(function(){scope.copyStatus='Copied';});},function(){scope.$evalAsync(function(){scope.copyStatus='Press Ctrl+C to copy';});});}
    };
    scope.$on('BeamGuessrDebug',function(e,data){scope.$evalAsync(function(){
      if(!data)return;scope.received=true;scope.d=data;
      if(lastSeq!==data.sequence){
        var bottom=area.scrollHeight-area.scrollTop-area.clientHeight<25 || lastSeq<0;
        lastSeq=data.sequence;
        scope.logOutput='BeamGuessr '+data.version+' | Earth '+data.earthVersion+' | API '+data.apiVersion+'\n'+(data.lines||[]).join('\n');
        if(bottom&&!scope.showProfiler)scope.$$postDigest(function(){area.scrollTop=area.scrollHeight;});
      }
      scope.profileOutput=formatProfile(data.suiteReport||data);
      if(data.suite){var q=data.suite;var rows=['BENCHMARK SUITE | '+q.status,'Suite ID: '+q.suiteId+' | Run '+q.index+' / '+q.total,'Order: '+(q.casePlan||[]).map(function(c){return c.label+' [seed '+c.seedGroup+']';}).join(' / ') + (!q.casePlan?(q.plan||[]).join(' / '):''),'Location policy: '+((q.configuration||{}).seedPolicy||'fixed')+' | RNG '+((q.configuration||{}).locationRng||'n/a'),'UTC start: '+q.startedUnix+(q.endedUnix?' | end: '+q.endedUnix:''),'Shared Earth session; no cold-cache reset.','Output: '+q.folder+' | '+(q.manifestStatus||'Not saved')];
        (q.runs||[]).forEach(function(r){rows.push('#'+r.index+' '+(r.label||r.mode)+' | seed '+(r.seedGroup||1)+' | '+r.status+' | '+r.readyRounds+'/'+r.totalRounds+' ready | avg '+(r.averageSeconds==null?'n/a':Number(r.averageSeconds).toFixed(2)+' s')+' | cache done at teleport '+r.cacheDoneAtTeleport+' | UTC '+r.startedUnix+'–'+r.endedUnix+' | '+r.saveStatus);});
        rows.push('',data.suiteReport?'ARCHIVED RUN #'+data.suiteReport.index:'LIVE PROFILER (recent history)','');scope.profileOutput=rows.join('\n')+scope.profileOutput;}
       scope.output=scope.showProfiler?scope.profileOutput:scope.logOutput;
    });});
    var timer=$interval(function(){scope.refresh();},1000);scope.refresh(true);
    scope.$on('$destroy',function(){$interval.cancel(timer);});
  }};
}]);
