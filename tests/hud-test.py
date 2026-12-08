import json, pathlib, zipfile, sys
root=pathlib.Path(__file__).resolve().parents[1]
path='settings/ui_apps/originalLayouts/default/beamGuessrGameplay.uilayout.json'
with zipfile.ZipFile(sys.argv[1]) as z:
    d=json.loads(z.read(path)); apps={a['appName']:a for a in d['apps']}
    assert len(d['apps'])==6 and set(apps)=={'forcedInduction','simplePowertrainControl','tacho2','beamGuessr','compassPrecise','messages'}
    assert d['type']=='beamGuessrGameplay'
    debug=json.loads(z.read('settings/ui_apps/originalLayouts/default/beamGuessrDiagnostics.uilayout.json')); assert debug['type']=='beamGuessrDiagnostics' and set(a['appName'] for a in debug['apps'])==set(apps)|{'beamGuessrDebug'}
    for k in ['forcedInduction','simplePowertrainControl','tacho2']: assert 'right' in apps[k]['placement'] and 'bottom' in apps[k]['placement']
    assert apps['compassPrecise']['placement']['left']=='50%' and apps['compassPrecise']['placement']['width']=='16%' and 'top' in apps['compassPrecise']['placement']
    assert 'top' in apps['messages']['placement'] and 'right' in apps['messages']['placement']
    assert 'damageApp' not in apps and 'damageApp' in d['removedApps']
    assert apps['beamGuessr']['placement']['top']=='0px' and apps['beamGuessr']['placement']['left']=='0px'
    assert {'navigation','inputHints','topCenterApps','topLeftApps','dragRace','beamngEarthStatus','beamngEarthCredits','beamngEarthBanner'}<=set(d['removedApps'])
    assert apps['beamGuessr']['placement']['width']=='88%' and apps['beamGuessr']['placement']['height']=='100%' and apps['beamGuessr']['appVersion']>=1
    app=json.loads(z.read('ui/modules/apps/BeamGuessr/app.json')); assert app['css']['width']=='88%' and app['css']['height']=='100%'
    for name in ('BeamGuessr','BeamGuessrDebug','BeamGuessrBenchmark'):
        base='ui/modules/apps/'+name+'/'
        assert all(base+f in z.namelist() for f in ('app.json','app.js','app.html','app.png'))
    assert {n.split('/')[3] for n in z.namelist() if n.startswith('ui/modules/apps/')}=={'BeamGuessr','BeamGuessrDebug','BeamGuessrBenchmark'}
    assert d['version']==debug['version']==4
    bench=json.loads(z.read('settings/ui_apps/originalLayouts/default/beamGuessrBenchmarkHUD.uilayout.json'))
    assert bench['type']=='beamGuessrBenchmarkHUD' and bench['version']==4
    assert set(a['appName'] for a in bench['apps'])==set(apps)|{'beamGuessrDebug','beamGuessrBenchmark'}
    assert [x['title'] for x in (d,debug,bench)]==['BeamGuessr (Clean HUD)','BeamGuessr (Debug HUD)','BeamGuessr (Benchmark HUD)']
    for layout in (d,debug,bench):
        for a in layout['apps']:
            assert a['appName'] not in layout['removedApps']
            if a['appName'] in ('tacho2','compassPrecise'): assert a['settings']['noCockpit'] is False
    markup=z.read('ui/modules/apps/BeamGuessr/app.html'); assert b'rgba(15,23,33,.92)' in markup and b'.bg-root.bg-compact{height:auto' in markup
    assert 'settings/ui_apps/originalLayouts/default/beamGuessr.uilayout.json' not in z.namelist()
    assert b'For a dedicated HUD' not in z.read('ui/modules/apps/BeamGuessr/app.html')
print('Packaged HUD allowlist, placement, explicit removals, and removed footer passed')
