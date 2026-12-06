import json, pathlib, zipfile, sys
root=pathlib.Path(__file__).resolve().parents[1]
path='settings/ui_apps/originalLayouts/default/beamGuessrCleanV2.uilayout.json'
with zipfile.ZipFile(sys.argv[1]) as z:
    d=json.loads(z.read(path)); apps={a['appName']:a for a in d['apps']}
    assert len(d['apps'])==4 and set(apps)=={'forcedInduction','simplePowertrainControl','tacho2','beamGuessr'}
    assert d['type']=='beamGuessrCleanV2'
    for k in ['forcedInduction','simplePowertrainControl','tacho2']: assert 'right' in apps[k]['placement'] and 'bottom' in apps[k]['placement']
    assert 'damageApp' not in apps and 'damageApp' in d['removedApps']
    assert apps['beamGuessr']['placement']['top']=='0px' and apps['beamGuessr']['placement']['left']=='0px'
    assert {'navigation','inputHints','topCenterApps','topLeftApps','dragRace','beamngEarthStatus','beamngEarthCredits','beamngEarthBanner'}<=set(d['removedApps'])
    assert apps['beamGuessr']['placement']['width']=='640px' and apps['beamGuessr']['placement']['height']=='100%' and apps['beamGuessr']['appVersion']>=1
    app=json.loads(z.read('ui/modules/apps/BeamGuessr/app.json')); assert app['css']['width']=='640px' and app['css']['height']=='100%'
    markup=z.read('ui/modules/apps/BeamGuessr/app.html'); assert b'rgba(15,23,33,.92)' in markup and b'.bg-root.bg-compact{height:auto' in markup
    assert 'settings/ui_apps/originalLayouts/default/beamGuessr.uilayout.json' not in z.namelist()
    assert b'For a dedicated HUD' not in z.read('ui/modules/apps/BeamGuessr/app.html')
print('Packaged HUD allowlist, placement, explicit removals, and removed footer passed')
