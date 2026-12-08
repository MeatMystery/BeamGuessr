-- BeamGuessr 0.3.0 | Independent single-player BeamNG.Earth add-on.
local M = {}
-- BEGIN REGIONAL SCORING
M.scoringByRegion = {
  ["af"]={radiusM=5000,zeroKm=3000},
  ["as"]={radiusM=5000,zeroKm=3000},
  ["country:afghanistan"]={radiusM=1000,zeroKm=844},
  ["country:albania"]={radiusM=1000,zeroKm=185},
  ["country:algeria"]={radiusM=1000,zeroKm=1421},
  ["country:angola"]={radiusM=1000,zeroKm=1010},
  ["country:antarctica"]={radiusM=1000,zeroKm=2000},
  ["country:argentina"]={radiusM=1000,zeroKm=2000},
  ["country:armenia"]={radiusM=1000,zeroKm=187},
  ["country:australia"]={radiusM=1000,zeroKm=2000},
  ["country:austria"]={radiusM=1000,zeroKm=315},
  ["country:azerbaijan"]={radiusM=1000,zeroKm=311},
  ["country:bahamas"]={radiusM=1000,zeroKm=210},
  ["country:bangladesh"]={radiusM=1000,zeroKm=397},
  ["country:belarus"]={radiusM=1000,zeroKm=412},
  ["country:belgium"]={radiusM=1000,zeroKm=168},
  ["country:belize"]={radiusM=1000,zeroKm=157},
  ["country:benin"]={radiusM=1000,zeroKm=377},
  ["country:bhutan"]={radiusM=1000,zeroKm=184},
  ["country:bolivia"]={radiusM=1000,zeroKm=972},
  ["country:bosnia-and-herz"]={radiusM=1000,zeroKm=211},
  ["country:botswana"]={radiusM=1000,zeroKm=707},
  ["country:brazil"]={radiusM=1000,zeroKm=2000},
  ["country:brunei"]={radiusM=1000,zeroKm=106},
  ["country:bulgaria"]={radiusM=1000,zeroKm=302},
  ["country:burkina-faso"]={radiusM=1000,zeroKm=516},
  ["country:burundi"]={radiusM=1000,zeroKm=153},
  ["country:c-te-d-ivoire"]={radiusM=1000,zeroKm=479},
  ["country:cambodia"]={radiusM=1000,zeroKm=365},
  ["country:cameroon"]={radiusM=1000,zeroKm=745},
  ["country:canada"]={radiusM=1000,zeroKm=2000},
  ["country:central-african-rep"]={radiusM=1000,zeroKm=867},
  ["country:chad"]={radiusM=1000,zeroKm=1046},
  ["country:chile"]={radiusM=1000,zeroKm=2000},
  ["country:china"]={radiusM=1000,zeroKm=2000},
  ["country:colombia"]={radiusM=1000,zeroKm=1146},
  ["country:congo"]={radiusM=1000,zeroKm=636},
  ["country:costa-rica"]={radiusM=1000,zeroKm=250},
  ["country:croatia"]={radiusM=1000,zeroKm=319},
  ["country:cuba"]={radiusM=1000,zeroKm=588},
  ["country:cyprus"]={radiusM=1000,zeroKm=86},
  ["country:czechia"]={radiusM=1000,zeroKm=276},
  ["country:dem-rep-congo"]={radiusM=1000,zeroKm=1469},
  ["country:denmark"]={radiusM=1000,zeroKm=216},
  ["country:djibouti"]={radiusM=1000,zeroKm=134},
  ["country:dominican-rep"]={radiusM=1000,zeroKm=229},
  ["country:ecuador"]={radiusM=1000,zeroKm=475},
  ["country:egypt"]={radiusM=1000,zeroKm=804},
  ["country:el-salvador"]={radiusM=1000,zeroKm=146},
  ["country:eq-guinea"]={radiusM=1000,zeroKm=131},
  ["country:eritrea"]={radiusM=1000,zeroKm=476},
  ["country:estonia"]={radiusM=1000,zeroKm=183},
  ["country:eswatini"]={radiusM=1000,zeroKm=114},
  ["country:ethiopia"]={radiusM=1000,zeroKm=1035},
  ["country:falkland-is"]={radiusM=1000,zeroKm=136},
  ["country:fiji"]={radiusM=1000,zeroKm=200},
  ["country:finland"]={radiusM=1000,zeroKm=626},
  ["country:fr-s-antarctic-lands"]={radiusM=1000,zeroKm=92},
  ["country:france"]={radiusM=1000,zeroKm=2000},
  ["country:gabon"]={radiusM=1000,zeroKm=470},
  ["country:gambia"]={radiusM=1000,zeroKm=167},
  ["country:georgia"]={radiusM=1000,zeroKm=308},
  ["country:germany"]={radiusM=1000,zeroKm=530},
  ["country:ghana"]={radiusM=1000,zeroKm=427},
  ["country:greece"]={radiusM=1000,zeroKm=476},
  ["country:greenland"]={radiusM=1000,zeroKm=1635},
  ["country:guatemala"]={radiusM=1000,zeroKm=312},
  ["country:guinea"]={radiusM=1000,zeroKm=496},
  ["country:guinea-bissau"]={radiusM=1000,zeroKm=184},
  ["country:guyana"]={radiusM=1000,zeroKm=478},
  ["country:haiti"]={radiusM=1000,zeroKm=182},
  ["country:honduras"]={radiusM=1000,zeroKm=374},
  ["country:hungary"]={radiusM=1000,zeroKm=293},
  ["country:iceland"]={radiusM=1000,zeroKm=302},
  ["country:india"]={radiusM=1000,zeroKm=2000},
  ["country:indonesia"]={radiusM=1000,zeroKm=2000},
  ["country:iran"]={radiusM=1000,zeroKm=1210},
  ["country:iraq"]={radiusM=1000,zeroKm=646},
  ["country:ireland"]={radiusM=1000,zeroKm=233},
  ["country:israel"]={radiusM=1000,zeroKm=223},
  ["country:italy"]={radiusM=1000,zeroKm=757},
  ["country:jamaica"]={radiusM=1000,zeroKm=121},
  ["country:japan"]={radiusM=1000,zeroKm=1067},
  ["country:jordan"]={radiusM=1000,zeroKm=309},
  ["country:kazakhstan"]={radiusM=1000,zeroKm=1709},
  ["country:kenya"]={radiusM=1000,zeroKm=718},
  ["country:kosovo"]={radiusM=1000,zeroKm=106},
  ["country:kuwait"]={radiusM=1000,zeroKm=124},
  ["country:kyrgyzstan"]={radiusM=1000,zeroKm=503},
  ["country:laos"]={radiusM=1000,zeroKm=618},
  ["country:latvia"]={radiusM=1000,zeroKm=253},
  ["country:lebanon"]={radiusM=1000,zeroKm=110},
  ["country:lesotho"]={radiusM=1000,zeroKm=158},
  ["country:liberia"]={radiusM=1000,zeroKm=317},
  ["country:libya"]={radiusM=1000,zeroKm=1089},
  ["country:lithuania"]={radiusM=1000,zeroKm=223},
  ["country:luxembourg"]={radiusM=1000,zeroKm=42},
  ["country:macedonia"]={radiusM=1000,zeroKm=132},
  ["country:madagascar"]={radiusM=1000,zeroKm=844},
  ["country:malawi"]={radiusM=1000,zeroKm=453},
  ["country:malaysia"]={radiusM=1000,zeroKm=1113},
  ["country:mali"]={radiusM=1000,zeroKm=1199},
  ["country:mauritania"]={radiusM=1000,zeroKm=948},
  ["country:mexico"]={radiusM=1000,zeroKm=1834},
  ["country:moldova"]={radiusM=1000,zeroKm=210},
  ["country:mongolia"]={radiusM=1000,zeroKm=1335},
  ["country:montenegro"]={radiusM=1000,zeroKm=120},
  ["country:morocco"]={radiusM=1000,zeroKm=1109},
  ["country:mozambique"]={radiusM=1000,zeroKm=1069},
  ["country:myanmar"]={radiusM=1000,zeroKm=1123},
  ["country:n-cyprus"]={radiusM=1000,zeroKm=92},
  ["country:namibia"]={radiusM=1000,zeroKm=957},
  ["country:nepal"]={radiusM=1000,zeroKm=454},
  ["country:netherlands"]={radiusM=1000,zeroKm=198},
  ["country:new-caledonia"]={radiusM=1000,zeroKm=205},
  ["country:new-zealand"]={radiusM=1000,zeroKm=844},
  ["country:nicaragua"]={radiusM=1000,zeroKm=342},
  ["country:niger"]={radiusM=1000,zeroKm=1055},
  ["country:nigeria"]={radiusM=1000,zeroKm=843},
  ["country:north-korea"]={radiusM=1000,zeroKm=404},
  ["country:norway"]={radiusM=1000,zeroKm=1327},
  ["country:oman"]={radiusM=1000,zeroKm=675},
  ["country:pakistan"]={radiusM=1000,zeroKm=1101},
  ["country:palestine"]={radiusM=1000,zeroKm=72},
  ["country:panama"]={radiusM=1000,zeroKm=342},
  ["country:papua-new-guinea"]={radiusM=1000,zeroKm=945},
  ["country:paraguay"]={radiusM=1000,zeroKm=625},
  ["country:peru"]={radiusM=1000,zeroKm=1232},
  ["country:philippines"]={radiusM=1000,zeroKm=880},
  ["country:poland"]={radiusM=1000,zeroKm=470},
  ["country:portugal"]={radiusM=1000,zeroKm=331},
  ["country:puerto-rico"]={radiusM=1000,zeroKm=93},
  ["country:qatar"]={radiusM=1000,zeroKm=97},
  ["country:romania"]={radiusM=1000,zeroKm=442},
  ["country:russia"]={radiusM=1000,zeroKm=2000},
  ["country:rwanda"]={radiusM=1000,zeroKm=140},
  ["country:s-sudan"]={radiusM=1000,zeroKm=794},
  ["country:saudi-arabia"]={radiusM=1000,zeroKm=1377},
  ["country:senegal"]={radiusM=1000,zeroKm=407},
  ["country:serbia"]={radiusM=1000,zeroKm=274},
  ["country:sierra-leone"]={radiusM=1000,zeroKm=246},
  ["country:slovakia"]={radiusM=1000,zeroKm=232},
  ["country:slovenia"]={radiusM=1000,zeroKm=135},
  ["country:solomon-is"]={radiusM=1000,zeroKm=401},
  ["country:somalia"]={radiusM=1000,zeroKm=945},
  ["country:somaliland"]={radiusM=1000,zeroKm=400},
  ["country:south-africa"]={radiusM=1000,zeroKm=1070},
  ["country:south-korea"]={radiusM=1000,zeroKm=278},
  ["country:spain"]={radiusM=1000,zeroKm=684},
  ["country:sri-lanka"]={radiusM=1000,zeroKm=243},
  ["country:sudan"]={radiusM=1000,zeroKm=1167},
  ["country:suriname"]={radiusM=1000,zeroKm=326},
  ["country:sweden"]={radiusM=1000,zeroKm=830},
  ["country:switzerland"]={radiusM=1000,zeroKm=203},
  ["country:syria"]={radiusM=1000,zeroKm=408},
  ["country:taiwan"]={radiusM=1000,zeroKm=207},
  ["country:tajikistan"]={radiusM=1000,zeroKm=402},
  ["country:tanzania"]={radiusM=1000,zeroKm=852},
  ["country:thailand"]={radiusM=1000,zeroKm=931},
  ["country:timor-leste"]={radiusM=1000,zeroKm=144},
  ["country:togo"]={radiusM=1000,zeroKm=302},
  ["country:trinidad-and-tobago"]={radiusM=1000,zeroKm=75},
  ["country:tunisia"]={radiusM=1000,zeroKm=432},
  ["country:turkey"]={radiusM=1000,zeroKm=881},
  ["country:turkmenistan"]={radiusM=1000,zeroKm=734},
  ["country:uganda"]={radiusM=1000,zeroKm=438},
  ["country:ukraine"]={radiusM=1000,zeroKm=763},
  ["country:united-arab-emirates"]={radiusM=1000,zeroKm=314},
  ["country:united-kingdom"]={radiusM=1000,zeroKm=567},
  ["country:united-states-of-america"]={radiusM=1000,zeroKm=2000},
  ["country:uruguay"]={radiusM=1000,zeroKm=364},
  ["country:uzbekistan"]={radiusM=1000,zeroKm=852},
  ["country:vanuatu"]={radiusM=1000,zeroKm=128},
  ["country:venezuela"]={radiusM=1000,zeroKm=981},
  ["country:vietnam"]={radiusM=1000,zeroKm=905},
  ["country:w-sahara"]={radiusM=1000,zeroKm=563},
  ["country:yemen"]={radiusM=1000,zeroKm=665},
  ["country:zambia"]={radiusM=1000,zeroKm=828},
  ["country:zimbabwe"]={radiusM=1000,zeroKm=548},
  ["county:06001"]={radiusM=100,zeroKm=46},
  ["county:06003"]={radiusM=100,zeroKm=41},
  ["county:06005"]={radiusM=100,zeroKm=50},
  ["county:06007"]={radiusM=100,zeroKm=64},
  ["county:06009"]={radiusM=100,zeroKm=57},
  ["county:06011"]={radiusM=100,zeroKm=51},
  ["county:06013"]={radiusM=100,zeroKm=45},
  ["county:06015"]={radiusM=100,zeroKm=46},
  ["county:06017"]={radiusM=100,zeroKm=63},
  ["county:06019"]={radiusM=100,zeroKm=100},
  ["county:06021"]={radiusM=100,zeroKm=52},
  ["county:06023"]={radiusM=100,zeroKm=92},
  ["county:06025"]={radiusM=100,zeroKm=89},
  ["county:06027"]={radiusM=100,zeroKm=100},
  ["county:06029"]={radiusM=100,zeroKm=100},
  ["county:06031"]={radiusM=100,zeroKm=54},
  ["county:06033"]={radiusM=100,zeroKm=60},
  ["county:06035"]={radiusM=100,zeroKm=100},
  ["county:06037"]={radiusM=100,zeroKm=100},
  ["county:06039"]={radiusM=100,zeroKm=88},
  ["county:06041"]={radiusM=100,zeroKm=39},
  ["county:06043"]={radiusM=100,zeroKm=63},
  ["county:06045"]={radiusM=100,zeroKm=86},
  ["county:06047"]={radiusM=100,zeroKm=73},
  ["county:06049"]={radiusM=100,zeroKm=76},
  ["county:06051"]={radiusM=100,zeroKm=100},
  ["county:06053"]={radiusM=100,zeroKm=100},
  ["county:06055"]={radiusM=100,zeroKm=47},
  ["county:06057"]={radiusM=100,zeroKm=62},
  ["county:06059"]={radiusM=100,zeroKm=45},
  ["county:06061"]={radiusM=100,zeroKm=72},
  ["county:06063"]={radiusM=100,zeroKm=76},
  ["county:06065"]={radiusM=100,zeroKm=100},
  ["county:06067"]={radiusM=100,zeroKm=54},
  ["county:06069"]={radiusM=100,zeroKm=64},
  ["county:06071"]={radiusM=100,zeroKm=100},
  ["county:06073"]={radiusM=100,zeroKm=89},
  ["county:06075"]={radiusM=100,zeroKm=31},
  ["county:06077"]={radiusM=100,zeroKm=54},
  ["county:06079"]={radiusM=100,zeroKm=99},
  ["county:06081"]={radiusM=100,zeroKm=39},
  ["county:06083"]={radiusM=100,zeroKm=100},
  ["county:06085"]={radiusM=100,zeroKm=55},
  ["county:06087"]={radiusM=100,zeroKm=41},
  ["county:06089"]={radiusM=100,zeroKm=89},
  ["county:06091"]={radiusM=100,zeroKm=50},
  ["county:06093"]={radiusM=100,zeroKm=100},
  ["county:06095"]={radiusM=100,zeroKm=45},
  ["county:06097"]={radiusM=100,zeroKm=66},
  ["county:06099"]={radiusM=100,zeroKm=71},
  ["county:06101"]={radiusM=100,zeroKm=39},
  ["county:06103"]={radiusM=100,zeroKm=82},
  ["county:06105"]={radiusM=100,zeroKm=92},
  ["county:06107"]={radiusM=100,zeroKm=89},
  ["county:06109"]={radiusM=100,zeroKm=78},
  ["county:06111"]={radiusM=100,zeroKm=100},
  ["county:06113"]={radiusM=100,zeroKm=53},
  ["county:06115"]={radiusM=100,zeroKm=48},
  ["eu"]={radiusM=5000,zeroKm=3000},
  ["na"]={radiusM=5000,zeroKm=3000},
  ["oc"]={radiusM=5000,zeroKm=3000},
  ["province:ca-ab"]={radiusM=1000,zeroKm=612},
  ["province:ca-bc"]={radiusM=1000,zeroKm=813},
  ["province:ca-mb"]={radiusM=1000,zeroKm=442},
  ["province:ca-nb"]={radiusM=1000,zeroKm=160},
  ["province:ca-nl"]={radiusM=1000,zeroKm=328},
  ["province:ca-ns"]={radiusM=1000,zeroKm=165},
  ["province:ca-nt"]={radiusM=1000,zeroKm=651},
  ["province:ca-nu"]={radiusM=1000,zeroKm=583},
  ["province:ca-on"]={radiusM=1000,zeroKm=647},
  ["province:ca-pe"]={radiusM=1000,zeroKm=64},
  ["province:ca-qc"]={radiusM=1000,zeroKm=461},
  ["province:ca-sk"]={radiusM=1000,zeroKm=650},
  ["province:ca-yt"]={radiusM=1000,zeroKm=483},
  ["sa"]={radiusM=5000,zeroKm=3000},
  ["state:ak"]={radiusM=1000,zeroKm=1951},
  ["state:al"]={radiusM=1000,zeroKm=315},
  ["state:ar"]={radiusM=1000,zeroKm=299},
  ["state:az"]={radiusM=1000,zeroKm=412},
  ["state:ca"]={radiusM=1000,zeroKm=695},
  ["state:co"]={radiusM=1000,zeroKm=376},
  ["state:ct"]={radiusM=1000,zeroKm=100},
  ["state:dc"]={radiusM=1000,zeroKm=20},
  ["state:de"]={radiusM=1000,zeroKm=84},
  ["state:fl"]={radiusM=1000,zeroKm=518},
  ["state:ga"]={radiusM=1000,zeroKm=341},
  ["state:hi"]={radiusM=1000,zeroKm=1306},
  ["state:ia"]={radiusM=1000,zeroKm=320},
  ["state:id"]={radiusM=1000,zeroKm=458},
  ["state:il"]={radiusM=1000,zeroKm=352},
  ["state:in"]={radiusM=1000,zeroKm=262},
  ["state:ks"]={radiusM=1000,zeroKm=365},
  ["state:ky"]={radiusM=1000,zeroKm=365},
  ["state:la"]={radiusM=1000,zeroKm=337},
  ["state:ma"]={radiusM=1000,zeroKm=174},
  ["state:md"]={radiusM=1000,zeroKm=217},
  ["state:me"]={radiusM=1000,zeroKm=297},
  ["state:mi"]={radiusM=1000,zeroKm=479},
  ["state:mn"]={radiusM=1000,zeroKm=441},
  ["state:mo"]={radiusM=1000,zeroKm=388},
  ["state:ms"]={radiusM=1000,zeroKm=316},
  ["state:mt"]={radiusM=1000,zeroKm=525},
  ["state:nc"]={radiusM=1000,zeroKm=430},
  ["state:nd"]={radiusM=1000,zeroKm=329},
  ["state:ne"]={radiusM=1000,zeroKm=400},
  ["state:nh"]={radiusM=1000,zeroKm=165},
  ["state:nj"]={radiusM=1000,zeroKm=152},
  ["state:nm"]={radiusM=1000,zeroKm=420},
  ["state:nv"]={radiusM=1000,zeroKm=468},
  ["state:ny"]={radiusM=1000,zeroKm=409},
  ["state:oh"]={radiusM=1000,zeroKm=270},
  ["state:ok"]={radiusM=1000,zeroKm=432},
  ["state:or"]={radiusM=1000,zeroKm=401},
  ["state:pa"]={radiusM=1000,zeroKm=283},
  ["state:ri"]={radiusM=1000,zeroKm=57},
  ["state:sc"]={radiusM=1000,zeroKm=284},
  ["state:sd"]={radiusM=1000,zeroKm=359},
  ["state:tn"]={radiusM=1000,zeroKm=402},
  ["state:tx"]={radiusM=1000,zeroKm=860},
  ["state:ut"]={radiusM=1000,zeroKm=351},
  ["state:va"]={radiusM=1000,zeroKm=403},
  ["state:vt"]={radiusM=1000,zeroKm=150},
  ["state:wa"]={radiusM=1000,zeroKm=352},
  ["state:wi"]={radiusM=1000,zeroKm=350},
  ["state:wv"]={radiusM=1000,zeroKm=286},
  ["state:wy"]={radiusM=1000,zeroKm=362},
  ["uk:england"]={radiusM=1000,zeroKm=313},
  ["uk:northern-ireland"]={radiusM=1000,zeroKm=81},
  ["uk:scotland"]={radiusM=1000,zeroKm=234},
  ["uk:wales"]={radiusM=1000,zeroKm=114},
  ["world"]={radiusM=10000,zeroKm=4000},
}
-- END REGIONAL SCORING
function M.scoringForRegion(region)
  local v=M.scoringByRegion[region] or M.scoringByRegion.world
  return v.radiusM,v.zeroKm
end
local SLOW_LOAD_NOTICE = 180
local MAX_REPLACEMENTS, RETRY_DELAY = 3, 3
local retries, retryAt, failedIndices, anchorBefore, pendingSeen = 0,0,{},nil,false
-- Static catalog generated by tools/import_roads.py from validated collector geometry.
-- No approximate anchors are permitted here. Empty until a verified build is made.
local pool = {
-- BEGIN VERIFIED ROADS
-- END VERIFIED ROADS
}
local phase, round, total, results, deck, target, origin, last, wait, driven, elapsed, errorText
local hiddenBar, oldBar, pendingKind, lastVehicle
local config, pin, attempt, previousIndex = nil,nil,0,nil
local startupGate=false
local sessionActive=false
local pauseOwner,warmupAt=nil,nil
local physicsReleased=false
local function releaseLoadPause()
  if pauseOwner then pcall(pauseOwner.popPauseRequest,"beamGuessrRoundLoad"); pauseOwner=nil end
end
local function pauseForLoad()
  warmupAt=nil
  local a=rawget(_G,"simTimeAuthority")
  if not pauseOwner and a and a.pushPauseRequest and a.popPauseRequest then
    local ok=pcall(a.pushPauseRequest,"beamGuessrRoundLoad");if ok then pauseOwner=a end
  end
end
local function resetWarmup()
  warmupAt=nil -- Never re-freeze physics after the destination has begun settling.
end
local pendingSeed, activeSeed
local playedTargets = {}
local function sameConfig(a,b,ignoreCache)
  for k,v in pairs(a) do if not (ignoreCache and (k=='cacheMode' or k=='cacheRadius' or k=='cacheDelay')) and b[k]~=v then return false end end
  return true
end
local drivingLimitReached=false
local awaitingBegin,beginConfirmed=false,false
local cacheStatus
local lobbyActive,lobbySince=false,0
local heldVehicle, lastHold, stablePose = nil,-100,nil
local regions={world=true,na=true,sa=true,eu=true,af=true,as=true,oc=true}
local regionCounts={world=#pool,na=0,sa=0,eu=0,af=0,as=0,oc=0}
local countryNames={}
-- Country tags are baked from geographic boundaries at package time.
for _,p in ipairs(pool) do
  regionCounts[p[3]]=(regionCounts[p[3]] or 0)+1
  if p[4] and p[4]~='' then
    regions[p[4]]=true; regionCounts[p[4]]=(regionCounts[p[4]] or 0)+1
    local option=countryNames[p[4]] or {id=p[4],name=p[5]}
    option.continents=option.continents or {}; option.continents[p[3]]=true
    if p[3]=='eu' or p[4]=='country:cyprus' or p[4]=='country:n-cyprus' or p[4]=='country:turkey' then option.europe=true end
    if p[4]=='country:n-cyprus' then option.name='Northern Cyprus (catalog area)' end
    if p[4]=='country:united-states-of-america' then option.name='America (USA)' end
    countryNames[p[4]]=option
  end
  if p[6] and p[6]~='' then
    regions[p[6]]=true;regionCounts[p[6]]=(regionCounts[p[6]] or 0)+1
    countryNames[p[6]]={id=p[6],name=p[7],state=true}
  end
  if p[8] and p[8]~="" then
    regions[p[8]]=true;regionCounts[p[8]]=(regionCounts[p[8]] or 0)+1
    countryNames[p[8]]={id=p[8],name=p[9],parent=p[10],kind=p[11],experimental=p[12]==true}
  end
end
local function matches(i,region)
  local p=pool[i]; return region=='world' or p[3]==region or p[4]==region or p[6]==region or p[8]==region
end
local countryOptions={}
for _,option in pairs(countryNames) do
  if (regionCounts[option.id] or 0)<75 then option.experimental=true end
  countryOptions[#countryOptions+1]=option
end
table.sort(countryOptions,function(a,b)return a.name<b.name end)
local function configure(seconds,rounds,region,rangeKm,labels,skip,freecam,notes,roads,roadOnly,guessTarget,splash,resets,cacheMode,cacheRadius,cacheDelay,lightMap,confirmStart,firstPerson,home,homePause)
  local times={[0]=true,[120]=true,[300]=true,[600]=true,[900]=true,[1200]=true,[1500]=true}
  local counts={[1]=true,[3]=true,[5]=true,[10]=true}
  local ranges={[0]=true,[1]=true,[2]=true,[3]=true,[5]=true,[8]=true,[10]=true,[15]=true,[17]=true,[25]=true,[11.4]=true,[22.8]=true,[34.2]=true,[57]=true,[33]=true,[50]=true,[100]=true,[250]=true,[500]=true}
  return {seconds=times[seconds] and seconds or 900,rounds=counts[rounds] and rounds or 5,
    region=roadOnly~=false and type(region)=='string' and region or 'world',rangeKm=ranges[rangeKm] and rangeKm or 0,
    labels=labels~=false,skip=skip~=false,freecam=freecam==true and firstPerson~=true,firstPerson=firstPerson==true,notes=notes~=false,roads=roads~=false,roadOnly=roadOnly~=false,guessTarget=guessTarget=='current' and 'current' or 'start',splash=splash~=false,resets=resets~=false,home=resets~=false and home~=false,
    cacheMode=cacheMode=='world' and 'world' or cacheMode=='data' and 'data' or 'off',
    cacheRadius=({[1]=true,[2]=true,[3]=true,[5]=true})[cacheRadius] and cacheRadius or 1,
    cacheDelay=({[0]=true,[5]=true,[15]=true,[30]=true})[cacheDelay] and cacheDelay or 0,lightMap=lightMap==true,confirmStart=confirmStart==true,homePause=resets~=false and home~=false and homePause==true}
end
local function poolCount()
  return regionCounts[config.region] or 0
end
local LATE_SECONDS, REQUIRED_SAMPLES = 15, 3
local loadChecks, lastSample, farfieldModule, farfieldTried = {}, -100, nil, false
local settle, observedBusy, completionSeen, lastReady, lastProgress, arrival = 0,false,false,nil,0,nil
local clock, debugLines, debugSequence = 0,{},0
local function trace(level, message)
  debugSequence=debugSequence+1
  local line=string.format('%04d +%08.2fs [%s] %s | phase=%s round=%s',debugSequence,clock,level,message,tostring(phase),tostring(round))
  debugLines[#debugLines+1]=line
  if #debugLines>250 then table.remove(debugLines,1) end
  if log then log(level=='ERROR' and 'E' or (level=='WARN' and 'W' or 'I'),'BeamGuessr',line) end
end
-- Readiness-gate profiler. Real update time, not CPU time or separate Earth worker timings.
-- No coordinates during play. Completed game seed is exposed only in the debug report.
local profiler={history={},serial=0,cache=nil,loadingDebug=false,loadingDebugMode='off',releaseMode='traffic',customReleaseMask=8}
-- Temporary mixer mute for between-round transitions; never write audio preferences.
function profiler.muteRoundAudio()
  if profiler.roundAudio then return end
  local engine=rawget(_G,'Engine');local audio=engine and engine.Audio
  if not audio or type(audio.setChannelVolume)~='function' then return end
  local volume
  if type(audio.getChannelVolume)=='function' then
    local ok,value=pcall(audio.getChannelVolume,'AudioChannelMaster');if ok then volume=tonumber(value) end
  end
  if volume==nil then
    local settings=rawget(_G,'settings')
    if settings and type(settings.getValue)=='function' then local ok,value=pcall(settings.getValue,'AudioMasterVol');if ok then volume=tonumber(value) end end
  end
  if not volume or volume~=volume or volume<0 or volume>1 then return end
  local ok,result=pcall(audio.setChannelVolume,'AudioChannelMaster',0)
  if ok and result~=false then profiler.roundAudio={audio=audio,volume=volume} end
end
function profiler.restoreRoundAudio()
  local saved=profiler.roundAudio;if not saved then return end
  profiler.roundAudio=nil
  pcall(saved.audio.setChannelVolume,'AudioChannelMaster',saved.volume)
end
-- Sample the shared GE Lua heap without forcing garbage collection. This is not process RAM.
function profiler.sampleResources(p)
  local ok,kb=pcall(collectgarbage,'count')
  if not ok or type(kb)~='number' or kb<0 then return end
  local r=p.resources or {samples=0};p.resources=r
  local mb=kb/1024
  if r.samples==0 then r.firstMiB=mb end
  r.samples=r.samples+1;r.lastMiB=mb;r.peakMiB=math.max(r.peakMiB or 0,mb)
  r.minMiB=math.min(r.minMiB or mb,mb);r.lastAt=p.seconds
end
function profiler.effectiveRelease()
  -- Existing benchmark suites keep their original comparison gate.
  if (profiler.benchmark and profiler.benchmark.active) or (profiler.suite and profiler.suite.active) then return 'full' end
  return profiler.releaseMode
end
function profiler.start(kind,number,token,prior)
  profiler.serial=profiler.serial+1
  local p={id=profiler.serial,kind=kind,round=number,attempt=token,seconds=0,stages={},stage='Waiting for Earth',outcome='Loading',peakQueued=0,peakGroups=0,peakTransitions=0}
  if prior then
    p.seconds=prior.seconds or 0
    for _,v in ipairs(prior.stages or {}) do p.stages[#p.stages+1]={name=v.name,seconds=v.seconds} end
    p.launcherSeconds=p.seconds
  end
  profiler.wallStarted=prior and prior.wallStarted or os.time()
  p.startedUnix=profiler.wallStarted;p.releaseMode=profiler.effectiveRelease();p.customReleaseMask=profiler.customReleaseMask;profiler.postRelease=nil
  profiler.active=p;profiler.sampleResources(p)
end
function profiler.advance(dt)
  local p=profiler.active;if not p then return end
  p.seconds=p.seconds+dt
  if not p.resources or p.seconds-(p.resources.lastAt or 0)>=2 then profiler.sampleResources(p) end
  p.maxUpdateMs=math.max(p.maxUpdateMs or 0,dt*1000)
  if dt>=.1 then p.updatesOver100ms=(p.updatesOver100ms or 0)+1 end
  for _,v in ipairs(p.stages) do if v.name==p.stage then v.seconds=v.seconds+dt;return end end
  p.stages[#p.stages+1]={name=p.stage,seconds=dt}
end
function profiler.observe(stage,checks)
  local p=profiler.active;if not p then return end
  p.stage=stage or 'Waiting for readiness'
  checks=checks or {}
  p.peakQueued=math.max(p.peakQueued,tonumber(checks.queued) or 0)
  p.peakGroups=math.max(p.peakGroups,tonumber(checks.groups) or 0)
  p.peakTransitions=math.max(p.peakTransitions,tonumber(checks.transitions) or 0)
  p.lastChecks={}
  for _,k in ipairs({'destinationReady','terrainReady','streaming','farDone','queued','groups','transitions','nearExact','underLevel','exactLevel','groundAvailable','ground','rebasing','stopped','warmupRemaining','earth','vehicle','done','localDetail','navReady','trafficNearby','navAvailable','trafficAvailable','releaseCheckpointReady','localExact','fullReady','releaseFallback','trafficLocalFallback','earthReady'}) do
    local v=checks[k];if type(v)=='boolean' or type(v)=='number' then p.lastChecks[k]=v end
  end
  p.signals=p.signals or {};p.wallSignals=p.wallSignals or {}
  local function mark(k,yes) if yes and p.signals[k]==nil then p.signals[k]=p.seconds;p.wallSignals[k]=math.max(0,os.time()-profiler.wallStarted) end end
  mark('earthReady',checks.earthReady==true)
  mark('destination',checks.destinationReady==true)
  mark('localDetail',checks.nearExact==true and checks.exactLevel~=nil)
  mark('collision',checks.groundAvailable==true and checks.ground==true)
  mark('streamingDone',checks.terrainReady==true)
  mark('navigation',checks.navReady==true)
  mark('nearbyTraffic',checks.trafficNearby==true)
  mark('distantTerrain',checks.farDone==true)
  mark('releaseCheckpoint',checks.releaseCheckpointReady==true)
  mark('vehicleStopped',checks.destinationReady==true and checks.stopped==true)
end
function profiler.live()
  local p=profiler.active;if not p then return nil end
  return {releaseMode=p.releaseMode,seconds=p.seconds,wallSeconds=math.max(0,os.time()-profiler.wallStarted),wallSignals=p.wallSignals,localCandidateWallAt=p.localCandidateWallAt,localCandidateQueued=p.localCandidateQueued,localCandidateGroups=p.localCandidateGroups,stage=p.stage,stages=p.stages,resources=p.resources,signals=p.signals,
    peakQueued=p.peakQueued,peakGroups=p.peakGroups,peakTransitions=p.peakTransitions,
    maxUpdateMs=p.maxUpdateMs,updatesOver100ms=p.updatesOver100ms,localCandidateAt=p.localCandidateAt,
    cache=profiler.liveCache and profiler.liveCache() or nil}
end
function profiler.finish(outcome)
  local p=profiler.active;if not p then return end
  p.endedUnix=os.time();p.wallSeconds=math.max(0,p.endedUnix-profiler.wallStarted)
  profiler.sampleResources(p)
  p.outcome=outcome;profiler.active=nil
  profiler.history[#profiler.history+1]=p
  if #profiler.history>30 then table.remove(profiler.history,1) end
  trace('INFO',string.format('Load profile: %s %d / %s / %.2fs',p.kind,p.round or 0,outcome,p.seconds))
  for _,v in ipairs(p.stages) do trace('INFO',string.format('Load gate: %s %.2fs',v.name,v.seconds)) end
end
local function probe(a,name,...)
  if not a or type(a[name])~='function' then return nil end
  local ok,x,y=pcall(a[name],...)
  if not ok then trace('ERROR','API '..name..' raised: '..tostring(x)); return nil end
  return x,y
end
local function api()
  local a = rawget(_G, 'beamngEarth_api')
  if a and probe(a,'version') == 1 then return a end
end
local cameraFilter
local function unlockCamera()
  if cameraFilter then pcall(cameraFilter.addAction,0,'beamGuessrCameraBlocked',false);cameraFilter=nil end
end
local function lockCamera()
  if not config.firstPerson then unlockCamera();return end
  local f=rawget(_G,'core_input_actionFilter');if not f or f==cameraFilter or not f.setGroup or not f.addAction then return end
  unlockCamera()
  local actions={'switch_camera_next','switch_camera_prev','toggleCamera','look_back'}
  for n=1,10 do actions[#actions+1]='camera_'..n end
  local ok=pcall(function() f.setGroup('beamGuessrCameraBlocked',actions);f.addAction(0,'beamGuessrCameraBlocked',true) end)
  if ok then cameraFilter=f end
end
local cameraWarned=false
local function restrictCamera(p,force)
  if config.firstPerson then
    lockCamera()
    local cc=rawget(_G,'core_camera'); local b=rawget(_G,'be')
    local id; if b then local ok,v=pcall(function() return b:getPlayerVehicleID(0) end);if ok then id=v end end
    local name=id and probe(cc,'getDriverCameraNameById',id) or 'driver'
    local active=probe(cc,'getActiveCamName',0)
    if active~=name or (p and p.camera==true) then probe(cc,'setByName',0,name,false);return false end
    return true
  end
  if config.freecam and not force then return true end
  local c=rawget(_G,'commands'); local cc=rawget(_G,'core_camera')
  local active=probe(c,'isFreeCamera')
  if active==nil then
    local name=probe(cc,'getActiveCamName')
    if type(name)=='string' then active=name=='free' end
  end
  if active==true or (p and p.camera==true) then
    if c and type(c.setGameCamera)=='function' then probe(c,'setGameCamera')
    elseif cc and type(cc.setByName)=='function' then probe(cc,'setByName',0,'orbit') end
    if not cameraWarned then trace('WARN','Freecam blocked; returned to vehicle camera'); cameraWarned=true end
    return false
  end
  if active==nil and not cameraWarned then trace('WARN','Freecam detection unavailable on this game build'); cameraWarned=true end
  return true
end
-- Use the stock vehicle controller transmission lock, not a global physics pause.
local function playerVehicle()
  local b=rawget(_G,'be')
  if b then local ok,v=pcall(function() return b:getPlayerVehicle(0) end); if ok then return v end end
end
-- Walking mode can make the player vehicle a pedestrian proxy. Remember the
-- last occupied real vehicle by ID; never teleport or reset the proxy.
function profiler.isWalkingVehicle(v)
  local walk=rawget(_G,'gameplay_walk')
  if walk and probe(walk,'isWalking')==true and v==playerVehicle() then return true end
  if v then
    local ok,name=pcall(function() return v:getJBeamFilename() end)
    if ok and type(name)=='string' then
      name=name:lower();return name=='unicycle' or name=='walking' or name=='playercharacter'
    end
  end
  return false
end
function profiler.rememberVehicle(v)
  if not v or profiler.isWalkingVehicle(v) then return end
  local ok,id=pcall(function() return v:getID() end)
  if ok and type(id)=='number' and id>=0 then profiler.lastCarId=id end
end
function profiler.ensureRoundVehicle()
  local v=playerVehicle()
  if v and not profiler.isWalkingVehicle(v) then profiler.rememberVehicle(v);return true end
  local b=rawget(_G,'be');local id=profiler.lastCarId
  if b and id then
    local ok,car=pcall(function() return b:getObjectByID(id) end)
    if ok and car and not profiler.isWalkingVehicle(car) then
      pcall(function() b:enterVehicle(0,car) end)
      local current=playerVehicle();local got,activeId=pcall(function() return current:getID() end)
      if got and activeId==id and not profiler.isWalkingVehicle(current) then
        trace('INFO','Re-entered previous vehicle before teleport');return true
      end
    end
  end
  return false
end
-- Capture the car even if the player exits and requests a transition in one frame.
function M.onVehicleSwitched(oldId,newId,player)
  if player~=nil and player~=0 then return end
  local v=playerVehicle()
  if v and not profiler.isWalkingVehicle(v) then profiler.rememberVehicle(v);return end
  local b=rawget(_G,'be')
  if b and type(oldId)=='number' then local ok,car=pcall(function() return b:getObjectByID(oldId) end);if ok then profiler.rememberVehicle(car) end end
end
-- Reset the existing vehicle before teleporting, never during timed driving.
local function resetRoundVehicle()
  local v=playerVehicle()
  if not v or profiler.isWalkingVehicle(v) then return false,'Enter a vehicle before teleporting' end
  local ok,result=pcall(function() return v:reset() end)
  if not ok or result==false then return false,tostring(result) end
  trace('INFO','Round vehicle reset requested')
  return true
end
local function setHold(v,enabled)
  if not v then return false end
  local ok=pcall(function() v:queueLuaCommand('if controller and controller.setFreeze then controller.setFreeze('..(enabled and '1' or '0')..') end') end)
  return ok
end
local function releaseHold()
  if heldVehicle then setHold(heldVehicle,false); trace('INFO','Loading vehicle lock released') end
  heldVehicle,lastHold=nil,-100
end
local function holdVehicle()
  local v=playerVehicle()
  if v~=heldVehicle then releaseHold() end
  if not v then return false end
  if not heldVehicle or clock-lastHold>=.5 then
    if not setHold(v,true) then return false end
    if not heldVehicle then trace('INFO','Loading vehicle lock requested') end
    heldVehicle,lastHold=v,clock
  end
  return true
end
-- Earth uses these same internal streaming metrics in its visual benchmark.
-- Read only; the public API has no complete scenery readiness signal.
local function streamingStatus()
  local core=rawget(_G,'beamngEarth_core')
  local f=rawget(_G,'beamngEarth_farfield') or (core and core.farfield)
  if not f then
    if not farfieldTried then
      farfieldTried=true
      local ok,m=pcall(require,'beamngEarth/farfield'); if ok then farfieldModule=m end
    end
    f=farfieldModule
  end
  local st=probe(f,'stats')
  if type(st)~='table' or st.done==nil or type(st.queued)~='number' then return nil end
  return st
end
local function groundCheck(p,spawnOnly)
  -- Collision raycasts at several nearby points; no need to wait for distant scenery.
  local ray,vec=rawget(_G,'castRayStatic'),rawget(_G,'vec3')
  if type(ray)~='function' or type(vec)~='function' or type(p.x)~='number' or type(p.y)~='number' or type(p.z)~='number' then return nil end
  local ok,result=pcall(function()
    for _,o in ipairs(spawnOnly and {{0,0}} or {{0,0},{30,0},{-30,0},{0,30},{0,-30}}) do
      local hit=ray(vec(p.x+o[1],p.y+o[2],p.z+150),vec(0,0,-1),400)
      if type(hit)~='number' or hit~=hit or hit<0 or hit>=399.9 then return false end
      if o[1]==0 and o[2]==0 and math.abs(hit-150)>12 then return false end
    end
    return true
  end)
  if ok then return result end
end
-- Read-only, best-effort BeamNG navigation/traffic observations. Missing APIs are unknown.
-- A nearby map edge or spawned traffic is evidence, not a guarantee of safe roads.
function profiler.roadEvidence(p)
  local m=rawget(_G,'map');local vec=rawget(_G,'vec3')
  if not m or type(m.getMap)~='function' or type(m.findClosestRoad)~='function' or type(vec)~='function' or type(p.x)~='number' or type(p.y)~='number' or type(p.z)~='number' then return nil end
  local ok,result=pcall(function()
    local graph=m.getMap();local nodes=graph and graph.nodes
    if type(nodes)~='table' then return nil end
    local a,b=m.findClosestRoad(vec(p.x,p.y,p.z))
    if not a or not b or a==b then return false end
    local n1,n2=nodes[a],nodes[b];if not n1 or not n2 or not n1.pos or not n2.pos then return false end
    local u,v=n1.pos,n2.pos;local dx,dy,dz=v.x-u.x,v.y-u.y,v.z-u.z
    local length=dx*dx+dy*dy+dz*dz;if length<=0 then return false end
    local t=math.max(0,math.min(1,((p.x-u.x)*dx+(p.y-u.y)*dy+(p.z-u.z)*dz)/length))
    return (p.x-u.x-t*dx)^2+(p.y-u.y-t*dy)^2+(p.z-u.z-t*dz)^2<=60^2
  end)
  if ok then return result end
end
function profiler.trafficEvidence(p)
  local traffic=rawget(_G,'gameplay_traffic');local engine=rawget(_G,'be')
  if not engine or type(p.x)~='number' or type(p.y)~='number' or type(p.z)~='number' then return nil end
  local player=playerVehicle()
  local function nearby(v,id)
    if not v or v==player then return false end
    if player and type(player.getId)=='function' and id==player:getId() then return false end
    if id and type(engine.getObjectActive)=='function' and not engine:getObjectActive(id) then return false end
    local q=v:getPosition();return q and (q.x-p.x)^2+(q.y-p.y)^2+(q.z-p.z)^2<=250^2
  end
  local observed=false
  if traffic and type(traffic.getTrafficList)=='function' then
    local ok,result=pcall(function()
      local ids=traffic.getTrafficList();if type(ids)~='table' then return nil end
      for _,id in pairs(ids) do
        if type(id)=='number' and nearby(engine:getObjectByID(id),id) then return true end
      end
      return false
    end)
    if ok and result==true then return true end
    observed=ok and result~=nil
  end
  local all=rawget(_G,'getAllVehiclesByType')
  if type(all)=='function' then
    local ok,result=pcall(function()
      for _,v in pairs(all()) do
        local parked=v.isParked;local moving=v.isTraffic
        if (parked==true or tonumber(parked)==1 or moving==true or tonumber(moving)==1) and nearby(v,v:getId()) then return true end
      end
      return false
    end)
    if ok and result==true then return true end
    observed=observed or (ok and result~=nil)
  end
  if observed then return false end
end
local function assessLoad(a,p)
  local profile=profiler.active
  local mode=profile and profile.releaseMode or profiler.effectiveRelease()
  local st=streamingStatus(); local ground=groundCheck(p,mode=='traffic' or mode=='custom')
  local speed=tonumber(p.speed)
  local stopped=speed~=nil and math.abs(speed)<.5
  local rebasing=probe(a,'rebasing')==true
  local exact=st and (st.exactLevel==nil or (st.underLevel==st.exactLevel and not st.underOld))
  local drained=st and st.done==true and st.queued==0 and (tonumber(st.groups) or 0)==0 and (tonumber(st.transitions) or 0)==0
  loadChecks={stage='Waiting for scenery',destinationReady=true,terrainReady=drained==true and exact==true,streaming=st~=nil,farDone=st and st.done or false,queued=st and st.queued,groups=st and st.groups,transitions=st and st.transitions,nearExact=exact==true,underLevel=st and st.underLevel,exactLevel=st and st.exactLevel,underOld=st and st.underOld,ground=ground==true,groundAvailable=ground~=nil,stopped=stopped,rebasing=rebasing}
  local localExact=st and st.exactLevel~=nil and exact==true
  local fullReady=probe(a,'ready')==true and (st and drained and exact or (not st and ground==true))
  loadChecks.earthReady=probe(a,'ready')==true
  local nav,traffic=profiler.roadEvidence(p),profiler.trafficEvidence(p)
  local early=ground==true and (mode=='collision' or (mode=='traffic' and traffic==true) or (localExact and (mode=='local' or (mode=='navigation' and nav==true) or (mode=='distant' and st.done==true))))
  if mode=='custom' then
    local mask=profile and profile.customReleaseMask or profiler.customReleaseMask
    local evidence={groundCheck(p)==true,localExact==true,nav==true,traffic==true,st~=nil and st.done==true,drained==true,loadChecks.earthReady}
    local names={'surrounding collision','local terrain detail','road network','traffic','distant terrain','streaming queues','Earth readiness'}
    local missing={};for i=1,7 do if math.floor(mask/2^(i-1))%2==1 and not evidence[i] then missing[#missing+1]=names[i] end end
    early=ground==true and #missing==0
    loadChecks.customReleaseMask=mask;loadChecks.customMissing=missing
    -- Strict conjunction: full readiness must not silently bypass selected checks.
  end
  -- Missing traffic must not hold a usable local spawn, even on roads without an AI network.
  -- Require exact local terrain and surrounding collision; retain all teleport/stability gates.
  local trafficLocal=mode=='traffic' and traffic~=true and localExact==true and ground==true and groundCheck(p)==true
  if trafficLocal then early=true end
  -- Keep the full fallback conservative when traffic has not appeared.
  if mode=='traffic' and not early and fullReady then
    local surrounding=groundCheck(p)
    if surrounding==false or (not st and surrounding~=true) then fullReady=false end
  end
  loadChecks.releaseMode=mode;loadChecks.localExact=localExact==true;loadChecks.fullReady=fullReady==true
  loadChecks.navAvailable=nav~=nil;loadChecks.navReady=nav==true;loadChecks.trafficAvailable=traffic~=nil;loadChecks.trafficNearby=traffic==true
  loadChecks.releaseCheckpointReady=not rebasing and (early==true or (mode~='custom' and fullReady==true))
  loadChecks.trafficLocalFallback=trafficLocal==true
  loadChecks.releaseFallback=mode~='full' and mode~='custom' and fullReady==true and not early
  if profile and not rebasing and ground==true and st and st.exactLevel~=nil and exact==true then
    if profile.localCandidateAt==nil and (mode~='traffic' or groundCheck(p)==true) then
      profile.localCandidateAt=profile.seconds;profile.localCandidateWallAt=math.max(0,os.time()-profiler.wallStarted)
      profile.localCandidateQueued=st.queued;profile.localCandidateGroups=st.groups
    end
  end
  -- If the internal stats are unavailable, public ready + local collision is the fallback.
  if rebasing then loadChecks.stage='Waiting for vehicle / origin'; return false end
  local holdUntilRelease=round>1 and pendingKind~="home" and pauseOwner~=nil
  if not holdUntilRelease and (mode=='traffic' or mode=='custom') and ground==true and pauseOwner then releaseLoadPause();physicsReleased=true;loadChecks.stage='Resuming physics for traffic';return false end
  if not loadChecks.releaseCheckpointReady then
    if mode=='custom' then loadChecks.stage=ground~=true and 'Waiting for spawn collision' or ('Waiting for '..table.concat(loadChecks.customMissing,', '))
    elseif mode=='collision' and ground~=true then loadChecks.stage='Waiting for nearby collision'
    elseif mode=='traffic' then loadChecks.stage=ground~=true and 'Waiting for spawn collision' or 'Preparing spawn location'
    elseif mode~='full' and not localExact then loadChecks.stage='Refining local terrain'
    elseif mode=='navigation' and nav~=true then loadChecks.stage='Waiting for nearby navigation roads'
    elseif mode=='distant' then loadChecks.stage='Streaming distant terrain' end
    return false
  end
  -- Resume as soon as local terrain is ready. Collision/height and velocity may depend on physics.
  -- Without streaming metrics require the local collision fallback before resuming.
  if not st and ground~=true then loadChecks.stage=ground==false and 'Waiting for nearby collision' or 'No scenery readiness signal';return false end
  if holdUntilRelease then
    if ground==false then loadChecks.stage='Waiting for nearby collision';return false end
    -- Velocity can be stale while simulation is paused. The destination and
    -- collision checks above plus repeated stable pose samples gate release.
    loadChecks.stage='Confirming stable spawn';return true
  end
  if pauseOwner then releaseLoadPause();physicsReleased=true;loadChecks.stage='Resuming physics for vehicle settling';return false end
  if ground==false then loadChecks.stage='Waiting for nearby collision'; return false end
  if not stopped and not (pendingKind=='home' and not config.homePause) then loadChecks.stage='Waiting for vehicle to stop';return false end
  loadChecks.stage='Confirming stable spawn'; return true
end
local function finite(n) return type(n)=='number' and n==n and math.abs(n)<math.huge end
local function valid(lat, lon) return finite(lat) and finite(lon) and math.abs(lat)<=90 and math.abs(lon)<=180 end
local function distance(a,b,c,d)
  local p,q=math.rad(a),math.rad(c)
  local u,v=math.rad(c-a),math.rad(d-b)
  local h=math.sin(u/2)^2+math.cos(p)*math.cos(q)*math.sin(v/2)^2
  return 12742*math.asin(math.sqrt(math.max(0,math.min(1,h))))
end
-- Full credit within 1 km; outside that radius never round back to a perfect score.
-- Region-scaled power decay; never round up to perfect outside the radius.
local function score(km,region)
  local radiusM,z=M.scoringForRegion(region or 'world');local r=radiusM/1000
  if km <= r then return 5000 end
  if km >= z then return 0 end
  local exponent = math.log(0.2)/math.log(2400/3999)
  return math.min(4999,math.floor(5000*((z-km)/(z-r))^exponent+0.5))
end
local function hideBar()
  if hiddenBar then return end
  local c=rawget(_G,'beamngEarth_core')
  local b=c and c.statusbar
  if b and type(b.enabled)=='boolean' then hiddenBar,oldBar=b,b.enabled; b.enabled=false end
end
local function restoreBar()
  if hiddenBar then hiddenBar.enabled=oldBar end
  hiddenBar,oldBar=nil,nil
end
local function coreState()
  local st=probe(rawget(_G,"beamngEarth_core"),"_state")
  return type(st)=="table" and st or nil
end
local function lengthUnits()
  local st=rawget(_G,"settings")
  if st and type(st.getValue)=="function" then
    local ok,v=pcall(st.getValue,"uiUnitLength")
    if ok and v=="imperial" then return "imperial" end
  end
  return "metric"
end
local function lobbyReady(a)
  if not a or probe(a,"inWorld")~=true or probe(a,"ready")~=true or not playerVehicle() then return false end
  local gs=rawget(_G,"core_gamestate")
  if probe(gs,"loading")==true then return false end
  if probe(a,'rebasing')==true then return false end
  local st=streamingStatus()
  if st then
    return st.done==true and st.queued==0 and (tonumber(st.groups) or 0)==0 and (tonumber(st.transitions) or 0)==0 and (st.exactLevel==nil or (st.underLevel==st.exactLevel and not st.underOld))
  end
  local p=probe(a,'pose')
  return type(p)=='table' and groundCheck(p)==true
end
-- Configuration does not require a completed welcome scene. The first teleport
-- still needs the public API ready and no outstanding teleport/rebase/fault.
function profiler.lobbyStartReady(a)
  if profiler.lobbyHandoffPending then return false end
  if not a or probe(a,'inWorld')~=true or probe(a,'ready')~=true or probe(a,'connected')==false or not playerVehicle() then return false end
  if probe(rawget(_G,'core_gamestate'),'loading')==true or probe(a,'rebasing')==true then return false end
  local st=coreState()
  return not (st and (st.pending or st.teleportRetry or st.rebasing or st.loadingFault))
end
local function lobbyStatus(a)
  local st=streamingStatus()
  return {world=a~=nil and probe(a,'inWorld')==true,earth=a~=nil and probe(a,'ready')==true,vehicle=playerVehicle()~=nil,startReady=profiler.lobbyStartReady(a),
    streaming=st~=nil,done=st and st.done==true,queued=st and st.queued,
    groups=st and st.groups,transitions=st and st.transitions,
    localDetail=st and (st.exactLevel==nil or (st.underLevel==st.exactLevel and not st.underOld))}
end
local function publish()
  local a=api()
  local totalElapsed=0; for _,r in ipairs(results) do totalElapsed=totalElapsed+(r.elapsed or 0) end
  local payload={units=lengthUnits(),phase=phase,round=round,total=total,totalElapsed=totalElapsed,rounds=config.rounds,results=results,config=config,attempt=attempt,pin=pin,
    remaining=config.seconds>0 and math.max(0,config.seconds-elapsed) or nil,
    driven=driven,drivingLimitReached=drivingLimitReached,elapsed=elapsed,error=errorText,available=a~=nil,ready=probe(a,'ready') or false,
    poolSize=poolCount(),regionCounts=regionCounts,scoringByRegion=M.scoringByRegion,countries=countryOptions,loading=wait,replacements=retries,slowLoading=phase=='loading' and not awaitingBegin and wait>=SLOW_LOAD_NOTICE,settling=settle,settleRequired=REQUIRED_SAMPLES,loadChecks=loadChecks,vehicleLocked=heldVehicle~=nil,startupGate=startupGate,awaitingBegin=awaitingBegin,cacheStatus=cacheStatus,lobby=lobbyActive,lobbyReady=lobbyReady(a),lobbyStartReady=profiler.lobbyStartReady(a),lobbyStatus=phase=='idle' and lobbyStatus(a) or nil,catalogReady=#pool>0,returningHome=phase=='loading' and pendingKind=='home',returnResultPending=profiler.returnResultPending==true,loadingDebug=profiler.loadingDebug,loadingDebugMode=profiler.loadingDebugMode,releaseMode=profiler.releaseMode,customReleaseMask=profiler.customReleaseMask,version="0.3.0"}
  if phase=='idle' and lobbyActive and profiler.active and profiler.active.kind=='Lobby' then
    local ls=payload.lobbyStatus or {}
    if ls.earth and ls.vehicle and ls.localDetail and probe(a,'rebasing')~=true and profiler.active.localCandidateAt==nil then
      local st=streamingStatus();local p=probe(a,'pose')
      if st and st.exactLevel~=nil and type(p)=='table' and groundCheck(p)==true then
        profiler.active.localCandidateAt=profiler.active.seconds;profiler.active.localCandidateWallAt=math.max(0,os.time()-profiler.wallStarted);profiler.active.localCandidateQueued=st.queued;profiler.active.localCandidateGroups=st.groups
      end
    end
    local p=profiler.active
    if p.lobbyStartAt==nil and payload.lobbyStartReady then p.lobbyStartAt=p.seconds;p.lobbyStartWallAt=math.max(0,os.time()-profiler.wallStarted);p.signals=p.signals or {};p.wallSignals=p.wallSignals or {};p.signals.lobbyStartReady=p.lobbyStartAt;p.wallSignals.lobbyStartReady=p.lobbyStartWallAt end
    if payload.lobbyReady and payload.lobbyStartReady then profiler.finish('Ready')
    elseif not ls.earth then profiler.observe('Waiting for Earth world',ls)
    elseif not ls.vehicle then profiler.observe('Waiting for vehicle',ls)
    elseif ls.streaming and (not ls.done or (ls.queued or 0)>0 or (ls.groups or 0)>0 or (ls.transitions or 0)>0 or not ls.localDetail) then profiler.observe('Waiting for lobby terrain streaming',ls)
    else profiler.observe('Waiting for lobby readiness / collision',ls) end
  end
  if phase=='loading' or (phase=='idle' and lobbyActive) then payload.loadingDiagnostics=profiler.live() end
  if phase=='idle' and lobbyActive then payload.lobbyElapsed=profiler.active and profiler.active.kind=='Lobby' and math.max(0,os.time()-profiler.wallStarted) or math.max(0,clock-lobbySince) end
  -- Never send current or spawn coordinates to the UI until the round is scored.
  if guihooks then guihooks.trigger('BeamGuessrState',payload) end
  return payload
end
-- Temporarily guard Earth and stock map entry points. Restore only our own wrappers.
local mapGuards={}
local lastGuessToggle=-100
local function mapsLocked() return phase=='loading' or phase=='driving' end
local function restoreMaps()
  for i=#mapGuards,1,-1 do local g=mapGuards[i]; if g.obj[g.key]==g.wrapper then g.obj[g.key]=g.original end end
  mapGuards={}
end
local function guardMap(obj,key,shouldBlock,guessToggle)
  if type(obj)~='table' or type(obj[key])~='function' then return end
  for _,g in ipairs(mapGuards) do if g.obj==obj and g.key==key and obj[key]==g.wrapper then return end end
  local original=obj[key]
  local wrapper=function(...)
    if mapsLocked() and (not shouldBlock or shouldBlock(...)) then
      if guessToggle and (phase=="driving" or (phase=="loading" and pendingKind=="home")) and guihooks and clock-lastGuessToggle>=.15 then lastGuessToggle=clock;guihooks.trigger("BeamGuessrToggleGuess",attempt) end
      return false
    end
    return original(...)
  end
  obj[key]=wrapper; mapGuards[#mapGuards+1]={obj=obj,key=key,original=original,wrapper=wrapper}
end
local function lockMaps()
  local settings=rawget(_G,'beamngEarth_settings')
  local m3=rawget(_G,'beamngEarth_map3d')
  local big=rawget(_G,'freeroam_bigMapMode')
  if settings then
    -- Close any existing Earth map before intercepting entry points.
    if probe(settings,'isMapOpen')==true then probe(settings,'navigate','play'); probe(settings,'mapOpened',false) end
    guardMap(settings,'toggleMap',nil,true); guardMap(settings,'uiOpen3d')
    guardMap(settings,'navigate',function(route) return route=='beamngEarthMap' or route=='beamngEarthMap3d' or route=='beamngEarth.map' or (settings.MAP_ROUTE~=nil and route==settings.MAP_ROUTE) end)
  end
  if m3 then
    if probe(m3,'isActive')==true then probe(m3,'exit') end
    guardMap(m3,'enter'); guardMap(m3,'toggle')
  end
  guardMap(big,'enterBigMap'); guardMap(big,'toggleBigMap',nil,true)
  guardMap(rawget(_G,'ui_router'),'navigate',function(route) return route=='beamngEarthMap' or route=='beamngEarthMap3d' or route=='beamngEarth.map' end)
end
-- Native input filter; use a private group so stock and other mods are untouched.
local homeFilter
local function unlockHome()
  if homeFilter then pcall(homeFilter.addAction,0,'beamGuessrHomeBlocked',false);homeFilter=nil end
end
local function lockHome()
  local f=rawget(_G,'core_input_actionFilter')
  if f==homeFilter or not f or not f.setGroup or not f.addAction then return end
  unlockHome()
  local ok=pcall(function() f.setGroup('beamGuessrHomeBlocked',{'loadHome','saveHome'});f.addAction(0,'beamGuessrHomeBlocked',true) end)
  if ok then homeFilter=f end
end
local resetFilter, resetWarned
local function unlockResets()
  if resetFilter then pcall(resetFilter.addAction,0,'beamGuessrResetBlocked',false);resetFilter=nil end
end
local function lockResets()
  if (config.resets and not drivingLimitReached) or phase~='driving' then unlockResets();return end
  local f=rawget(_G,'core_input_actionFilter')
  if f and f==resetFilter then return end
  unlockResets()
  if not f or not f.createActionTemplate or not f.setGroup or not f.addAction then
    if not resetWarned then trace('WARN','Vehicle reset input filter unavailable');resetWarned=true end
    return
  end
  local ok=pcall(function()
    local actions=f.createActionTemplate({'resetPhysics','vehicleTeleporting'}) or {}
    for _,name in ipairs({'recover_vehicle','recover_vehicle_alt','reset_physics','reset_vehicle','reload_vehicle','reload_vehicle_all'}) do actions[#actions+1]=name end
    f.setGroup('beamGuessrResetBlocked',actions);f.addAction(0,'beamGuessrResetBlocked',true)
  end)
  if ok then resetFilter=f;trace('INFO','Vehicle reset and recovery inputs blocked') end
end
-- Earth saved-area cache: normal priority only, never fast/physics-pausing mode.
-- Area deletion unpins cached data; it does not clear the downloads.
local shuffle
local nextTarget, cacheJob, cachePoll = nil,nil,-100
local resultSince=0
cacheStatus='Off'
local CACHE_PREFIX='BeamGuessr temporary cache / '
local cacheSerial=0
local function cacheSettings()
  local e=rawget(_G,'beamngEarth_settings')
  if e and e.uiAreaAdd and e.uiAreas and e.uiAreaCmd and e.uiAreaResult then return e end
end
-- Diagnostics use session-local IDs; never export area names, IDs, bounds or coordinates.
local cacheDiag={history={},gateHistory={},gate=nil,serial=0}
function cacheDiag.event(d,kind,detail)
  if not d then return end
  local event={at=math.max(0,clock-d.started),kind=kind,detail=detail}
  d.events[#d.events+1]=event
  if #d.events>32 then table.remove(d.events,2);d.droppedEvents=(d.droppedEvents or 0)+1 end
end
function cacheDiag.gateAt(state,stats)
  local context=lobbyActive and phase=='idle' and 'Lobby' or ('Round '..tostring(round))
  local g=cacheDiag.gate
  if not g or g.context~=context then g={context=context,started=clock,ageAtFirstPoll=lobbyActive and phase=='idle' and clock-lobbySince or elapsed,states={},stage=state,last=clock};cacheDiag.gate=g end
  g.states[g.stage]=(g.states[g.stage] or 0)+math.max(0,clock-g.last)
  g.stage=state;g.last=clock;g.seconds=clock-g.started
  if stats then g.queued=tonumber(stats.queued);g.groups=tonumber(stats.groups);g.transitions=tonumber(stats.transitions) end
  return g
end
function cacheDiag.observe(d,v)
  d.areaPolls=d.areaPolls+1
  if not v then d.missingPolls=d.missingPolls+1; if d.visible~=false then cacheDiag.event(d,'Area','Not present in saved-area list') end;d.visible=false;return end
  if d.visible~=true then cacheDiag.event(d,'Area','Present in saved-area list');d.firstVisible=d.firstVisible or clock-d.started end
  d.visible=true;d.lastObserved=clock-d.started
  -- Only safe state labels and numeric progress counters; never dump raw Earth responses.
  local state=type(v.state)=='string' and v.state:match('^[%a][%a _%-]*$') and #v.state<=40 and v.state or 'unknown'
  local fields={};local function capture(t,prefix)
    for k,x in pairs(t) do
      if type(k)=='string' and #k<=40 and k:match('^[%a][%w_]*$') then
        local key=k:lower()
        if type(x)=='number' and x==x and math.abs(x)<math.huge and (key:find('progress',1,true) or key:find('percent',1,true) or key:find('pct',1,true) or key:find('bytes',1,true) or key:find('count',1,true) or key:find('done',1,true) or key:find('total',1,true) or key:find('failed',1,true) or key:find('built',1,true) or key:find('download',1,true) or key:find('remain',1,true) or key:find('complete',1,true) or key:find('queued',1,true) or key:find('pending',1,true) or key:find('tiles',1,true) or key:find('items',1,true) or key:find('finished',1,true) or key:find('work',1,true)) then fields[prefix..k]=x end
      end
    end
  end
  capture(v,'')
  for _,key in ipairs({'progress','data','world','download','build','stats'}) do if type(v[key])=='table' then capture(v[key],key..'.') end end
  local changed=state~=d.state
  for k,x in pairs(fields) do if d.progress[k]~=x then changed=true end end
  for k in pairs(d.progress) do if fields[k]==nil then changed=true end end
  if changed then
    if next(fields) and not d.firstProgress then d.firstProgress=fields end
    d.lastChange=clock-d.started;d.changes=d.changes+1
    if state~=d.state then cacheDiag.event(d,'State',state) end
    d.state=state;d.progress=fields
  end
  local normalized=state:lower()
  if normalized=='running' and not d.firstRunning then d.firstRunning=clock-d.started end
  if normalized=='done' or normalized=='complete' or normalized=='completed' or normalized=='ready' or normalized=='finished' then
    if not d.completedAt then d.completedAt=clock-d.started;cacheDiag.event(d,'Completion','Earth reported '..state) end
  end
end
local function cleanupCache()
  local e=cacheSettings();if not e then return end
  local a=probe(e,'uiAreas')
  if type(a)~='table' then return end
  for _,v in ipairs(a.areas or {}) do
    if type(v.name)=='string' and v.name:sub(1,#CACHE_PREFIX)==CACHE_PREFIX and (not cacheJob or v.name~=cacheJob.name) then
      local r=probe(e,'uiAreaCmd',v.id,'delete')
      local d=cacheDiag.removed and cacheDiag.removed[v.name]
      if d then
        d.deleteAttempts=(d.deleteAttempts or 0)+1
        local status=type(r)=='table' and (r.ok==false or r.error) and 'Refused' or type(r)=='table' and r.id and 'Request ID returned' or r==true and 'True returned' or 'No acknowledgement'
        if d.deleteStatus~=status then d.deleteStatus=status;cacheDiag.event(d,'Delete',status) end
      end
    end
  end
  -- Observe disappearance on later polls; a delete request is not proof of deletion.
  for name,d in pairs(cacheDiag.removed or {}) do
    local found=false;for _,v in ipairs(a.areas or {}) do if v.name==name then found=true;break end end
    if not found and (d.visible==true or d.deleteAttempts) then d.removalObserved=true;cacheDiag.event(d,'Delete','Area no longer listed');cacheDiag.removed[name]=nil end
  end
end
local function stopCache(reason)
  if cacheJob then
    local d=cacheJob.diag
    d.seconds=clock-d.started;d.wallSeconds=math.max(0,os.time()-d.wallStarted);d.stopReason=reason or 'Reset / reconfiguration';d.finalStatus=cacheStatus
    cacheDiag.event(d,'Stopped',d.stopReason)
    cacheDiag.history[#cacheDiag.history+1]=d
    cacheDiag.removed=cacheDiag.removed or {};cacheDiag.removed[cacheJob.name]=d
    if #cacheDiag.history>30 then
      local old=table.remove(cacheDiag.history,1)
      for name,record in pairs(cacheDiag.removed) do if record==old then cacheDiag.removed[name]=nil end end
    end
  end
  if not cacheJob and cacheDiag.gate then
    local g=cacheDiag.gate;g.states[g.stage]=(g.states[g.stage] or 0)+math.max(0,clock-g.last);g.seconds=clock-g.started;g.stopReason=reason or 'Reset / reconfiguration'
    cacheDiag.gateHistory[#cacheDiag.gateHistory+1]=g;if #cacheDiag.gateHistory>30 then table.remove(cacheDiag.gateHistory,1) end
  end
  cacheJob=nil;cacheDiag.gate=nil;cacheStatus='Off';cleanupCache()
end
local function selectTarget()
  if config.roadOnly then
    if #deck==0 then shuffle() end
    if #deck==0 then return nil end
    local i=table.remove(deck);local p=pool[i]
    return {lat=p[1],lon=p[2],index=i}
  end
  return {lat=math.deg(math.asin(2*math.random()-1)),lon=360*math.random()-180}
end
local function pollCache()
  local e=cacheSettings();if not e or not cacheJob then return end
    local d=cacheJob.diag
    if cacheJob.request then
      d.resultPolls=d.resultPolls+1
      local r=probe(e,'uiAreaResult',cacheJob.request)
      if r then
        cacheJob.request=nil;d.ackAt=clock-d.started
        if r.ok==false or r.error then cacheStatus='Cache request refused';cacheJob.refused=true;d.ack='Refused' else d.ack='Result received' end
        cacheDiag.event(d,'Acknowledgement',d.ack)
      end
    end
    if not cacheJob.refused then
      local list=probe(e,'uiAreas');local found
      for _,v in ipairs(type(list)=='table' and list.areas or {}) do
        if v.name==cacheJob.name then cacheStatus='Next round: '..tostring(v.state or 'queued');found=v;break end
      end
      if type(list)=='table' then cacheDiag.observe(d,found) else d.listErrors=d.listErrors+1 end
    end
end
local function cacheMatches(p,c)
  return cacheJob and p and not cacheJob.refused and cacheJob.lat==p.lat and cacheJob.lon==p.lon and cacheJob.diag.mode==c.cacheMode and cacheJob.diag.radius==c.cacheRadius
end
local function cacheSnapshot()
  if not cacheJob then return nil end
  local d=cacheJob.diag;local progress={}
  for k,v in pairs(d.progress) do progress[k]=v end
  return {seconds=clock-d.started,state=d.state or 'not observed',progress=progress,completed=d.completedAt~=nil,observedAt=d.lastObserved}
end
profiler.liveCache=cacheSnapshot
local function updateCache(a,playableAge)
  if profiler.lobbyHandoffPending or cacheJob or config.cacheMode=='off' or round>=config.rounds then return end
  if (playableAge or elapsed)<config.cacheDelay then cacheDiag.gateAt('Configured delay');return end
  if probe(a,'ready')~=true then cacheDiag.gateAt('Earth not ready');return end
  if probe(a,'rebasing')==true then cacheDiag.gateAt('Earth rebasing');return end
  local e=cacheSettings()
  if not e then cacheStatus='Unavailable on this Earth version';cacheDiag.gateAt('Saved-area API unavailable');return end
  local st=streamingStatus()
  if not st or not st.done or st.queued~=0 or (tonumber(st.groups) or 0)~=0 or (tonumber(st.transitions) or 0)~=0 then cacheStatus=lobbyActive and phase=='idle' and 'Waiting for welcome scenery' or 'Waiting for current scenery';cacheDiag.gateAt('Waiting for current scenery',st);return end
  if not nextTarget then nextTarget=activeSeed and activeSeed.locations[round+1] or pendingSeed and pendingSeed.locations[1] or selectTarget() end
  if not nextTarget then cacheStatus='No next location available';cacheDiag.gateAt('No next location');return end
  local lat,lon=nextTarget.lat,nextTarget.lon
  local d=config.cacheRadius/111.2;local dl=d/math.max(.01,math.cos(math.rad(lat)))
  -- Earth area boxes are limited to Mercator latitudes; skip boundary cases.
  cacheSerial=cacheSerial+1
  local name=CACHE_PREFIX..tostring(os.time())..'/'..tostring(cacheSerial)
  local gate=cacheDiag.gateAt('Submitted')
  cacheDiag.serial=cacheDiag.serial+1
  local diag={id=cacheDiag.serial,source=gate.context,targetRound=round+1,mode=config.cacheMode,radius=config.cacheRadius,delay=config.cacheDelay,started=clock,wallStarted=os.time(),gate=gate,events={},progress={},changes=0,areaPolls=0,missingPolls=0,resultPolls=0,listErrors=0,ack='Pending'}
  cacheDiag.gate=nil
  cacheJob={name=name,profileStarted=clock,diag=diag,lat=lat,lon=lon}
  cacheDiag.event(diag,'Created','Normal-priority saved-area job')
  if lat-d<-85 or lat+d>85 or lon-dl<-180 or lon+dl>180 then cacheJob.refused=true;cacheStatus='Next location outside cache bounds';diag.ack='Skipped: outside cache bounds';cacheDiag.event(diag,'Request',diag.ack);return end
  local r=probe(e,'uiAreaAdd',lat-d,lon-dl,lat+d,lon+dl,name,config.cacheMode,false)
  if type(r)=='table' and r.id then cacheJob.request=r.id;cacheStatus='Next round cache queued';cacheDiag.event(diag,'Request','Request ID returned');trace('INFO','Next-round background cache requested')
  else cacheJob.refused=true;cacheStatus='Cache request unavailable';diag.ack='No request ID';cacheDiag.event(diag,'Request',diag.ack);trace('WARN','Next-round cache request unavailable') end
end
local function reset(cacheReason,keepCache)
  if profiler.benchmarkReset then profiler.benchmarkReset(cacheReason) end
  profiler.finish('Cancelled / reset')
  pendingSeed,activeSeed=nil,nil
  playedTargets={}
  profiler.restoreRoundAudio();releaseLoadPause();warmupAt=nil;physicsReleased=false;unlockHome();sessionActive=false
  drivingLimitReached=false
  lobbyActive,lobbySince=false,0;profiler.lobbyHandoffPending=false
  releaseHold(); restoreBar(); restoreMaps(); unlockCamera(); unlockResets(); if not keepCache then stopCache(cacheReason or 'Game reset') end; nextTarget=nil; resetWarned=false
  stablePose=nil;startupGate=false;awaitingBegin,beginConfirmed=false,false
  loadChecks,lastSample={},-100
  phase,round,total,results,deck='idle',0,0,{},{ }
  config=configure(1500,5,'country:united-states-of-america',0,true,true,true); pin=nil; previousIndex=nil; cameraWarned=false
  retries,retryAt,failedIndices,anchorBefore,pendingSeen=0,0,{},nil,false
  target,origin,last,pendingKind,lastVehicle=nil,nil,nil,nil,nil
  wait,driven,elapsed,errorText=0,0,0,nil
  settle,observedBusy,completionSeen,lastReady,lastProgress,arrival=0,false,false,nil,0,nil
end
reset()
trace('INFO','BeamGuessr 0.3.0 loaded')
local function fail(msg)
  if profiler.benchmarkFinish then profiler.benchmarkFinish("Failed",msg) end
  profiler.finish('Failed')
  profiler.restoreRoundAudio();releaseLoadPause();warmupAt=nil;physicsReleased=false
  drivingLimitReached=false
  releaseHold(); unlockCamera(); unlockResets(); stopCache('Load failed'); nextTarget=nil
  trace('ERROR',msg)
  awaitingBegin,beginConfirmed=false,false
  phase,errorText='error',msg
  target,origin,last,pendingKind,lastVehicle=nil,nil,nil,nil,nil
  pin=nil; restoreBar(); restoreMaps(); publish()
end
shuffle=function()
  deck={}; for i=1,#pool do if matches(i,config.region) and not failedIndices[i] and not (math.abs(pool[i][1]-37.746848972)<1e-8 and math.abs(pool[i][2]+119.590367813)<1e-8) then deck[#deck+1]=i end end
  for i=#deck,2,-1 do local j=math.random(i); deck[i],deck[j]=deck[j],deck[i] end
  if #deck>1 and deck[#deck]==previousIndex then deck[#deck],deck[1]=deck[1],deck[#deck] end
end
-- The welcome location is not a scored round. Reserve one mystery coordinate
-- from the selected pool, only when the local scenery has settled. Changing
-- region/spawn type invalidates it; changing cache settings retains it.
function M.enableLobby(launchProfile,handoffPending)
  if phase~='idle' then return false end
  sessionActive=true;lockHome()
  profiler.lobbyHandoffPending=handoffPending==true
  if not lobbyActive then lobbyActive=true;lobbySince=clock;deck={};cacheStatus=config.cacheMode=='off' and 'Off' or 'Waiting for welcome scenery';profiler.start('Lobby',0,0,launchProfile) end
  publish();return true
end
function M.completeLobbyHandoff()
  profiler.lobbyHandoffPending=false;publish()
end
function M.configureLobby(region,roadOnly,cacheMode,cacheRadius,cacheDelay)
  if profiler.suite and profiler.suite.active and not profiler.suite.transitioning then return false end
  if profiler.benchmark and profiler.benchmark.active then return false end
  if phase~='idle' or not lobbyActive then return false end
  local r=roadOnly~=false and type(region)=='string' and region or 'world'
  local c=configure(config.seconds,config.rounds,r,config.rangeKm,config.labels,config.skip,config.freecam,config.notes,config.roads,roadOnly,config.guessTarget,config.splash,config.resets,cacheMode,cacheRadius,cacheDelay,config.lightMap,config.confirmStart,config.firstPerson,config.home,config.homePause)
  local poolChanged=c.region~=config.region or c.roadOnly~=config.roadOnly
  local perfChanged=c.cacheMode~=config.cacheMode or c.cacheRadius~=config.cacheRadius or c.cacheDelay~=config.cacheDelay
  if poolChanged or perfChanged then
    stopCache('Lobby settings changed');profiler.cache=nil;lobbySince=clock
    if poolChanged then nextTarget=nil;pendingSeed=nil end
    config=c;if poolChanged then deck={} end
    cacheStatus=config.cacheMode=='off' and 'Off' or 'Waiting for welcome scenery'
    publish()
  end
  return true
end
local function beginAt(p)
  if not p or not valid(p.lat,p.lon) then fail('Could not read a valid spawn position.'); return end
  profiler.observe(loadChecks.stage,loadChecks)
  if profiler.active then profiler.active.releaseFallback=loadChecks.releaseFallback==true;profiler.active.trafficLocalFallback=loadChecks.trafficLocalFallback==true;profiler.active.fullTerrainAtRelease=loadChecks.fullReady==true end
  if pendingKind=='home' then
    profiler.finish('Ready');last={lat=p.lat,lon=p.lon};lastVehicle=last
    releaseLoadPause();warmupAt=nil;physicsReleased=false;releaseHold()
    awaitingBegin,beginConfirmed=false,false;phase,pendingKind,errorText='driving',nil,nil
    target=nil;arrival=clock;lockResets();trace('INFO','Returned to original round spawn; distance retained');publish();return
  end
  if cacheJob then
    pollCache();if profiler.active then profiler.active.cacheAtReady=cacheSnapshot() end;stopCache('Destination ready')
  end
  profiler.finish('Ready')
  profiler.restoreRoundAudio()
  profiler.postRelease=profiler.history[#profiler.history]
  drivingLimitReached=false
  -- Preserve the requested catalog coordinate, not the settled vehicle pose or scoring target.
  if target then playedTargets[round]={lat=target.lat,lon=target.lon} end
  origin={lat=p.lat,lon=p.lon}; last=origin; lastVehicle=origin; driven,elapsed=0,0
  releaseLoadPause();warmupAt=nil;physicsReleased=false;releaseHold()
  awaitingBegin,beginConfirmed=false,false
  phase,pendingKind,errorText='driving',nil,nil
  target=nil; arrival=clock; lockResets(); trace('INFO','Round started; spawn captured'); hideBar(); publish()
end
local function replaceLocation(reason)
  if phase~="loading" or pendingKind=="replacement" then return end
  if pendingKind=="home" then fail("Return to start failed. Retry the round or end the game.");return end
  resetWarmup();stopCache('Destination failed / replaced')
  if activeSeed then fail("Seeded location failed. Retry the same location or end the game.");return end
  if config.roadOnly and previousIndex then failedIndices[previousIndex]=true end
  if retries>=MAX_REPLACEMENTS then fail("Repeated location loading failures. Retry round or end game; no points or rounds used."); return end
  retries=retries+1; retryAt=clock+RETRY_DELAY
  pendingKind="replacement"; target=nil; settle=0; stablePose=nil;awaitingBegin,beginConfirmed=false,false
  loadChecks={stage="Location failed; selecting a replacement"}
  trace("WARN","Location load failed: "..tostring(reason).."; replacement "..retries.." / "..MAX_REPLACEMENTS.."; round preserved")
  publish()
end
-- Keep closures below the LuaJIT upvalue ceiling.
function cacheDiag.handoff(replacing)
  if not replacing and cacheMatches(target,config) then
    pollCache()
    local d=cacheJob.diag
    profiler.active.cacheStatus=cacheStatus;profiler.active.cacheSeconds=clock-d.started;profiler.active.cacheJobId=d.id
    profiler.active.cacheAtTeleport=cacheSnapshot();d.atTeleport=profiler.active.cacheAtTeleport
    cacheDiag.event(d,'Handoff','Retained for destination loading')
  else
    stopCache('No matching destination job');profiler.active.cacheStatus='No matching pre-cache job observed'
  end
  profiler.cache=nil
end
function profiler.prepareRound(replacing)
  stablePose=nil;awaitingBegin,beginConfirmed=false,false
  loadChecks,lastSample={stage=replacing and "Loading replacement location" or "Waiting for Earth"},-100
  round=#results+1; attempt=attempt+1; pin=nil; cameraWarned=false; wait,driven,elapsed,errorText=0,0,0,nil
  origin,last,target,lastVehicle=nil,nil,nil,nil
  settle,observedBusy,completionSeen,lastReady,lastProgress,arrival=0,false,false,nil,0,nil
  profiler.finish('Replaced')
  profiler.start('Round',round,attempt)
  profiler.active.cacheMode=config.cacheMode;profiler.active.cacheRadius=config.cacheRadius;profiler.active.cacheDelay=config.cacheDelay
end
local function requestRound(replacing)
  if not profiler.ensureRoundVehicle() then
    local msg='Enter your vehicle, then retry the round. No teleport was requested.'
    if phase=='loading' then fail(msg) else publish();if guihooks then guihooks.trigger('BeamGuessrResultAction',{message=msg}) end end
    return false
  end
  if profiler.benchmarkReleaseAI then profiler.benchmarkReleaseAI() end
  drivingLimitReached=false
  local a=api()
  if not a or not probe(a,'ready') then fail('Load BeamNG.Earth and wait for the world to finish loading.'); return end
  if config.roadOnly and poolCount()==0 then fail("No road locations in the selected region. Choose another region."); return end
  if not replacing then retries=0 end
  if config.roadOnly and not nextTarget and not activeSeed then
    if #deck==0 then shuffle() end
    if #deck==0 then fail("No remaining unfailed locations in this region."); return end
  end
  profiler.prepareRound(replacing)
  phase,pendingKind='loading','teleport'
  if round>1 then profiler.muteRoundAudio() end
  sessionActive=true;lockHome();physicsReleased=false;pauseForLoad();lockMaps()
  trace('INFO','Round requested: '..pendingKind)
  hideBar(); holdVehicle()
  if a.gpsClear then probe(a,'gpsClear') end
  unlockResets()
  target=activeSeed and activeSeed.locations[round] or nextTarget or selectTarget();nextTarget=nil
  if not target then fail('No remaining locations');return end
  cacheDiag.handoff(replacing)
  previousIndex=target.index
  if config.roadOnly then trace('INFO','Selected fixed verified road coordinate (no runtime road search)') end
  local repaired,reason=resetRoundVehicle()
  if not repaired then fail('Could not reset vehicle: '..tostring(reason));return end
  lastHold=-100;holdVehicle()
  publish() -- mask the scenery as soon as the round enters loading
  local st=coreState(); anchorBefore=st and st.anchorId; pendingSeen=false
  local called,ok,reason=pcall(a.teleport,target.lat,target.lon,'BeamGuessr')
  st=coreState(); pendingSeen=st and st.pending and st.pending.purpose=="teleport" or false
  trace(called and ok and 'INFO' or 'ERROR','Teleport returned: '..tostring(ok)..' '..tostring(reason or ''))
  if not called or not ok then replaceLocation(reason or ok or 'Teleport refused'); return end
  publish()
end
-- Preflight: choose once before entering Earth; no pose or server required.
function M.prepareLaunch(c,excluded)
  c=type(c)=='table' and c or {}
  local cfg=configure(c.seconds,c.rounds,c.region or 'country:united-states-of-america',c.rangeKm,c.labels,c.skip,c.freecam,c.notes,c.roads,c.roadOnly,c.guessTarget,c.splash,c.resets,c.cacheMode,c.cacheRadius,c.cacheDelay,c.lightMap,c.confirmStart,c.firstPerson,c.home,c.homePause)
  local indices={}
  if cfg.roadOnly then
    for i=1,#pool do if matches(i,cfg.region) and not (excluded and excluded[i]) then indices[#indices+1]=i end end
    if #indices==0 then return nil,'No locations in selected region' end
    local i=indices[math.random(#indices)];local p=pool[i]
    return {config=cfg,index=i,lat=p[1],lon=p[2]}
  end
  return {config=cfg,lat=math.deg(math.asin(2*math.random()-1)),lon=360*math.random()-180}
end
-- Adopt Earth's first spawn rather than requesting a second teleport.
function M.stageLaunch(plan)
  if type(plan)~='table' or not valid(plan.lat,plan.lon) or not plan.config then return false end
  reset();config=plan.config;startupGate=true;failedIndices=plan.failed or {};shuffle()
  previousIndex=plan.index
  if previousIndex then for j=#deck,1,-1 do if deck[j]==previousIndex then table.remove(deck,j);break end end end
  round,attempt=1,attempt+1;target={lat=plan.lat,lon=plan.lon};phase,pendingKind='loading','startup'
  profiler.start('Direct startup round',round,attempt);profiler.active.cacheMode=config.cacheMode;profiler.active.cacheRadius=config.cacheRadius;profiler.active.cacheDelay=config.cacheDelay
  loadChecks={stage='Waiting for first-round scenery'};sessionActive=true;lockHome();physicsReleased=false;pauseForLoad();hideBar();lockMaps();holdVehicle()
  trace('INFO','Staged first-round startup; waiting for selected vehicle');publish();return true
end
function M.launchStaged() return phase=='loading' and startupGate end
function M.launchToken() if M.launchStaged() then return attempt end end
function M.adoptLaunch(plan)
  if not M.launchStaged() or not target or target.lat~=plan.lat or target.lon~=plan.lon then if not M.stageLaunch(plan) then return false end end
  local repaired,reason=resetRoundVehicle()
  if not repaired then fail('Could not reset vehicle: '..tostring(reason));return false end
  lastHold=-100;holdVehicle()
  startupGate=false;settle=0;stablePose=nil;lastSample=-100
  trace('INFO','Adopting first-round startup coordinate without another teleport');publish();return true
end
function M.start(useCurrent,seconds,rounds,region,rangeKm,labels,skip,freecam,notes,roads,roadOnly,guessTarget,splash,resets,cacheMode,cacheRadius,cacheDelay,lightMap,confirmStart,firstPerson,home,homePause)
  if profiler.suite and profiler.suite.active and not (profiler.benchmark and profiler.benchmark.active and profiler.benchmark.status=='Starting game') then return false end
  if phase=='loading' or phase=='driving' or profiler.returnResultPending then return end
  if not profiler.ensureRoundVehicle() then publish();if guihooks then guihooks.trigger('BeamGuessrResultAction',{message='Enter your vehicle, then press Start game again.'}) end;return false end
  if lobbyActive and (not profiler.lobbyStartReady(api()) or (profiler.benchmark and profiler.benchmark.active and not lobbyReady(api()))) then publish();return end
  if lobbyActive and profiler.active and profiler.active.kind=='Lobby' then profiler.finish(lobbyReady(api()) and 'Ready' or 'Started before full welcome scenery') end
  if home==nil and pendingSeed then home=pendingSeed.config.home end
  if homePause==nil and pendingSeed then homePause=pendingSeed.config.homePause end
  local newConfig=configure(seconds,rounds,region,rangeKm,labels,skip,freecam,notes,roads,roadOnly,guessTarget,splash,resets,cacheMode,cacheRadius,cacheDelay,lightMap,confirmStart,firstPerson,home,homePause)
  local seed=pendingSeed and sameConfig(newConfig,pendingSeed.config,true) and pendingSeed or nil
  local reserved=lobbyActive and newConfig.region==config.region and newConfig.roadOnly==config.roadOnly and nextTarget or nil
  local keep=cacheMatches(seed and seed.locations[1] or reserved,newConfig)
  reset('Start game',keep);config=newConfig;activeSeed=seed
  trace('INFO',string.format('Game config: %d rounds, %ds, region=%s, range=%g km, freecam=%s, notes=%s, roads=%s',config.rounds,config.seconds,config.region,config.rangeKm,tostring(config.freecam),tostring(config.notes),tostring(config.roads)))
  trace('INFO','Road-only spawn: '..tostring(config.roadOnly)..'; guess target: '..config.guessTarget); shuffle(); if reserved then nextTarget=reserved;if reserved.index then for j=#deck,1,-1 do if deck[j]==reserved.index then table.remove(deck,j);break end end end end; requestRound()
end
-- Explicit seed export/import. Coordinates are never included in normal HUD state.
local function seedReply(seed,err)
  if guihooks then guihooks.trigger('BeamGuessrSeed',{seed=seed,error=err}) end
  return seed,err
end
local function seedConfig(c)
  if type(c)~='table' then return nil end
  local seedHome=c.home;if seedHome==nil then seedHome=c.resets~=false end
  local cfg=configure(c.seconds,c.rounds,c.region,c.rangeKm,c.labels,c.skip,c.freecam,c.notes,c.roads,c.roadOnly,c.guessTarget,c.splash,c.resets,c.cacheMode,c.cacheRadius,c.cacheDelay,c.lightMap,c.confirmStart,c.firstPerson,seedHome,c.homePause)
  local comparable={};for k,v in pairs(c) do comparable[k]=v end;if comparable.firstPerson==nil then comparable.firstPerson=false end;if comparable.home==nil then comparable.home=comparable.resets~=false end;if comparable.homePause==nil then comparable.homePause=false end
  if comparable.resets==false and type(comparable.home)=="boolean" then comparable.home=false end;if comparable.home==false and type(comparable.homePause)=="boolean" then comparable.homePause=false end
  if not sameConfig(cfg,comparable) or (cfg.roadOnly and not regions[cfg.region]) then return nil end
  return cfg
end
function M.saveSeed(c)
  if phase~='idle' then return seedReply(nil,'Seeds can only be saved before starting.') end
  local cfg=seedConfig(c)
  if not cfg then return seedReply(nil,'Invalid seed configuration.') end
  if pendingSeed and sameConfig(cfg,pendingSeed.config,true) then return seedReply({schema=1,config=cfg,locations=pendingSeed.locations}) end
  local reserved=cfg.region==config.region and cfg.roadOnly==config.roadOnly and nextTarget or nil
  local candidates={}
  if cfg.roadOnly then
    for i,p in ipairs(pool) do if matches(i,cfg.region) and not (math.abs(p[1]-37.746848972)<1e-8 and math.abs(p[2]+119.590367813)<1e-8) then candidates[#candidates+1]=i end end
    if #candidates==0 then return seedReply(nil,'No locations in selected region.') end
  end
  local locations={};local available={};local previous
  for n=1,cfg.rounds do
    if cfg.roadOnly and #available==0 then for _,i in ipairs(candidates) do available[#available+1]=i end end
    local p
    if n==1 and reserved then p=reserved
    elseif cfg.roadOnly then
      local j=math.random(#available)
      if #available>1 and available[j]==previous then j=j%#available+1 end
      local i=available[j];p={lat=pool[i][1],lon=pool[i][2],index=i}
    else p={lat=math.deg(math.asin(2*math.random()-1)),lon=360*math.random()-180} end
    if p.index then for j=#available,1,-1 do if available[j]==p.index then table.remove(available,j);break end end end
    previous=p.index;locations[n]={lat=p.lat,lon=p.lon}
  end
  return seedReply({schema=1,config=cfg,locations=locations})
end
-- Only completed games can export the actual ordered destinations.
function M.completedSeed()
  if phase~='finished' or #results~=config.rounds or #playedTargets~=config.rounds then return nil end
  local locations={}
  for i=1,config.rounds do
    local p=playedTargets[i]
    if not p or not valid(p.lat,p.lon) then return nil end
    locations[i]={lat=p.lat,lon=p.lon}
  end
  return {schema=1,config=config,locations=locations}
end
function M.requestCompletedSeed()
  if phase~='finished' then return false end
  local seed=M.completedSeed()
  if guihooks then guihooks.trigger('BeamGuessrCompletedSeed',{seed=seed,attempt=attempt,error=not seed and 'Completed game seed unavailable.' or nil}) end
  return seed~=nil
end
function M.copyCompletedSeed(code,token)
  if phase~='finished' or token~=attempt or type(code)~='string' or #code>24000 or not code:match('^BG3:[%w_%-]+$') then return false end
  local ok=false
  if type(setClipboard)=='function' then local called,result=pcall(setClipboard,code);ok=called and result~=false end
  if guihooks then guihooks.trigger('BeamGuessrResultAction',{message=ok and 'Game seed copied to clipboard.' or 'Clipboard unavailable. Select and copy the seed below.'}) end
  return ok
end
function M.copyProjectLink()
  local ok=false
  if type(setClipboard)=='function' then
    local called,result=pcall(setClipboard,'https://github.com/MeatMystery/BeamGuessr');ok=called and result~=false
  end
  if guihooks then guihooks.trigger('BeamGuessrProjectAction',{message=ok and 'GitHub link copied.' or 'Select the URL and copy it manually.'}) end
  return ok
end
function profiler.validateGameSeed(seed)
  local cfg=type(seed)=='table' and seed.schema==1 and seedConfig(seed.config)
  if not cfg or type(seed.locations)~='table' or #seed.locations~=cfg.rounds then return nil,'Invalid or unsupported seed.' end
  local locations={}
  for n=1,cfg.rounds do
    local p=seed.locations[n]
    if type(p)~='table' or not valid(p.lat,p.lon) then return nil,'Invalid seed coordinate.' end
    local index
    if cfg.roadOnly then
      for i,v in ipairs(pool) do if matches(i,cfg.region) and math.abs(v[1]-p.lat)<1e-8 and math.abs(v[2]-p.lon)<1e-8 then index=i;break end end
      if not index then return nil,'Seed road location is absent from this catalog.' end
    end
    locations[n]={lat=index and pool[index][1] or p.lat,lon=index and pool[index][2] or p.lon,index=index}
  end
  return {schema=1,config=cfg,locations=locations}
end
function M.loadSeed(seed)
  if profiler.suite and profiler.suite.active and not profiler.suite.transitioning then return seedReply(nil,'Stop the suite before changing its seed.') end
  if profiler.benchmark and profiler.benchmark.active then return seedReply(nil,"Stop the benchmark before changing its seed.") end
  if phase~='idle' then return seedReply(nil,'Seeds can only be loaded before starting.') end
  local validated,err=profiler.validateGameSeed(seed)
  if not validated then return seedReply(nil,err) end
  local cfg,locations=validated.config,validated.locations
  local keep=nextTarget and nextTarget.lat==locations[1].lat and nextTarget.lon==locations[1].lon and cfg.cacheMode==config.cacheMode and cfg.cacheRadius==config.cacheRadius and cfg.cacheDelay==config.cacheDelay
  if not keep then stopCache('Seed changed');lobbySince=clock end
  config=cfg;pendingSeed={schema=1,config=cfg,locations=locations};nextTarget=locations[1];shuffle()
  publish();return seedReply(pendingSeed)
end
function M.clearSeed()
  if profiler.suite and profiler.suite.active and not profiler.suite.transitioning then return false end
  if profiler.benchmark and profiler.benchmark.active then return false end
  if phase~='idle' then return end
  pendingSeed=nil;nextTarget=nil;stopCache('Seed cleared');lobbySince=clock;shuffle();publish()
end
-- Accept only the current ready attempt. Recheck readiness on the next sample
-- before releasing the vehicle; a late click must not start a replacement.
function M.confirmRound(token)
  if phase~='loading' or startupGate or not awaitingBegin or tonumber(token)~=attempt then return false end
  beginConfirmed=true
  return true
end
function M.teleportResult(n,kind)
  if profiler.suite and profiler.suite.active then return false end
  if phase~='finished' then return false end
  local r=results[tonumber(n) or 0];local a=api()
  if not r or not a or probe(a,'ready')~=true then return false end
  local lat,lon=r.actualLat,r.actualLon
  if kind=='guess' then lat,lon=r.guessLat,r.guessLon end
  if not valid(lat,lon) then return false end
  if not profiler.ensureRoundVehicle() then if guihooks then guihooks.trigger('BeamGuessrResultAction',{message='Enter your vehicle before teleporting.'}) end;return false end
  local ok=probe(a,'teleport',lat,lon,'BeamGuessr result')
  if guihooks then guihooks.trigger('BeamGuessrResultAction',{message=ok==true and 'Teleport requested; wait for Earth scenery.' or 'Teleport failed.'}) end
  return ok==true
end
function M.resultPosition()
  if phase~='finished' then return end
  local a=api();local p=a and probe(a,'ready')==true and probe(a,'rebasing')~=true and probe(a,'pose')
  if p and p.camera~=true and valid(p.lat,p.lon) then return string.format('%.8f, %.8f',p.lat,p.lon) end
end
function M.copyResultPosition()
  local text=M.resultPosition();local ok=false
  if text and type(setClipboard)=='function' then ok=pcall(setClipboard,text) end
  if guihooks then guihooks.trigger('BeamGuessrResultAction',{message=ok and ('Copied '..text) or (text and ('Clipboard unavailable: '..text) or 'Current vehicle coordinates are unavailable.')}) end
  return ok
end
function M.playAgain()
  if profiler.suite and profiler.suite.active then return false end
  if phase~='finished' or profiler.returnResultPending or probe(api(),'ready')~=true then return false end
  local c=config
  M.start(false,c.seconds,c.rounds,c.region,c.rangeKm,c.labels,c.skip,c.freecam,c.notes,c.roads,c.roadOnly,c.guessTarget,c.splash,c.resets,c.cacheMode,c.cacheRadius,c.cacheDelay,c.lightMap,c.confirmStart,c.firstPerson,c.home,c.homePause)
  return true
end
-- Return to the geographic spawn, not a local coordinate that can become stale after rebasing.
function M.returnHome(token)
  if phase~='driving' or tonumber(token)~=attempt or not config.resets or not config.home or drivingLimitReached or not origin then return false end
  if profiler.benchmark and profiler.benchmark.active or profiler.suite and profiler.suite.active then return false end
  local a=api();if not a or probe(a,'ready')~=true or probe(a,'rebasing')==true then return false end
  if not profiler.ensureRoundVehicle() then if guihooks then guihooks.trigger('BeamGuessrResultAction',{message='Enter your vehicle before returning to start.'}) end;return false end
  target={lat=origin.lat,lon=origin.lon};phase,pendingKind='loading','home'
  wait,settle,observedBusy,completionSeen,lastReady,lastProgress=0,0,false,false,nil,0
  stablePose=nil;lastSample=-100;awaitingBegin,beginConfirmed=false,false;physicsReleased=false
  if config.homePause then pauseForLoad();holdVehicle() end
  loadChecks={stage='Returning to original spawn'};profiler.start('Return to start',round,attempt)
  -- A return is not a new discovery round: local terrain and collision suffice.
  profiler.active.releaseMode='local'
  local st=coreState();anchorBefore=st and st.anchorId;pendingSeen=false;publish()
  -- Earth public teleport has no preserve-JBeam option. Do not perform an additional vehicle reset here.
  local ok,result=pcall(a.teleport,target.lat,target.lon,'BeamGuessr return to start')
  st=coreState();pendingSeen=st and st.pending and st.pending.purpose=='teleport' or false
  if not ok or not result then fail('Return to start failed. Retry the round or end the game.');return false end
  publish();return true
end
function M.returnHomeKey() return M.returnHome(attempt) end
function M.nextRound()
  if phase=='result' and #results<config.rounds and not profiler.returnResultPending then requestRound() end
end
function M.retry(useCurrent)
  if phase=='error' then requestRound() end
end
function M.endResults()
  if phase~='result' then return false end
  phase='finished'; stopCache('End game'); publish(); return true
end
function M.cancel() trace('INFO','Game cancelled'); reset('Game cancelled');profiler.cache=nil; publish() end
function M.state() return publish() end
function profiler.roundInteractive() return phase=='driving' or (phase=='loading' and pendingKind=='home') end
function M.clearPin(token)
  if profiler.roundInteractive() and token==attempt and (config.seconds==0 or elapsed<config.seconds) then pin=nil end
end
function M.setPin(lat,lon,token)
  if not profiler.roundInteractive() or token~=attempt or (config.seconds>0 and elapsed>=config.seconds) then return end
  lat,lon=tonumber(lat),tonumber(lon)
  if valid(lat,lon) then pin={lat=lat,lon=lon} end
end
local function finishRound(guess,reason)
  if not profiler.roundInteractive() or not origin then return end
  local actual,actualSample=origin,'start'
  if config.guessTarget=='current' then
    -- Query the car at the moment of submission, not the last UI update. A rebase can
    -- make pose stale for two frames; use last valid vehicle sample if unavailable.
    local a=api(); local p=a and probe(a,'ready')==true and probe(a,'rebasing')~=true and probe(a,'pose') or nil
    if p and valid(p.lat,p.lon) and p.camera~=true then
      actual,actualSample={lat=p.lat,lon=p.lon},'live'
    else
      actual,actualSample=lastVehicle or origin,'lastKnown'
      trace('WARN','Current scoring target used last known vehicle position')
    end
  end
  local km=guess and distance(actual.lat,actual.lon,guess.lat,guess.lon) or nil
  local pts=km and score(km,config.region) or 0; total=total+pts
  results[#results+1]={round=round,actualLat=actual.lat,actualLon=actual.lon,guessTarget=config.guessTarget,actualSample=actualSample,
    guessLat=guess and guess.lat or nil,guessLon=guess and guess.lon or nil,
    km=km,score=pts,driven=driven,elapsed=elapsed,reason=reason,noGuess=not guess}
  trace('INFO',string.format('Round ended: %s; %d points; %s',reason,pts,km and string.format('%.2f km error',km) or 'no guess'))
  if profiler.benchmarkRoundEnded then profiler.benchmarkRoundEnded(results[#results]) end
  if pendingKind=='home' then
    profiler.returnResultPending=true
    profiler.finish('Round ended during return')
    releaseLoadPause();warmupAt=nil;physicsReleased=false
    awaitingBegin,beginConfirmed=false,false;pendingKind=nil;target=nil
  end
  phase=#results==config.rounds and 'finished' or 'result'
  origin,last,pin,lastVehicle=nil,nil,nil,nil; drivingLimitReached=false; releaseHold(); unlockCamera(); unlockResets(); resultSince=clock; if phase=='finished' then stopCache('Final round ended') elseif cacheJob then cacheDiag.event(cacheJob.diag,'Results','Retained during round results') end; restoreBar(); restoreMaps(); publish()
end
function M.skip(token)
  if profiler.roundInteractive() and config.skip and (token==nil or token==attempt) then
    if config.seconds>0 and elapsed>=config.seconds then finishRound(pin,'timeout') else finishRound(nil,'skipped') end
  end
end
function M.guess(lat,lon,token)
  if not profiler.roundInteractive() or not origin or (token~=nil and token~=attempt) then return end
  lat,lon=tonumber(lat),tonumber(lon)
  if config.seconds>0 and elapsed>=config.seconds then finishRound(pin,'timeout') elseif valid(lat,lon) then finishRound({lat=lat,lon=lon},'guess') end
end
local tick=0
function cacheDiag.tick(a)
  if clock-cachePoll>=2 then
    cachePoll=clock;cleanupCache();pollCache()
    if phase=='driving' then updateCache(a)
    elseif phase=='result' then updateCache(a,elapsed+clock-resultSince)
    elseif phase=='idle' and lobbyActive and probe(a,'inWorld')==true then updateCache(a,clock-lobbySince);publish() end
  end
end
local function update(dtReal)
  local a=api(); dtReal=math.max(0,tonumber(dtReal) or 0); clock=clock+dtReal
  profiler.rememberVehicle(playerVehicle())
  if profiler.returnResultPending and (not a or probe(a,'inWorld')~=true or profiler.lobbyStartReady(a)) then profiler.returnResultPending=false;publish() end
  cacheDiag.tick(a)
  if sessionActive then lockHome() end
  if phase=='loading' or phase=='driving' then
    lockMaps()
    if not a or not probe(a,'inWorld') then fail('Earth level is no longer loaded.'); return end
    local ready=probe(a,'ready')==true
    if ready~=lastReady then trace('INFO','Earth ready='..tostring(ready)); lastReady=ready end
    if phase=='loading' then
      if pendingKind=='home' and not config.homePause then
        elapsed=elapsed+dtReal
        if config.seconds>0 then elapsed=math.min(config.seconds,elapsed) end
      end
      if config.firstPerson then restrictCamera(nil,true) end
      wait=wait+dtReal
      -- Earth can recover its own road worker after several minutes. Keep the
      -- same destination and readiness gate; never force a round start.
      if wait-dtReal<SLOW_LOAD_NOTICE and wait>=SLOW_LOAD_NOTICE then
        trace('WARN','Slow world load; continuing to wait for Earth.'..(pendingKind=='home' and not config.homePause and ' Round timer continues.' or ' Round timer remains stopped.'))
      end
      local liveHome=pendingKind=='home' and not config.homePause
      local locked=liveHome or holdVehicle()
      local st=coreState()
      if startupGate then
        local p=ready and probe(a,'pose') or nil
        if p and valid(p.lat,p.lon) and target and distance(p.lat,p.lon,target.lat,target.lon)<2 then
          assessLoad(a,p)
        else loadChecks={stage=ready and 'Preparing selected vehicle' or 'Waiting for first-round scenery'} end
        publish();return
      end
      if pendingKind=='replacement' then
        if clock>=retryAt and ready and probe(a,'connected')~=false and not (st and (st.pending or st.teleportRetry or st.rebasing)) then
          requestRound(true); return
        end
        loadChecks={stage='Location failed; waiting to load a replacement'}
        publish(); return
      end
      -- Earth retains its own retries while a first-ground request is pending.
      -- Never infer failure from elapsed time or ordinary scenery backlog.
      if st then
        if st.pending and st.pending.purpose=='teleport' then pendingSeen=true end
        if not st.pending and not st.teleportRetry and not st.rebasing then
          if st.loadingFault then replaceLocation(st.loadingFault); return end
          if pendingSeen and anchorBefore~=nil and st.anchorId==anchorBefore and probe(a,'connected')==true then
            local q=probe(a,'pose')
            if q and valid(q.lat,q.lon) and target and distance(q.lat,q.lon,target.lat,target.lon)>=2 then
              replaceLocation('Earth request ended without committing its destination'); return
            end
          end
        end
      end
      local independent=(pendingKind=='home' or profiler.effectiveRelease()~='full') and st and anchorBefore~=nil and st.anchorId~=nil and st.anchorId~=anchorBefore and not (st.pending or st.teleportRetry or st.rebasing or st.loadingFault) and probe(a,'connected')==true and probe(a,'rebasing')~=true
      if not ready and not independent then resetWarmup();observedBusy=true; settle=0; stablePose=nil;awaitingBegin,beginConfirmed=false,false; loadChecks={stage="Waiting for Earth"} end
      local p=(ready or independent) and probe(a,'pose') or nil
      local teleportPending=st and (st.pending or st.teleportRetry or st.rebasing or st.loadingFault)
      local good=not teleportPending and p and valid(p.lat,p.lon) and restrictCamera(p,true) and locked
      local offset=good and target and distance(p.lat,p.lon,target.lat,target.lon) or nil
      -- Only accept the requested area after the Earth load cycle or a completion hook.
      -- Some versions complete without emitting a hook; a stable matching pose is a fallback.
      if good and (offset and offset<2) and not (probe(a,'rebasing')==true) then
        if clock-lastSample>=(pendingKind=='home' and .25 or .5) then
        lastSample=clock
        if not liveHome and stablePose and distance(stablePose.lat,stablePose.lon,p.lat,p.lon)>.003 then resetWarmup();settle=0; stablePose=nil;awaitingBegin,beginConfirmed=false,false end
        if not stablePose then stablePose={lat=p.lat,lon=p.lon} end
        if assessLoad(a,p) then settle=math.min(REQUIRED_SAMPLES,settle+1) else resetWarmup();settle=0;awaitingBegin,beginConfirmed=false,false end
        if settle>=REQUIRED_SAMPLES then
          if config.confirmStart and pendingKind~="home" and not beginConfirmed then
            if not awaitingBegin then trace('INFO','Scenery ready; waiting for player confirmation') end
            awaitingBegin=true;loadChecks.stage='Ready to begin round'
          else
            local authority=rawget(_G,'simTimeAuthority')
            if physicsReleased or warmupAt then
              if not warmupAt then releaseLoadPause();warmupAt=clock;awaitingBegin=false end
              if authority and probe(authority,'getPause')==true then warmupAt=clock end
              local warmupSeconds=pendingKind=='home' and .5 or (round==1 and 4 or 2)
              if clock-warmupAt>=warmupSeconds then beginAt(p)
              else loadChecks.stage='Settling vehicle after physics resumes';loadChecks.warmupRemaining=math.max(0,warmupSeconds-(clock-warmupAt)) end
            else beginAt(p) end
          end
        end
        end
      else resetWarmup();settle=0; stablePose=nil;awaitingBegin,beginConfirmed=false,false; if ready then loadChecks={stage="Waiting for vehicle or destination"} end end
      if wait-lastProgress>=5 and phase=='loading' then
        lastProgress=wait
        trace('INFO','Readiness: '..tostring(loadChecks.stage)..'; tilesDone='..tostring(loadChecks.farDone)..'; queued='..tostring(loadChecks.queued)..'; nearExact='..tostring(loadChecks.nearExact)..'; collision='..tostring(loadChecks.ground)..'; stopped='..tostring(loadChecks.stopped))
        trace('INFO',string.format('Loading %.1fs; ready=%s busySeen=%s completionSeen=%s stableSamples=%.0f targetOffset=%s',wait,tostring(ready),tostring(observedBusy),tostring(completionSeen),settle,offset and string.format('%.3f km',offset) or 'n/a'))
      end
      if phase=='driving' and config.seconds>0 and elapsed>=config.seconds then finishRound(pin,'timeout');return end
    else
      lockResets(); restrictCamera()
      if drivingLimitReached then holdVehicle() end
      elapsed=elapsed+dtReal
      if config.seconds>0 and elapsed>=config.seconds then
        elapsed=config.seconds; finishRound(pin,'timeout'); return
      end
    end
  end
  tick=tick+dtReal
  if tick<0.5 then return end; tick=0
  if phase=='driving' and probe(a,'connected')~=false and probe(a,'rebasing')~=true then
    local p=probe(a,'pose')
    if p and valid(p.lat,p.lon) and p.camera~=true then
      if lastVehicle and not drivingLimitReached then
        driven=driven+distance(lastVehicle.lat,lastVehicle.lon,p.lat,p.lon)
      end
      last={lat=p.lat,lon=p.lon}; lastVehicle=last
      if not drivingLimitReached and config.rangeKm>0 and driven>=config.rangeKm then
        drivingLimitReached=true; driven=config.rangeKm
        holdVehicle(); lockResets()
        trace('INFO','Driving limit reached; vehicle locked, round timer continues')
      end
    end
  end
  publish()
end
-- Session-local automated benchmark. Uses the normal seed, loader and scoring paths.
-- Only this opt-in debug runner takes control of the player vehicle.
function profiler.benchmarkAI(v,mode,token,speedKmh)
  if not v then return false end
  local command='local ok=false; if ai and ai.setMode then ok=pcall(ai.setMode,"'..mode..'") end'
  if mode=='random' then
    command='local ok=false; if ai and ai.setMode then ok=pcall(ai.setMode,"random") end; if ok and ai.setSpeedMode and ai.setSpeed then pcall(ai.setSpeedMode,"limit"); pcall(ai.setSpeed,'..string.format("%.6f",(speedKmh or 50)/3.6)..') end'
  end
  if token then command=command..'; if obj and obj.queueGameEngineLua then obj:queueGameEngineLua("if extensions.beamGuessr then extensions.beamGuessr.benchmarkAIAck('..token..',"..tostring(ok)..") end") end' end
  local ok,result=pcall(function() return v:queueLuaCommand(command) end)
  return ok and result~=false
end
function M.benchmarkAIAck(token,ok)
  local b=profiler.benchmark;if not b or not b.active or phase~='driving' then return end
  local rec=b.runs[#b.runs];if rec and rec.attempt==token then rec.aiAcknowledged=ok==true end
end
function profiler.benchmarkReleaseAI()
  if profiler.benchVehicle then profiler.benchmarkAI(profiler.benchVehicle,'disabled');profiler.benchVehicle=nil end
end
function profiler.benchmarkFinish(status,reason)
  local b=profiler.benchmark
  if not b or not b.active then return end
  b.active=false;b.status=status;b.reason=reason;b.endedUnix=os.time();b.seconds=clock-b.started;b.waitRemaining=nil
  if status~='Completed' then profiler.benchmarkReleaseAI() end
  trace('INFO','Benchmark '..status..': '..tostring(reason or ''))
end
function profiler.benchmarkReset(reason)
  local b=profiler.benchmark
  if b and b.active and b.status=='Starting game' and reason=='Start game' then return end
  local suite=profiler.suite
  if suite and suite.active and not suite.transitioning then suite.abortReason=reason or 'Game reset' end
  profiler.benchmarkFinish('Stopped',reason or 'Game reset');profiler.benchmarkReleaseAI()
end
-- Private deterministic pseudo-random sequence, independent of game RNG and location.
function profiler.benchmarkGuess(b)
  local function nextUnit()
    b.rng=(b.rng*16807)%2147483647
    return b.rng/2147483647
  end
  return math.deg(math.asin(2*nextUnit()-1)),360*nextUnit()-180
end
function profiler.benchmarkRoundEnded(r)
  local b=profiler.benchmark;if not b or not b.active then return end
  local rec=b.runs[#b.runs]
  if not rec or rec.round~=r.round then return end
  rec.elapsed=r.elapsed;rec.drivenKm=r.driven;rec.score=r.score;rec.reason=r.reason;rec.endedUnix=os.time()
  rec.automated=rec.submitted==true or (r.reason=='timeout' and r.guessLat==rec.guessLat and r.guessLon==rec.guessLon)
  rec.guessLat,rec.guessLon=nil,nil
  rec.stopRequested=profiler.benchmarkAI(profiler.benchVehicle,'stopping')
  b.resultAt=clock
end
function M.startBenchmark(mode,radius,delay,driveSeconds,lobbySeconds,resultSeconds,loadTimeout,driveMode,speedKmh,guessSeed)
  local function reject(msg) profiler.benchmarkMessage=msg;M.debugState();return false end
  if profiler.suite and profiler.suite.active and not profiler.suite.transitioning then return reject('A benchmark suite is already running.') end
  if profiler.benchmark and profiler.benchmark.active then return reject('A benchmark is already running.') end
  if phase~='idle' or not lobbyActive then return reject('Open the BeamGuessr configuration lobby first.') end
  if not pendingSeed then return reject('Import a game seed in the main BeamGuessr HUD first.') end
  if mode~='world' and mode~='data' and mode~='off' then return reject('Invalid cache mode.') end
  if not ({[1]=true,[2]=true,[3]=true,[5]=true})[radius] or not ({[0]=true,[5]=true,[15]=true,[30]=true})[delay] then return reject('Invalid cache radius or delay.') end
  local function integer(v,lo,hi) return finite(v) and v%1==0 and v>=lo and v<=hi end
  if not integer(driveSeconds,10,1500) or not integer(lobbySeconds,0,600) or not integer(resultSeconds,0,120) or not integer(loadTimeout,60,3600) then return reject('Invalid benchmark duration.') end
  driveMode=driveMode or 'random';speedKmh=speedKmh or 50;guessSeed=guessSeed or 1729
  if driveMode~='random' and driveMode~='stationary' then return reject('Invalid driving mode.') end
  if not integer(speedKmh,5,120) or not integer(guessSeed,1,2147483646) then return reject('Invalid AI speed or guess seed.') end
  local seed=pendingSeed
  if not M.configureLobby(seed.config.region,seed.config.roadOnly,mode,radius,delay) then return reject('Unable to configure benchmark.') end
  if pendingSeed~=seed then return reject('Seed was invalidated; import it again.') end
  local c={};for k,v in pairs(seed.config) do c[k]=v end
  c.cacheMode,c.cacheRadius,c.cacheDelay=mode,radius,delay
  profiler.benchmarkMessage=nil
  profiler.benchmark={active=true,status='Waiting for lobby',started=clock,startedUnix=os.time(),
    mode=mode,radius=radius,delay=delay,driveSeconds=driveSeconds,lobbySeconds=lobbySeconds,resultSeconds=resultSeconds,loadTimeout=loadTimeout,
    totalRounds=c.rounds,firstProfileId=profiler.serial+1,runs={},rng=guessSeed,guessSeed=guessSeed,driveMode=driveMode,speedKmh=speedKmh,config=c}
  trace('INFO','Automated benchmark armed; imported seed and explicit cache settings retained')
  M.debugState();return true
end
function M.stopBenchmark()
  if profiler.suite and profiler.suite.active then return M.stopBenchmarkSuite() end
  local b=profiler.benchmark;if not b or not b.active then return false end
  profiler.benchmarkFinish('Stopped','Stopped by user')
  if phase~='idle' and phase~='finished' then M.cancel() end
  M.debugState();return true
end
function profiler.benchmarkTick()
  local b=profiler.benchmark;if not b or not b.active then return end
  b.seconds=clock-b.started
  if phase=='idle' then
    if b.status~='Waiting for lobby' and b.status~='Lobby pre-cache warmup' then profiler.benchmarkFinish('Stopped','Returned to lobby');return end
    if not lobbyReady(api()) then
      b.status='Waiting for lobby';b.lobbyReadyAt=nil
      if clock-b.started>=b.loadTimeout then profiler.benchmarkFinish('Failed','Lobby readiness timeout') end
      return
    end
    b.lobbyReadyAt=b.lobbyReadyAt or clock;b.status='Lobby pre-cache warmup'
    b.waitRemaining=math.max(0,b.lobbySeconds-(clock-b.lobbyReadyAt))
    if b.waitRemaining>0 then return end
    if not pendingSeed then profiler.benchmarkFinish('Failed','Imported seed missing');return end
    local c=b.config;b.status='Starting game'
    M.start(false,c.seconds,c.rounds,c.region,c.rangeKm,c.labels,c.skip,c.freecam,c.notes,c.roads,c.roadOnly,c.guessTarget,c.splash,c.resets,c.cacheMode,c.cacheRadius,c.cacheDelay,c.lightMap,c.confirmStart,c.firstPerson,c.home,c.homePause)
    return
  end
  if phase=='loading' then
    b.status='Loading round';b.waitRemaining=nil
    if wait>=b.loadTimeout then fail('Benchmark stopped: round loading timeout.');return end
    if awaitingBegin then M.confirmRound(attempt) end
    return
  end
  if phase=='driving' then
    b.status=b.driveMode=='stationary' and 'Stationary test' or 'Auto-driving';local rec=b.runs[#b.runs]
    if not rec or rec.round~=round then
      local lat,lon=profiler.benchmarkGuess(b)
      rec={round=round,attempt=attempt,startedUnix=os.time(),guessLat=lat,guessLon=lon,goalSeconds=config.seconds>0 and math.min(config.seconds,b.driveSeconds) or b.driveSeconds}
      b.runs[#b.runs+1]=rec
      profiler.benchVehicle=playerVehicle();rec.aiRequested=profiler.benchmarkAI(profiler.benchVehicle,b.driveMode=='stationary' and 'stopping' or 'random',attempt,b.speedKmh)
      -- A short seed may time out before the requested benchmark duration.
      -- Preserve the deterministic guess for the ordinary timeout path.
      M.setPin(lat,lon,attempt)
      if not rec.aiRequested then fail('Benchmark stopped: unable to queue vehicle AI command.');return end
    end
    if rec.aiAcknowledged==false then fail('Benchmark stopped: vehicle AI unavailable.');return end
    if playerVehicle()~=profiler.benchVehicle then fail('Benchmark stopped: player vehicle changed.');return end
    if drivingLimitReached and not rec.limitStopped then rec.limitStopped=true;profiler.benchmarkAI(profiler.benchVehicle,'disabled') end
    b.waitRemaining=math.max(0,rec.goalSeconds-elapsed)
    if elapsed>=rec.goalSeconds then rec.submitted=true;M.guess(rec.guessLat,rec.guessLon,attempt) end
    return
  end
  if phase=='result' or phase=='finished' then
    local rec=b.runs[#b.runs]
    if not rec or rec.round~=round or not rec.automated then profiler.benchmarkFinish('Stopped','Round ended outside automated benchmark');return end
    if phase=='finished' then
      if #results==b.totalRounds then profiler.benchmarkFinish('Completed','Final results retained')
      else profiler.benchmarkFinish('Stopped','Game ended before final round') end
      b.waitRemaining=nil;return
    end
    b.status='Waiting at results';b.waitRemaining=math.max(0,b.resultSeconds-(clock-(b.resultAt or clock)))
    if b.waitRemaining<=0 then M.nextRound() end
    return
  end
  if phase=='error' then profiler.benchmarkFinish('Failed',errorText or 'Game error') end
end
-- Suite orchestration stays in GE Lua so closing either UI cannot interrupt it.
-- Each run is archived before the next reset, independently of the bounded live history.
function profiler.suiteCopy(v)
  if type(v)~='table' then return v end
  local out={};for k,x in pairs(v) do out[k]=profiler.suiteCopy(x) end;return out
end
function profiler.suiteWrite(s,name,data)
  if not s.autoSave then return 'Disabled' end
  if not FS or type(jsonWriteFile)~='function' or type(jsonReadFile)~='function' then return 'File API unavailable' end
  local path=s.folder..'/'..name..'.json'
  local ok,verified=pcall(function()
    FS:directoryCreate(s.folder,true)
    if jsonWriteFile(path,data,true)==false then return false end
    local saved=jsonReadFile(path)
    return type(saved)=='table' and saved.suiteId==s.id and saved.index==data.index and saved.status==data.status and saved.updatedUnix==data.updatedUnix
  end)
  return ok and verified and 'Saved' or 'Save failed; copy report in Debug'
end
function profiler.suiteSummary(s)
  return {suiteId=s.id,status=s.status,active=s.active,reason=s.reason,index=s.index,total=#s.plan,plan=s.plan,casePlan=s.casePlan,configuration=s.configuration,completed=#s.reports,startedUnix=s.startedUnix,endedUnix=s.endedUnix,updatedUnix=os.time(),gap=s.gap,options=s.options,waitRemaining=s.waitRemaining,autoSave=s.autoSave,folder=s.folder,manifestStatus=s.manifestStatus,runs=s.summaries}
end
function profiler.suiteManifest(s)
  s.manifestStatus=profiler.suiteWrite(s,'summary',profiler.suiteSummary(s))
end
function profiler.suiteArchive(s)
  if s.archived==s.index or not profiler.benchmark then return end
  local b=profiler.benchmark
  local a=api();local major,minor=probe(a,'version')
  local pr={history={},cacheHistory={},cacheGateHistory={},completedSeed=M.completedSeed()}
  local totalSeconds,wall,readyCount,cacheDone=0,0,0,0
  for _,p in ipairs(profiler.history) do if p.id>=s.firstProfile then
    pr.history[#pr.history+1]=p
    if p.kind=='Round' and p.outcome=='Ready' then readyCount=readyCount+1;totalSeconds=totalSeconds+p.seconds;wall=wall+(p.wallSeconds or 0);if p.cacheAtTeleport and p.cacheAtTeleport.completed then cacheDone=cacheDone+1 end end
  end end
  if profiler.active and profiler.active.id>=s.firstProfile then pr.active=profiler.active end
  for _,j in ipairs(cacheDiag.history) do if j.id>=s.firstCache then pr.cacheHistory[#pr.cacheHistory+1]=j end end
  for _,g in ipairs(cacheDiag.gateHistory) do if g.started>=s.runClock then pr.cacheGateHistory[#pr.cacheGateHistory+1]=g end end
  if cacheJob and cacheJob.diag.id>=s.firstCache then pr.cacheActive=cacheJob.diag end
  if cacheDiag.gate and cacheDiag.gate.started>=s.runClock then pr.cacheGate=cacheDiag.gate end
  local report=profiler.suiteCopy({suiteId=s.id,index=s.index,status=b.status,updatedUnix=os.time(),version='0.3.0',earthVersion=probe(a,'earthVersion') or 'unknown',apiVersion=major and (tostring(major)..'.'..tostring(minor or '?')) or 'unavailable',cacheStatus=cacheStatus,benchmark=b,profiler=pr,seed=s.runSeed,testCase=s.casePlan[s.index],seedPolicy=s.configuration.seedPolicy,locationRng=s.configuration.locationRng,seedGroup=s.casePlan[s.index].seedGroup})
  s.reports[s.index]=report;s.archived=s.index
  local file=string.format('run-%02d-%s',s.index,b.mode)
  local summary={index=s.index,label=s.casePlan[s.index].label,seedGroup=s.casePlan[s.index].seedGroup,testCase=s.casePlan[s.index],mode=b.mode,status=b.status,reason=b.reason,startedUnix=b.startedUnix,endedUnix=b.endedUnix,readyRounds=readyCount,totalRounds=b.totalRounds,averageSeconds=readyCount>0 and totalSeconds/readyCount or nil,averageWallSeconds=readyCount>0 and wall/readyCount or nil,cacheDoneAtTeleport=cacheDone,filename=file..'.json'}
  summary.saveStatus=profiler.suiteWrite(s,file,report);s.summaries[s.index]=summary
  profiler.suiteManifest(s)
end
function profiler.suiteFinish(s,status,reason)
  s.active=false;s.status=status;s.reason=reason;s.endedUnix=os.time();s.waitRemaining=nil
  profiler.benchmarkReleaseAI();profiler.suiteManifest(s)
  trace('INFO','Benchmark suite '..status..': '..tostring(reason or ''))
end
function profiler.suiteArm(s)
  s.transitioning=true
  local first=profiler.active and profiler.active.id or profiler.serial+1
  -- A subsequent run reopens the lobby at the existing position, not a new Earth session.
  if s.index>1 then
    reset('Suite next run');M.enableLobby()
  end
  stopCache('Suite run boundary');lobbySince=clock
  -- Every planned run owns its seed; no public seed event or global RNG dependency.
  s.runSeed=profiler.suiteCopy(s.seeds[s.index]);pendingSeed=profiler.suiteCopy(s.runSeed);config=pendingSeed.config;nextTarget=pendingSeed.locations[1];shuffle()
  s.runClock=clock;s.firstProfile=first;s.firstCache=cacheDiag.serial+1
  local o=s.casePlan[s.index]
  s.runSeed.config.cacheMode,s.runSeed.config.cacheRadius,s.runSeed.config.cacheDelay=o.mode,o.radius,o.delay
  local ok=M.startBenchmark(o.mode,o.radius,o.delay,o.drive,o.lobby,o.results,o.timeout,o.driveMode,o.speed,o.guessSeed)
  s.transitioning=false
  if not ok then return false end
  s.status='Running';s.gapAt=nil;s.waitRemaining=nil
  return true
end
-- Reproducible road sampling independent of gameplay/guess RNG and current lobby reservation.
function profiler.suiteGenerator(o)
  local candidates={}
  for i,p in ipairs(pool) do
    if matches(i,o.region) and not (math.abs(p[1]-37.746848972)<1e-8 and math.abs(p[2]+119.590367813)<1e-8) then candidates[#candidates+1]=i end
  end
  if #candidates==0 then return nil end
  local rng=o.rng
  local cfg=configure(1500,o.rounds,o.region,0,true,true,true,true,true,true,'start',true,true,'off',1,0,false,false,false)
  return function()
    local available,locations={},{}
    local previous
    for n=1,cfg.rounds do
      if #available==0 then for _,i in ipairs(candidates) do available[#available+1]=i end end
      rng=(rng*48271)%2147483647
      local j=math.floor((rng-1)/2147483646*#available)+1
      if #available>1 and available[j]==previous then j=j%#available+1 end
      local i=available[j];available[j]=available[#available];available[#available]=nil
      local p=pool[i];locations[n]={lat=p[1],lon=p[2],index=i};previous=i
    end
    return {schema=1,config=profiler.suiteCopy(cfg),locations=locations}
  end
end
-- Legacy mode comparison remains available; custom plans use the same runner.
function M.startBenchmarkSuite(modes,repeats,rotate,gap,autoSave,radius,delay,drive,lobby,resultWait,timeout,driveMode,speed,guessSeed)
  if type(modes)~='table' or #modes<1 or #modes>3 then profiler.benchmarkMessage='Invalid suite modes.';M.debugState();return false end
  local seen,cases={},{}
  for _,mode in ipairs(modes) do
    if (mode~='off' and mode~='data' and mode~='world') or seen[mode] then profiler.benchmarkMessage='Invalid or duplicate suite mode.';M.debugState();return false end
    seen[mode]=true;cases[#cases+1]={label=mode,mode=mode,radius=radius,delay=delay,drive=drive,lobby=lobby,results=resultWait,timeout=timeout,driveMode=driveMode,speed=speed,guessSeed=guessSeed}
  end
  return M.startBenchmarkPlan(cases,repeats,rotate,gap,autoSave)
end
function M.startBenchmarkPlan(cases,repeats,rotate,gap,autoSave,seedOptions)
  local function reject(msg) profiler.benchmarkMessage=msg;M.debugState();return false end
  if (profiler.suite and profiler.suite.active) or (profiler.benchmark and profiler.benchmark.active) then return reject('A benchmark is already running.') end
  if phase~='idle' or not lobbyActive then return reject('Open the configuration lobby first.') end
  local function integer(v,lo,hi) return finite(v) and v%1==0 and v>=lo and v<=hi end
  if type(cases)~='table' or #cases<1 or #cases>15 or not integer(repeats,1,5) or #cases*repeats>15 or not integer(gap,0,600) or type(rotate)~='boolean' or type(autoSave)~='boolean' then return reject('Invalid suite configuration (maximum 15 games).') end
  local validated={}
  for i,o in ipairs(cases) do
    if type(o)~='table' or type(o.label)~='string' or #o.label<1 or #o.label>60 or not o.label:match('^[%w _%.%-]+$') or (o.mode~='off' and o.mode~='data' and o.mode~='world') or not ({[1]=true,[2]=true,[3]=true,[5]=true})[o.radius] or not ({[0]=true,[5]=true,[15]=true,[30]=true})[o.delay] or not integer(o.drive,10,1500) or not integer(o.lobby,0,600) or not integer(o.results,0,120) or not integer(o.timeout,60,3600) or (o.driveMode~='random' and o.driveMode~='stationary') or not integer(o.speed,5,120) or not integer(o.guessSeed,1,2147483646) then return reject('Invalid benchmark case '..i..'.') end
    validated[i]={label=o.label,mode=o.mode,radius=o.radius,delay=o.delay,drive=o.drive,lobby=o.lobby,results=o.results,timeout=o.timeout,driveMode=o.driveMode,speed=o.speed,guessSeed=o.guessSeed}
  end
  seedOptions=seedOptions or {policy='fixed',rng=1729,region='world',rounds=5}
  if type(seedOptions)~='table' or (seedOptions.policy~='fixed' and seedOptions.policy~='paired' and seedOptions.policy~='random' and seedOptions.policy~='listed') or not integer(seedOptions.rng,1,2147483646) or type(seedOptions.region)~='string' or not regions[seedOptions.region] or not ({[1]=true,[3]=true,[5]=true,[10]=true})[seedOptions.rounds] then return reject('Invalid suite location settings.') end
  local fixed=pendingSeed
  local explicit={}
  if seedOptions.seeds~=nil then
    if type(seedOptions.seeds)~='table' or #seedOptions.seeds>15 then return reject('Invalid explicit seed list.') end
    for i,raw in ipairs(seedOptions.seeds) do
      local v,err=profiler.validateGameSeed(raw)
      if not v then return reject('Game seed '..i..': '..tostring(err)) end
      explicit[i]=v
    end
  end
  local codes=seedOptions.codes
  if codes~=nil then
    if type(codes)~='table' or #codes~=#explicit then return reject('Invalid embedded game seed codes.') end
    for _,code in ipairs(codes) do if type(code)~='string' or #code>24000 or not code:match('^BG[123]:[%w_+/=%-]+$') then return reject('Invalid embedded game seed code.') end end
  end
  if seedOptions.policy=='fixed' then
    if #explicit>1 then return reject('Fixed policy accepts at most one embedded game seed.') end
    fixed=explicit[1] or fixed
    if not fixed then return reject('Import a game seed in the configuration lobby first, or embed one in the suite.') end
  elseif seedOptions.policy=='listed' then
    if #explicit~=#validated*repeats then return reject('Provide exactly one game seed per planned game.') end
  elseif #explicit>0 then return reject('Generated seed policies do not accept explicit game seeds.') end
  local generator=(seedOptions.policy=='paired' or seedOptions.policy=='random') and profiler.suiteGenerator(seedOptions) or nil
  if (seedOptions.policy=='paired' or seedOptions.policy=='random') and not generator then return reject('No eligible road locations in the selected region.') end
  local plan,casePlan,seeds={}, {}, {}
  for r=1,repeats do
    local shared=seedOptions.policy=='paired' and generator() or fixed
    for i=1,#validated do
      local o=validated[((i-1+(rotate and r-1 or 0))%#validated)+1]
      local entry=profiler.suiteCopy(o);entry.pass=r;entry.seedGroup=seedOptions.policy=='fixed' and 1 or seedOptions.policy=='paired' and r or #plan+1
      local chosen=seedOptions.policy=='random' and generator() or seedOptions.policy=='listed' and explicit[#plan+1] or shared
      plan[#plan+1]=o.mode;casePlan[#casePlan+1]=entry;seeds[#seeds+1]=profiler.suiteCopy(chosen)
    end
  end
  profiler.suiteSerial=(profiler.suiteSerial or 0)+1
  local id=tostring(os.time())..'-'..tostring(profiler.suiteSerial)
  local folder='/settings/beamguessr/benchmarks/suite-'..id
  if FS then
    local base=folder;local n=0
    local ok=pcall(function() while FS:directoryExists(folder) do n=n+1;folder=base..'-'..n end end)
    if not ok then folder=base end
  end
  local s={id=id,folder=folder,active=true,status='Starting',index=1,plan=plan,casePlan=casePlan,configuration={schema=1,cases=validated,repeats=repeats,rotate=rotate,gap=gap,autoSave=autoSave,seedPolicy=seedOptions.policy,locationRng=seedOptions.rng,region=seedOptions.policy=='fixed' and fixed.config.region or seedOptions.region,rounds=seedOptions.policy=='fixed' and fixed.config.rounds or seedOptions.rounds,gameSeeds=codes and #codes>0 and profiler.suiteCopy(codes) or nil},seeds=seeds,startedUnix=os.time(),gap=gap,autoSave=autoSave==true,reports={},summaries={},options=profiler.suiteCopy(validated[1])}
  profiler.suite=s;profiler.suiteSelected=0
  if not profiler.suiteArm(s) then profiler.suiteFinish(s,'Failed','Unable to arm first run');return false end
  profiler.suiteManifest(s);M.debugState();return true
end
function M.stopBenchmarkSuite()
  local s=profiler.suite;if not s or not s.active then return false end
  profiler.benchmarkFinish('Stopped','Stopped by user')
  if phase~='idle' and phase~='finished' then reset('Suite stopped');publish()
  elseif phase=='idle' then stopCache('Suite stopped');profiler.finish('Cancelled / reset') end
  profiler.suiteArchive(s);profiler.suiteFinish(s,'Stopped','Stopped by user');M.debugState();return true
end
function profiler.suiteTick()
  local s=profiler.suite;if not s or not s.active then return end
  local b=profiler.benchmark
  if not b or b.active then return end
  if s.abortReason then profiler.suiteArchive(s);profiler.suiteFinish(s,'Stopped',s.abortReason);return end
  if b.status~='Completed' then if phase=='idle' then stopCache('Suite run failed');profiler.finish('Failed') end;profiler.suiteArchive(s);profiler.suiteFinish(s,b.status,b.reason);return end
  if s.archived~=s.index then
    profiler.benchmarkReleaseAI();profiler.suiteArchive(s)
    if s.index==#s.plan then profiler.suiteFinish(s,'Completed','Final results retained');return end
    s.status='Between runs';s.gapAt=clock
  end
  if phase~='finished' then profiler.suiteFinish(s,'Stopped','Final results left before next run');return end
  s.waitRemaining=math.max(0,s.gap-(clock-s.gapAt))
  if s.waitRemaining<=0 then
    s.index=s.index+1
    if not profiler.suiteArm(s) then profiler.suiteFinish(s,'Failed','Unable to arm next run') end
  end
end
-- Open only the fixed report root, never a path supplied by the UI.
function M.openLogsFolder()
  local path='/settings/beamguessr/benchmarks/'
  local ok,result=pcall(function()
    if not FS or not Engine or not Engine.Platform or not Engine.Platform.exploreFolder then return false end
    if not FS:directoryExists(path) then FS:directoryCreate(path,true) end
    if not FS:directoryExists(path) then return false end
    return Engine.Platform.exploreFolder(path)~=false
  end)
  local success=ok and result==true
  if guihooks then guihooks.trigger('BeamGuessrLogsFolder',{ok=success,path=path}) end
  return success
end
function M.selectSuiteReport(index)
  local s=profiler.suite
  if index==0 or (s and s.reports[index]) then profiler.suiteSelected=index;M.debugState();return true end
  return false
end
function profiler.observeAfterRelease()
  local p=profiler.postRelease;if not p or phase~='driving' then return end
  local a=api();if not a then return end
  local now=os.time();if p.postSampleUnix==now then return end;p.postSampleUnix=now
  p.postRelease=p.postRelease or {};local r=p.postRelease;local seconds=math.max(0,now-p.startedUnix)
  if probe(a,'ready')==true and r.earthReadyAt==nil then r.earthReadyAt=seconds end
  local st=streamingStatus()
  if st and st.done==true and st.queued==0 and (tonumber(st.groups) or 0)==0 and (tonumber(st.transitions) or 0)==0 and r.streamingDrainedAt==nil then r.streamingDrainedAt=seconds end
  if r.earthReadyAt and r.streamingDrainedAt then profiler.postRelease=nil end
end
function M.onUpdate(dtReal)
  dtReal=math.max(0,tonumber(dtReal) or 0)
  profiler.advance(dtReal)
  update(dtReal)
  profiler.observeAfterRelease()
  profiler.benchmarkTick()
  profiler.suiteTick()
  if phase=='loading' and profiler.active then
    local stage=loadChecks.stage
    if stage=='Waiting for scenery' and loadChecks.streaming then
      if loadChecks.farDone and (loadChecks.queued or 0)==0 and (loadChecks.groups or 0)==0 and (loadChecks.transitions or 0)==0 and not loadChecks.nearExact then stage='Waiting for local terrain detail'
      else stage='Waiting for terrain streaming' end
    end
    if pendingKind=='replacement' then stage='Waiting to retry location'
    elseif startupGate then stage='Direct startup handoff / '..(stage or 'Waiting for Earth') end
    profiler.observe(stage,loadChecks)
  end
end
local function eventOffset(info,reference)
  if type(info)=='table' and reference and valid(info.lat,info.lon) then
    return distance(info.lat,info.lon,reference.lat,reference.lon)
  end
end
local function completion(name,info)
  local offset=eventOffset(info,target or origin)
  trace('INFO',name..'; offset='..(offset and string.format('%.3f km',offset) or 'n/a'))
  if phase=='loading' then
    resetWarmup();completionSeen=true; settle=0; stablePose=nil;awaitingBegin,beginConfirmed=false,false
    return
  end
  if phase~='driving' then return end
  if name~='teleported' then return end
  local p=probe(api(),'pose')
  local poseOffset=eventOffset(p,origin)
  local late=arrival and clock-arrival<=LATE_SECONDS
  -- Earth can deliver a completion event after readiness and the initial pose sample.
  -- Ignore duplicates only near the round start; a genuine distant teleport is still invalid.
  if (offset and offset<.15 and poseOffset and poseOffset<.15) or
     (late and (not offset or offset<.15) and poseOffset and poseOffset<.15) then
    trace('WARN','Ignored late/duplicate teleport completion at round spawn')
    return
  end
  fail('A teleport interrupted this round. Retry to get a new location.')
end
function M.onBeamNGEarthTeleported(info) completion('teleported',info) end
function M.onBeamNGEarthWorldReady(info) completion('worldReady',info) end
function M.onBeamNGEarthRebased(info)
  if phase=='loading' or phase=='driving' then trace('INFO','rebased; purpose='..tostring(type(info)=='table' and info.purpose or 'unknown')) end
end
local tileStatus='Not requested'
function M.mapTiles(tiles)
  local settings=rawget(_G,'beamngEarth_settings')
  if not settings or type(settings.mapTiles)~='function' then
    if tileStatus~='Earth map API unavailable' then tileStatus='Earth map API unavailable'; trace('WARN',tileStatus) end
    return {available=false,ready={}}
  end
  local clean={}
  if type(tiles)=='table' then
    for _,t in ipairs(tiles) do
      if #clean>=128 then break end
      if type(t)=='table' then
        local z,x,y,L=t[1],t[2],t[3],t[4]
        if finite(z) and z%1==0 and z>=0 and z<=18 and finite(x) and finite(y) and x%1==0 and y%1==0 and x>=0 and y>=0 and x<2^z and y<2^z and (L=='sat' or L=='map' or L=='labels') then clean[#clean+1]={z,x,y,L} end
      end
    end
  end
  local ok,ready=pcall(settings.mapTiles,clean)
  if not ok then
    if tileStatus~='Earth tile request failed' then tileStatus='Earth tile request failed';trace('WARN',tileStatus) end
    return {available=false,ready={}}
  end
  if tileStatus~='Earth tile bridge active' then tileStatus='Earth tile bridge active';trace('INFO',tileStatus) end
  local paths={}
  if type(ready)=='table' then
    for _,key in ipairs(ready) do
      local layer,z,x,y=key:match('^(%a+)/(%d+)/(%d+)/(%d+)$')
      if layer and (layer=='sat' or layer=='satp' or layer=='map' or layer=='labels') then
        local path=probe(settings,'mapTilePath',layer,tonumber(z),tonumber(x),tonumber(y))
        if not path and type(settings.MAP_TILES_DIR)=='string' then
          path=settings.MAP_TILES_DIR:gsub('/$','')..'/'..(layer=='sat' and '' or layer=='satp' and 'prov/' or layer..'/')..z..'/'..x..'/'..y..(layer=='labels' and '.png' or '.jpg')
        end
        if type(path)=='string' then paths[key]=path end
      end
    end
  end
  return {available=true,ready=type(ready)=='table' and ready or {},paths=paths}
end
function M.setReleaseMode(mode)
  if phase=='loading' or phase=='driving' or (profiler.benchmark and profiler.benchmark.active) or (profiler.suite and profiler.suite.active) then return false end
  if not ({full=true,collision=true,['local']=true,navigation=true,traffic=true,distant=true,custom=true})[mode] then return false end
  profiler.releaseMode=mode;publish();return true
end
function M.setCustomReleaseMask(mask)
  if phase=='loading' or phase=='driving' or (profiler.benchmark and profiler.benchmark.active) or (profiler.suite and profiler.suite.active) then return false end
  if type(mask)~='number' or mask%1~=0 or mask<0 or mask>127 then return false end
  profiler.customReleaseMask=mask;publish();return true
end
function M.setLoadingDebug(enabled)
  local mode=enabled==true and 'complex' or enabled==false and 'off' or enabled
  if mode~='off' and mode~='simple' and mode~='complex' then return false end
  profiler.loadingDebugMode=mode;profiler.loadingDebug=mode~='off' 
  publish(); M.debugState()
end
function M.debugState()
  local a=api(); local major,minor=probe(a,'version')
  local data={catalogCount=#pool,mapGuardCount=#mapGuards,tileStatus=tileStatus,cacheStatus=cacheStatus,drivingLimitReached=drivingLimitReached,version='0.3.0',earthVersion=probe(a,'earthVersion') or 'unknown',apiVersion=major and (tostring(major)..'.'..tostring(minor or '?')) or 'unavailable',phase=phase,round=round,config=config,elapsed=elapsed,remaining=config.seconds>0 and math.max(0,config.seconds-elapsed) or nil,pinSet=pin~=nil,ready=probe(a,'ready') or false,connected=probe(a,'connected'),inWorld=probe(a,'inWorld') or false,wait=wait,slowLoading=phase=='loading' and not awaitingBegin and wait>=SLOW_LOAD_NOTICE,replacements=retries,stable=settle,loadChecks=loadChecks,vehicleLocked=heldVehicle~=nil,busySeen=observedBusy,completionSeen=completionSeen,sequence=debugSequence,lines=debugLines}
  if profiler.active then profiler.active.wallSeconds=math.max(0,os.time()-profiler.wallStarted) end
  local activeCache=cacheJob and cacheJob.diag
  if activeCache then activeCache.seconds=clock-activeCache.started;activeCache.wallSeconds=math.max(0,os.time()-activeCache.wallStarted) end
  data.loadingDebug=profiler.loadingDebug;data.loadingDebugMode=profiler.loadingDebugMode;data.releaseMode=profiler.releaseMode;data.customReleaseMask=profiler.customReleaseMask
  data.benchmarkLobbyReady=lobbyActive and phase=='idle'
  data.benchmarkSeedReady=pendingSeed~=nil and data.benchmarkLobbyReady
  data.benchmarkMessage=profiler.benchmarkMessage
  if profiler.suite then data.suite=profiler.suiteSummary(profiler.suite);data.suiteSelected=profiler.suiteSelected or 0;data.suiteReport=profiler.suite.reports[data.suiteSelected] end
  local b=profiler.benchmark
  if b then
    data.benchmark={active=b.active,status=b.status,reason=b.reason,startedUnix=b.startedUnix,endedUnix=b.endedUnix,seconds=b.seconds or 0,mode=b.mode,radius=b.radius,delay=b.delay,driveSeconds=b.driveSeconds,lobbySeconds=b.lobbySeconds,resultSeconds=b.resultSeconds,loadTimeout=b.loadTimeout,driveMode=b.driveMode,speedKmh=b.speedKmh,guessSeed=b.guessSeed,totalRounds=b.totalRounds,waitRemaining=b.waitRemaining,firstProfileId=b.firstProfileId,runs={}}
    for _,v in ipairs(b.runs) do data.benchmark.runs[#data.benchmark.runs+1]={round=v.round,goalSeconds=v.goalSeconds,startedUnix=v.startedUnix,endedUnix=v.endedUnix,aiRequested=v.aiRequested,aiAcknowledged=v.aiAcknowledged,stopRequested=v.stopRequested,elapsed=v.elapsed,drivenKm=v.drivenKm,score=v.score,reason=v.reason,automated=v.automated,limitStopped=v.limitStopped} end
  end
  data.profiler={active=profiler.active,history=profiler.history,clock='Real update time (seconds)',cacheActive=activeCache,cacheHistory=cacheDiag.history,cacheGate=cacheDiag.gate,cacheGateHistory=cacheDiag.gateHistory,completedSeed=M.completedSeed()}
  if guihooks then guihooks.trigger('BeamGuessrDebug',data) end
  return data
end
function M.clearProfiles() if profiler.suite and profiler.suite.active then return false end;if profiler.benchmark and profiler.benchmark.active then return false end;profiler.history={};profiler.postRelease=nil;cacheDiag.history={};cacheDiag.gateHistory={};cacheDiag.removed={};M.debugState() end
function M.clearDebug() debugLines={}; trace('INFO','Debug buffer cleared'); M.debugState() end
function M.onClientEndMission() profiler.returnResultPending=false;profiler.lastCarId=nil;trace('INFO','Mission ended'); reset('Mission ended');profiler.suiteTick();profiler.cache=nil; publish() end
function M.onExtensionUnloaded() profiler.benchmarkReset("Extension unloaded");profiler.suiteTick();profiler.restoreRoundAudio();releaseLoadPause();unlockHome();releaseHold(); restoreBar(); restoreMaps(); unlockCamera(); unlockResets(); stopCache('Extension/session ended') end
function M.onExit() profiler.benchmarkReset("Exit");profiler.suiteTick();profiler.restoreRoundAudio();releaseLoadPause();unlockHome();releaseHold(); unlockCamera(); unlockResets(); stopCache('Extension/session ended') end
-- Pure functions exposed for the offline test harness only.
M.distanceKm=distance; M.score=score
return M
