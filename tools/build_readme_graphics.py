#!/usr/bin/env python3
"""Generate the README graphs from the runtime scoring table and coverage counts."""
from pathlib import Path
import math,re
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'docs/graphics';OUT.mkdir(exist_ok=True)
text=(ROOT/'mod/lua/ge/extensions/beamGuessr.lua').read_text()
thresholds={k:(int(r)/1000,int(z)) for k,r,z in re.findall(r'\["([^"]+)"\]=\{radiusM=(\d+),zeroKm=(\d+)\}',text)}
examples=[('world','Worldwide'),('na','North America'),('country:united-states-of-america','America (USA)'),('state:ca','California'),('county:06001','Alameda County (experimental)')]
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.labelsize':11,'axes.spines.top':False,'axes.spines.right':False,'svg.fonttype':'none'})
fig,ax=plt.subplots(figsize=(10,5.1),layout='constrained');fig.patch.set_facecolor('white');ax.set_facecolor('white')
e=math.log(.2)/math.log(2400/3999)
for k,label in examples:
 r,z=thresholds[k];x=np.unique(np.r_[np.geomspace(.05,6000,1500),r,z]);v=np.clip((z-x)/(z-r),0,1);y=np.where(x<=r,5000,np.where(x>=z,0,np.minimum(4999,np.floor(5000*v**e+.5))));ax.plot(x,y,linewidth=2.4,label=f'{label} | {r:g} km / {z:,} km')
ax.set_xscale('log');ax.set_xlim(.05,6000);ax.set_ylim(-100,5250);ax.set_yticks(range(0,5001,1000));ax.set_xlabel('Distance from target (km, logarithmic scale)');ax.set_ylabel('Round points');ax.grid(True,alpha=.18,which='major');ax.legend(loc='lower left',frameon=True,fontsize=9,title='Scope | perfect radius / zero-point distance');ax.set_title('Regional scoring: distance error vs. points',loc='left',weight='bold');fig.savefig(OUT/'scoring.svg',metadata={'Date':None});plt.close(fig)
source=(ROOT/'docs/region-coverage.md').read_text().split('## Continental counts',1)[1];counts=[(k,int(v.replace(',',''))) for k,v in re.findall(r'^\| ([^|]+?) \| ([\d,]+) \|$',source,re.M) if k!='Worldwide'];assert sum(v for k,v in counts)==224659
counts.sort(key=lambda a:a[1]);fig,ax=plt.subplots(figsize=(9,4.0),layout='constrained');fig.patch.set_facecolor('white');ax.set_facecolor('white');names,vals=zip(*counts);bars=ax.barh(names,vals,color='#de7a35',height=.64);ax.bar_label(bars,labels=[f'{v:,}' for v in vals],padding=6,fontsize=11);ax.set_xlim(0,65000);ax.set_xlabel('Road-based spawn locations');ax.set_title('Worldwide coverage | 224,659 locations',loc='left',weight='bold');ax.grid(axis='x',alpha=.17);ax.set_axisbelow(True);ax.spines[['left','bottom']].set_visible(False);ax.tick_params(axis='y',length=0);fig.savefig(OUT/'coverage.svg',metadata={'Date':None});plt.close(fig)
