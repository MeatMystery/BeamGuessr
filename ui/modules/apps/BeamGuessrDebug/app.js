angular.module('beamng.apps').directive('beamGuessrDebug', ['$interval', function($interval) {
  return {restrict:'EA', replace:true, templateUrl:'/ui/modules/apps/BeamGuessrDebug/app.html', link:function(scope,element){
    var area=element[0].querySelector('textarea'), lastSeq=-1;
    scope.d={}; scope.output='Waiting for BeamGuessr Lua...'; scope.paused=false; scope.received=false; scope.copyStatus='';
    scope.refresh=function(force){if(force||!scope.paused){bngApi.engineLua('if not extensions.beamGuessr then extensions.load("beamGuessr") end; extensions.beamGuessr.debugState()');}};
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
        scope.output='BeamGuessr '+data.version+' | Earth '+data.earthVersion+' | API '+data.apiVersion+'\n'+(data.lines||[]).join('\n');
        if(bottom)scope.$$postDigest(function(){area.scrollTop=area.scrollHeight;});
      }
    });});
    var timer=$interval(function(){scope.refresh();},1000);scope.refresh(true);
    scope.$on('$destroy',function(){$interval.cancel(timer);});
  }};
}]);
