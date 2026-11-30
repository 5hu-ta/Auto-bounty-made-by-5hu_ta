local a='v1.3(Beta release)'local b=getgenv().AB_Config or{}local c={
AutoJoinTeam=b.AutoJoinTeam or'Pirates',LevelTolerance=0.25,ComboOrder={
'Fighting','Fruit','Gun','Sword'},SkillKeys=b.SkillKeys or{Fighting={'Z','X','C'
},Fruit={'Z','X','C','V','F'},Gun={'Z','X'},Sword={'Z','X'}},Theme=b.Theme or
'dark',ChaseSpeed=(184+66),SkillInterval=0.22,EquipWait=0.3,SkillMaxRange=(267+33),
AimPosUpdateRate=0.03,TargetPriority='Nearest',KillOnSightList={},AntiAFK=true,
AutoRejoin=true,DebugLog=false,SkillCooldowns={Fighting={0.5,1.2,1.8},Fruit={1,2
,3,5,6},Gun={1.5,3},Sword={0.5,1.5}},AutoTPThreshold=(26+974),AutoTPCooldown=5,
TargetHoldLimit=(98+22),HopCountdown=5,RiseHeight=(5985+4015),RiseSpeed=(11+239),
HopTeleportWait=2,UnderwaterYThreshold=-(80+20),BuddhaFastRange=(28551+21449),
FruitM1Interval=0.1,V3ActivationRange=(89+11),HopGraceSeconds=5,WaterSurfaceMargin=
(6+4),OrbitSpeedPercent=(32+18),CloseChaseRange=(282+18),CloseChaseMultiplier=1.25}local d={}
for e,f in pairs(c)do d[e]=f end local e={dark={MainBg=Color3.fromRGB((7+23),(27+3),(20+15)),
MainBgTransparency=0.3,Stroke=Color3.fromRGB((16+44),(49+11),(27+43)),TitleBarBg=Color3.
fromRGB((26+4),(28+2),(23+12)),TitleSep=Color3.fromRGB((34+26),(4+56),(21+49)),TextPrimary=Color3.fromRGB(
(45+195),(61+179),(77+168)),TextSecondary=Color3.fromRGB((99+61),(7+153),(49+121)),TextValue=Color3.fromRGB(
(101+119),(67+153),(225+5)),ButtonBg=Color3.fromRGB((10+35),(5+40),(27+28)),ButtonText=Color3.fromRGB((42+178),(84+136)
,(124+106)),SkipBg=Color3.fromRGB((57+13),(65+5),(25+60)),SkipText=Color3.fromRGB((22+218),(197+43),(228+17)),
Divider=Color3.fromRGB((14+46),(15+45),(54+16)),ToggleBtnBg=Color3.fromRGB((21+9),(23+7),(20+15)),
ToggleBtnStroke=Color3.fromRGB((24+36),(3+57),(54+16)),ToggleBtnText=Color3.fromRGB((52+188),(159+81),
(121+124))},light={MainBg=Color3.fromRGB((201+44),(145+100),(88+162)),MainBgTransparency=0,Stroke=
Color3.fromRGB((84+96),(126+54),(42+148)),TitleBarBg=Color3.fromRGB((41+184),(202+23),(120+115)),TitleSep=
Color3.fromRGB((1+179),(6+174),(67+123)),TextPrimary=Color3.fromRGB((5+15),(12+8),(13+17)),TextSecondary=
Color3.fromRGB((68+12),(31+49),(71+29)),TextValue=Color3.fromRGB((19+21),(26+14),(48+12)),ButtonBg=Color3.
fromRGB((82+128),(174+36),(134+91)),ButtonText=Color3.fromRGB((7+13),(11+9),(14+16)),SkipBg=Color3.fromRGB(
(125+65),(68+122),(20+185)),SkipText=Color3.fromRGB((16+4),(18+2),(10+20)),Divider=Color3.fromRGB((118+62),(144+36),
(127+63)),ToggleBtnBg=Color3.fromRGB((90+155),(67+178),(60+190)),ToggleBtnStroke=Color3.fromRGB((110+70),
(24+156),(24+166)),ToggleBtnText=Color3.fromRGB((5+15),(19+1),(8+22))}}local f=e[d.Theme]or e.dark
local function getSeaName()local g=game.PlaceId if g==2753915549 or g==
85211729168715 then return'Firs'..'t Sea'end if g==4442272183 or g==79091703265657
then return'Secon'..'d Sea'end if g==7449423635 or g==100117331123089 then return
'Thir'..'d Sea'end return'Unkno'..'wn Sea'end local g=game:GetService('Players')local h=
game:GetService('Replicat'..'edStorage')local i=game:GetService('TweenS'..'ervice')local
j=game:GetService('RunSe'..'rvice')local k=game:GetService('VirtualIn'..'putManager')
local l=game:GetService('Telepor'..'tService')local m=game:GetService('Virtu'..'alUser')
local n=g.LocalPlayer local o=unpack or table.unpack if getgenv().AB_Lock then
local p=n:FindFirstChild('Play'..'erGui')if p and p:FindFirstChild('ABUI')then warn(
'[AB '..a..'] Already running.')return end getgenv().AB_Lock=false end getgenv()
.AB_Lock=true do local p=n:FindFirstChild('Play'..'erGui')if p then for q,r in
ipairs(p:GetChildren())do if r.Name:match('^AB')then pcall(function()r:Destroy()
end)end end end end local p={Loaded=true,StartupTime=tick(),TPChase=true,AutoM1=
true,CameraLock=true,AutoCombo=true,AutoHop=false,FruitM1=true,Unbreakable=true,
NoClip=false,WalkWater=true,Target=nil,TargetIndex=1,TargetList={},FarBlacklist=
{},AllyBlacklist={},SafeZoneSkip={},TimeoutBlacklist={},ChaseSpeed=d.ChaseSpeed,
OrbitRadius=46.875,OrbitHeight=(12+4),AttackRange=187.5,BuddhaRange=(472+528),
MaxTargetDistance=(14242+60758),MinFlyHeight=(30+10),RequireOutsideSafeZone=true,RequirePvpOn
=true,RequireLevelRange=true,ComboIndex=1,CurrentComboWeapon=nil,AimPos=nil,
HopMinBounty=30000000,HopScanDepth=(87+13),HopState='off',HopStartTime=0,
LastAutoTeleport=0,TrackedTarget=nil,TrackedSince=0,DeathDodge=true,GunAimbot=
true,LastHealth=0}local q={StartTime=os.time(),StartBounty=0,LastBounty=0,
BountyEarned=0,TotalKills=0}local r={Fighting={},Fruit={},Gun={},Sword={}}local
s=nil local t={}local u={}local v={}local function log(...)if d.DebugLog then
print('[AB '..a..']',...)end end local function getChar()return n.Character end
local function getHRP()return getChar()and getChar():FindFirstChild(
'Humanoid'..'RootPart')end local function getHum()return getChar()and getChar():
FindFirstChildOfClass('Humanoid')end local function safeSetCFrame(w,x)w.CFrame=x
w.AssemblyLinearVelocity=Vector3.zero w.AssemblyAngularVelocity=Vector3.zero end
local function getRemotes()local w=h:FindFirstChild('Remotes')if not w then
return nil,nil end return w:FindFirstChild('CommF_'),w:FindFirstChild('CommE')
end local function commaFormat(w)w=math.floor(tonumber(w)or 0)local x=tostring(w
)local y repeat x,y=x:gsub('^(-?%d+)(%d%d%d)','%1,%2')until y==0 return x end
local function shortNumber(w)w=tonumber(w)or 0 if w>=1e9 then return string.
format('%.1fB',w/1e9)end if w>=1e6 then return string.format('%.1fM',w/1e6)end
if w>=1e3 then return string.format('%.1fK',w/1e3)end return tostring(math.
floor(w))end local function formatTime(w)local x=math.floor(w/(1596+2004))local y=math.
floor((w%(2442+1158))/(31+29))local z=w%(31+29) if x>0 then return string.format('%dH %'..'dM %dS',x,
y,z)end return string.format('%dM %dS',y,z)end local function getBounty(w)local
x=w:FindFirstChild('leade'..'rstats')if x then local y=x:FindFirstChild(
'Bounty'..'/Honor')if y and y:IsA('Valu'..'eBase')then return y.Value end end local y=w:
FindFirstChild('Data')local z=y and y:FindFirstChild('Bounty')if z and z:IsA(
'Valu'..'eBase')then return z.Value end return 0 end local function getLevel(w)local
x=w:FindFirstChild('Data')local y=x and x:FindFirstChild('Level')if y then
return y.Value end return w:GetAttribute('Level')end local function getBeli(w)
local x=w:FindFirstChild('Data')local y=x and x:FindFirstChild('Beli')if y then
return y.Value end return 0 end task.spawn(function()local w=n:WaitForChild(
'Allian'..'ceUtil',5)if not w then return end local function hookRemote(x,y)if not x
then return end if x:IsA('Remot'..'eEvent')then x.OnClientEvent:Connect(y)else x.
Event:Connect(y)end end local x=w:FindFirstChild('Alli'..'ances')if x then for y,z
in ipairs(x:GetChildren())do v[tonumber(z.Name)]=true end end hookRemote(w:
FindFirstChild('OnAllia'..'nceStart'),function(y,z)if y==n then v[z.UserId]=true end
if z==n then v[y.UserId]=true end end)hookRemote(w:FindFirstChild(
'OnAlli'..'anceEnd'),function(y,z)if y==n then v[z.UserId]=nil end if z==n then v[y.
UserId]=nil end end)end)local function dodgeDeath(w)local x=getHRP()local y=
getHum()if not(x and y and y.Health>0)then return end local z=x.CFrame local A=
tick()local B=j.Heartbeat:Connect(function()if tick()-A>w or y.Health<=0 then
conn:Disconnect()if y.Health>0 then x.CFrame=z x.AssemblyLinearVelocity=Vector3.
zero end return end x.CFrame=CFrame.new(z.Position.X,-199996.48,z.Position.Z)x.
AssemblyLinearVelocity=Vector3.zero end)end local function setupDeathDodge(w)if
not w then return end local x=w.ChildAdded:Connect(function(x)if not p.
DeathDodge then return end if x.Name=='Triden'..'tGrabZ'then task.spawn(function()
dodgeDeath(1.3)end)end end)table.insert(u,x)local y=w:FindFirstChildOfClass(
'Humanoid')if y then local z=y.AnimationPlayed:Connect(function(z)if not p.
DeathDodge then return end local A=z.Animation if A and(z.Name=='Saddi_Z'..'_Attack'
or(A.AnimationId and A.AnimationId:find('Saddi_Z')))then task.spawn(function()
dodgeDeath(1)end)end end)table.insert(u,z)end end n.CharacterAdded:Connect(
function(w)task.wait(1)if p.DeathDodge then setupDeathDodge(w)end end)if n.
Character then task.spawn(function()task.wait(1)if p.DeathDodge then
setupDeathDodge(n.Character)end end)end local function applyNoClip(w)if s then s
:Disconnect()s=nil end p.NoClip=w if not w then local x=getChar()if x then for y
,z in ipairs(x:GetDescendants())do if z:IsA('BasePart')then pcall(function()z.
CanCollide=true end)end end end return end s=j.Stepped:Connect(function()local x
=getChar()if not x then return end for y,z in ipairs(x:GetDescendants())do if z:
IsA('BasePart')then pcall(function()z.CanCollide=false end)end end end)end
local function applyWalkWater(w)p.WalkWater=w local x=workspace:FindFirstChild(
'Map')local y=x and x:FindFirstChild('WaterBa'..'se-Plane')if not y then return end
pcall(function()y.Size=w and Vector3.new((462+538),(20+92),(111+889))or Vector3.new((99+901),(72+8),
(849+151))end)end local function applyUnbreakable(w)if not w then return end pcall(
function()if w:GetAttribute('Unbreak'..'ableAll')~=true then w:SetAttribute(
'Unbreak'..'ableAll',true)end end)end local function enableUnbreakable()for w,x in
ipairs(t)do x:Disconnect()end t={}if not p.Unbreakable then return end
local function hook(w)if not w then return end applyUnbreakable(w)table.insert(t
,w:GetAttributeChangedSignal('Unbreak'..'ableAll'):Connect(function()if p.
Unbreakable then applyUnbreakable(w)end end))end if n.Character then hook(n.
Character)end table.insert(t,n.CharacterAdded:Connect(function(w)task.wait(0.3)
if p.Unbreakable then hook(w)end end))table.insert(t,workspace.ChildAdded:
Connect(function(w)if w.Name==n.Name and p.Unbreakable then hook(w)end end))
local w=workspace:FindFirstChild(n.Name)if w and p.Unbreakable then hook(w)end
end task.spawn(function()n.Idled:Connect(function()pcall(function()m:
CaptureController()m:ClickButton2(Vector2.new())end)end)while p.Loaded and d.
AntiAFK do task.wait((11+49))pcall(function()m:CaptureController()m:ClickButton2(
Vector2.new())end)pcall(function()k:SendKeyEvent(true,Enum.KeyCode.Space,false,
game)task.wait(0.05)k:SendKeyEvent(false,Enum.KeyCode.Space,false,game)end)end
end)g.PlayerRemoving:Connect(function(w)if w==n and d.AutoRejoin and p.Loaded
then pcall(function()l:Teleport(game.PlaceId,n,game.JobId)end)end end)local w={
Labels={},RiskLabels={},LastScan=0,ScanInterval=2}local function isVisibleChain(
x)local y=x while y and y~=game do if y:IsA('GuiO'..'bject')and not y.Visible then
return false end if y:IsA('LayerCo'..'llector')and not y.Enabled then return false
end y=y.Parent end return true end local function textMatchesInCombat(x)if type(
x)~='string'or#x==0 then return false end local y=x:lower()return y:find(
'in c'..'ombat',1,true)~=nil or(y:find('combat',1,true)~=nil and#y<(14+26))or x:find(
'\u{(1279+4947)}\u{95d8}\u{4e2d}',1,true)~=nil or x:find('\u{4ea4}\u{(2840+3386)}\u{4e2d}',1,
true)~=nil end local function textMatchesBountyRisk(x)if type(x)~='string'or#x==
0 then return false end local y=x:lower()return y:find('at risk',1,true)~=nil or
y:find('bounty '..'at risk',1,true)~=nil or y:find('honor '..'at risk',1,true)~=nil or(x
:find('\u{8cde}\u{91d1}',1,true)~=nil and(x:find('\u{(3189+2182)}\u{967a}',1,true)~=nil
or x:find('\u{30ea}\u{30b9}\u{30af}',1,true)~=nil))end local function
scanInCombatLabels()local x=n:FindFirstChild('Play'..'erGui')if not x then return
end w.Labels={}w.RiskLabels={}for y,z in ipairs(x:GetDescendants())do if(z:IsA(
'Text'..'Label')or z:IsA('TextB'..'utton'))then local A=z.Text if textMatchesInCombat(A)
then table.insert(w.Labels,z)if textMatchesBountyRisk(A)then table.insert(w.
RiskLabels,z)end end end end w.LastScan=tick()end local function isInCombat()
local x=tick()for y=#w.Labels,1,-1 do if not w.Labels[y]or not w.Labels[y].
Parent then table.remove(w.Labels,y)end end if#w.Labels==0 or(x-w.LastScan)>w.
ScanInterval then scanInCombatLabels()end for y,z in ipairs(w.Labels)do if
textMatchesInCombat(z.Text)and isVisibleChain(z)then return true end end return
false end local function isBountyLossCombat()local x=tick()for y=#w.RiskLabels,1
,-1 do if not w.RiskLabels[y]or not w.RiskLabels[y].Parent then table.remove(w.
RiskLabels,y)end end if(x-w.LastScan)>w.ScanInterval then scanInCombatLabels()
end for y,z in ipairs(w.RiskLabels)do if textMatchesBountyRisk(z.Text)and
isVisibleChain(z)then return true end end return false end local x={LastScan=0,
ScanInterval=1.5,Seen={}}local function scanAllyMessages()local y=tick()if y-x.
LastScan<x.ScanInterval then return end x.LastScan=y for z in pairs(x.Seen)do if
not z or not z.Parent then x.Seen[z]=nil end end local z=p.Target if not z then
return end local A=n:FindFirstChild('Play'..'erGui')if not A then return end for B,C
in ipairs(A:GetDescendants())do if(C:IsA('Text'..'Label')or C:IsA('TextB'..'utton'))and
isVisibleChain(C)and not x.Seen[C]then local D=C.Text:lower()if D:find(
'cannot attack play'..'ers in a safe zone',1,true)or D:find(
'\u{30bb}\u{30fc}\u{30d5}\u{30be}\u{30fc}\u{30f3}\u{(3194+1991)}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}'
,1,true)then x.Seen[C]=true p.SafeZoneSkip[z.UserId]=true p.Target=nil p.
TargetIndex=1 return end if D:find('cannot attack playe'..'rs on the same team',1,
true)or D:find('cannot attack '..'allied players',1,true)or D:find(
'\u{540c}\u{(2993+65)}\u{30c1}\u{30fc}\u{30e0}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}'
,1,true)or D:find(
'\u{(3972+1501)}\u{65b9}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}',1,true)then x
.Seen[C]=true if n.Team and z.Team and z.Team==n.Team then p.AllyBlacklist[z.
UserId]=true end p.Target=nil p.TargetIndex=1 return end end end end local y={}
local function removeNameESP(z)if z.Character and z.Character:FindFirstChild(
'Head')then local A=z.Character.Head:FindFirstChild('ABNa'..'meESP')if A then A:
Destroy()end end if y[z]then for A,B in ipairs(y[z])do pcall(function()B:
Disconnect()end)end y[z]=nil end end local function addNameESP(z)if z==n then
return end removeNameESP(z)local function setup(A)local B=A:WaitForChild('Head',
5)local C=A:WaitForChild('Humanoid',5)local D=A:WaitForChild('Humanoid'..'RootPart',
5)if not(B and C and D)then return end local E=B:FindFirstChild('ABNa'..'meESP')if E
then E:Destroy()end local F=Instance.new('Billbo'..'ardGui')F.Name='ABNa'..'meESP'F.Size
=UDim2.new(0,(114+86),0,(6+24))F.StudsOffset=Vector3.new(0,3,0)F.AlwaysOnTop=true F.
Adornee=B F.Parent=B local G=Instance.new('Frame')G.Size=UDim2.new(0,(2+22),0,(20+4))G.
Position=UDim2.new(0,0,0.5,-(6+6))G.BackgroundTransparency=1 G.Parent=F local H=
Instance.new('Image'..'Label')H.Size=UDim2.new(1,0,1,0)H.BackgroundTransparency=1 H.
BorderSizePixel=0 H.Parent=G Instance.new('UICorner',H).CornerRadius=UDim.new(1,
0)local I=Instance.new('Text'..'Label')I.AnchorPoint=Vector2.new(0,0.5)I.Position=
UDim2.new(0,(14+16),0.5,0)I.Size=UDim2.new(1,-(10+20),1,0)I.BackgroundTransparency=1 I.
TextColor3=Color3.new(1,1,1)I.TextStrokeTransparency=0.5 I.Font=Enum.Font.
GothamBold I.TextScaled=true I.RichText=true I.TextXAlignment=Enum.
TextXAlignment.Left I.Parent=F task.spawn(function()local J,K=pcall(function()
return g:GetUserThumbnailAsync(z.UserId,Enum.ThumbnailType.HeadShot,Enum.
ThumbnailSize.Size48x48)end)if J and K and H and H.Parent then H.Image=K end end
)local function update()if not(D and n.Character and n.Character:FindFirstChild(
'Humanoid'..'RootPart'))then return end local J=n.Character.HumanoidRootPart local K
=(J.Position-D.Position).Magnitude I.Text=string.format(
[[<font color='rgb((56+199),(55+200),(217+38))'>%s</font> <font color='rgb(0,(131+124),0)'>%.0fm</font>
<font color='rgb(0,(4+251),(247+8))'>[%d/%d]</font>]]
,z.Name,K,math.floor(C.Health),math.max(1,math.floor(C.MaxHealth)))end update()
local J=y[z]or{}table.insert(J,C.HealthChanged:Connect(update))table.insert(J,j.
RenderStepped:Connect(update))y[z]=J end local A=y[z]or{}table.insert(A,z.
CharacterAdded:Connect(setup))y[z]=A if z.Character then setup(z.Character)end
end for z,A in ipairs(g:GetPlayers())do addNameESP(A)end g.PlayerAdded:Connect(
function(z)addNameESP(z)end)g.PlayerRemoving:Connect(function(z)removeNameESP(z)
end)local z={}local A=0.3 local function isInSafeZone(B)local C=tick()local D=z[
B.UserId]if D and D.expires>C then return D.inSafe end local E=false local F=B.
Character local G=F and F:FindFirstChild('Humanoid'..'RootPart')local H=workspace:
FindFirstChild('_World'..'Origin')if G and H then local I=H:FindFirstChild(
'Safe'..'Zones')or H for J,K in ipairs(I:GetChildren())do local L=K:FindFirstChild(
'Mesh')if L and K:IsA('BasePart')then if(G.Position-K.Position).Magnitude<=K.
Size.X*L.Scale.X/2 then E=true break end end end end z[B.UserId]={inSafe=E,
expires=C+A}return E end local function isPvpOff(B)return B:GetAttribute(
'PvpDi'..'sabled')==true end local function isLevelEligible(B)if B==n then return
false end local C=getLevel(n)if not C or C<=0 then return true end local D=
getLevel(B)if not D or D<=0 then return false end return D>=C*(1-d.
LevelTolerance)and D<=C*(1+d.LevelTolerance)end local function inKillOnSight(B)
for C,D in ipairs(d.KillOnSightList)do if D==B.Name then return true end end
return false end local function isUnderwater(B)local C=B.Character local D=C and
C:FindFirstChild('Humanoid'..'RootPart')if not D then return false end return D.
Position.Y<d.UnderwaterYThreshold end local function isAttackable(B)if B==n then
return false end if v[B.UserId]then return false end if p.AllyBlacklist[B.UserId
]then return false end if p.TimeoutBlacklist[B.UserId]then return false end if
isUnderwater(B)then return false end if p.RequirePvpOn and isPvpOff(B)then
return false end if p.RequireOutsideSafeZone and isInSafeZone(B)then if not
isInCombat()then return false end if p.SafeZoneSkip[B.UserId]then return false
end end if p.RequireLevelRange and not isLevelEligible(B)and not inKillOnSight(B
)then return false end return true end local function isEnemyWithinRange(B)local
C=getHRP()if not C then return false end for D,E in ipairs(g:GetPlayers())do if
E~=n and isAttackable(E)then local F=E.Character local G=F and F:FindFirstChild(
'Humanoid'..'RootPart')local H=F and F:FindFirstChildOfClass('Humanoid')if G and H
and H.Health>0 then if(G.Position-C.Position).Magnitude<=B then return true end
end end end return false end local function hookPlayer(B)if B==n then return end
local C={}local function hookChar(D)for E,F in ipairs(C)do F:Disconnect()end C={
}local E=D:WaitForChild('Humanoid',5)if not E then return end table.insert(C,E.
Died:Connect(function()local F=getHRP()local G=D:FindFirstChild(
'Humanoid'..'RootPart')if F and G and(F.Position-G.Position).Magnitude<=(861+1139) then q.
TotalKills=q.TotalKills+1 end end))end B.CharacterAdded:Connect(hookChar)if B.
Character then hookChar(B.Character)end end for B,C in ipairs(g:GetPlayers())do
hookPlayer(C)end g.PlayerAdded:Connect(hookPlayer)local B=false local function
doHopOnce()local C=h local D=C:FindFirstChild('__Serve'..'rBrowser')if not D then
return false end local E=false for F=1,(95+5) do if E then break end if not p.
Loaded or p.HopState~='hopping'then break end local G,H=pcall(function()return D
:InvokeServer(F)end)if G and type(H)=='table'then for I,J in pairs(H)do if type(
J)=='table'and type(J.Bounty)=='number'and J.Bounty>=p.HopMinBounty then local K
=pcall(function()D:InvokeServer('teleport',I)end)if K then E=true break end end
end end task.wait(0.1)end return E end local function startHopLoop()if B then
return end B=true task.spawn(function()while p.Loaded and p.HopState=='hopping'
do local C=doHopOnce()if C then p.HopState='off'p.StartupTime=tick()q.LastBounty
=0 task.wait(3)else task.wait(1)end end B=false end)end task.spawn(function()
task.wait(1)q.StartBounty=getBounty(n)q.LastBounty=q.StartBounty while p.Loaded
do task.wait(1)local C=getBounty(n)or 0 if q.LastBounty==0 then q.LastBounty=C
end if tick()-p.StartupTime<d.HopGraceSeconds then q.LastBounty=C continue end
if C<q.LastBounty then local D=q.LastBounty-C q.BountyEarned=math.max(0,q.
BountyEarned-D)q.LastBounty=C if p.HopState~='hopping'then p.HopState='hopping'
startHopLoop()end elseif C>q.LastBounty then q.BountyEarned=q.BountyEarned+(C-q.
LastBounty)q.LastBounty=C end end end)task.spawn(function()task.wait(2)for C=1,5
do if not p.Loaded then return end local D=false local E=workspace:
FindFirstChild('Map')if E then for F,G in ipairs({'Circle'..'Island',
'GhostShi'..'pInterior'})do local H=E:FindFirstChild(G)if H then for I,J in ipairs(H
:GetDescendants())do if J.Name=='Lava'..'Parts'then J:Destroy()D=true end end end
end end if D then return end task.wait(2)end end)task.spawn(function()if not d.
AutoJoinTeam then return end task.wait(2)for C=1,(2+13) do if not p.Loaded or n.Team
then return end local D=getRemotes()if D then pcall(function()D:InvokeServer(
'SetTeam',d.AutoJoinTeam)end)task.wait(0.3)if n.Team then return end end task.
wait(2)end end)local function forceFPSBoost()local C=game:GetService('Lighting')
local D=workspace:FindFirstChildOfClass('Terrain')if D then D.WaterWaveSize=0 D.
WaterWaveSpeed=0 D.WaterReflectance=0 D.WaterTransparency=0 end C.GlobalShadows=
false C.FogEnd=9e9 pcall(function()settings().Rendering.QualityLevel=1 end)for E
,F in pairs(game:GetDescendants())do if F:IsA('Part')or F:IsA('UnionOp'..'eration')
or F:IsA('MeshPart')or F:IsA('CornerW'..'edgePart')or F:IsA('Trus'..'sPart')then pcall(
function()F.Material=Enum.Material.Plastic F.Reflectance=0 end)elseif F:IsA(
'Decal')then pcall(function()F.Transparency=1 end)elseif F:IsA('Particl'..'eEmitter'
)or F:IsA('Trail')then pcall(function()F.Lifetime=NumberRange.new(0)end)elseif F
:IsA('Expl'..'osion')then pcall(function()F.BlastPressure=1 F.BlastRadius=1 end)end
end for E,F in pairs(C:GetDescendants())do if F:IsA('BlurE'..'ffect')or F:IsA(
'SunRay'..'sEffect')or F:IsA('ColorCorre'..'ctionEffect')or F:IsA('Bloom'..'Effect')or F:
IsA('DepthOfFi'..'eldEffect')then pcall(function()F.Enabled=false end)end end for E,
F in pairs(workspace:GetDescendants())do if F:IsA('Force'..'Field')or F:IsA(
'Sparkles')or F:IsA('Smoke')or F:IsA('Fire')then pcall(function()F:Destroy()end)
end end end task.spawn(function()task.wait(0.5)while p.Loaded do pcall(
forceFPSBoost)task.wait((39+21))end end)local C,D=0,0 j.RenderStepped:Connect(
function()C=C+1 end)task.spawn(function()while p.Loaded do task.wait(1)D=C C=0
end end)task.spawn(function()task.wait(1)applyWalkWater(true)while p.Loaded do
task.wait(5)if p.WalkWater then local E=workspace:FindFirstChild('Map')local F=E
and E:FindFirstChild('WaterBa'..'se-Plane')if F and F.Size.Y<(27+73) then pcall(function
()F.Size=Vector3.new((390+610),(16+96),(554+446))end)end end end end)task.spawn(function()
while p.Loaded do local E=getChar()if E then local F,G=getRemotes()if G then
pcall(function()G:FireServer('Ken',true)end)end if F then pcall(function()if not
E:HasTag('Buso')then F:InvokeServer('BuyHaki','Buso')elseif not E:
FindFirstChild('HasBuso')then F:InvokeServer('Buso')end end)end if G and
isEnemyWithinRange(d.V3ActivationRange)then pcall(function()G:FireServer(
'Activat'..'eAbility')end)end pcall(function()local H=n:FindFirstChild('Backpack')
local I=H and H:FindFirstChild('Awak'..'ening')local J=E:FindFirstChild('RaceE'..'nergy'
)local K=E:FindFirstChild('RaceTra'..'nsformed')if I and J and K and J.Value>=1 and
not K.Value then I.RemoteFunction:InvokeServer({true})end end)end task.wait(0.5)
end end)local function getNearestAttackableHRPPos()local E=getHRP()if not E then
return nil end local F,G=nil,math.huge for H,I in ipairs(g:GetPlayers())do if
isAttackable(I)then local J=I.Character local K=J and J:FindFirstChild(
'Humanoid'..'RootPart')local L=J and J:FindFirstChildOfClass('Humanoid')if K and L
and L.Health>0 then local M=(K.Position-E.Position).Magnitude if M<G then G=M F=
K.Position end end end end return F end task.spawn(function()while p.Loaded do
task.wait(d.AimPosUpdateRate)local E=p.CameraLock or p.AutoCombo or p.AutoM1 or
p.GunAimbot if not E then p.AimPos=nil continue end local F=p.Target local G=F
and F.Character local H=G and G:FindFirstChild('Head')local I=G and G:
FindFirstChild('Humanoid'..'RootPart')if H then p.AimPos=H.Position elseif I then p.
AimPos=I.Position else p.AimPos=getNearestAttackableHRPPos()end end end)pcall(
function()local E E=hookmetamethod(game,'__nam'..'ecall',newcclosure(function(F,...)
local G=p.AimPos local H=getnamecallmethod()local I={...}if p.GunAimbot and G
and H=='FireS'..'erver'then if tostring(F):find('ShootG'..'unEvent')then local J=p.
Target if J and J.Character then local K=J.Character:FindFirstChild('Upper'..'Torso'
)or J.Character:FindFirstChild('Humanoid'..'RootPart')if K then I[1]=G I[2]={K}
return E(F,o(I))end end end end if not G then return E(F,...)end if H==
'Invoke'..'Server'then local J=I[1]if(J=='X'or J=='C')and typeof(I[2])=='Vector3'
then I[2]=G return E(F,o(I))end return E(F,...)end if H=='FireS'..'erver'then if
typeof(I[1])=='Vector3'then I[1]=G elseif typeof(I[2])=='Vector3'then I[2]=G
elseif typeof(I[2])=='CFrame'then I[2]=CFrame.new(G)end return E(F,o(I))end
return E(F,...)end))end)j:BindToRenderStep('ABAi'..'mLock',Enum.RenderPriority.
Camera.Value+1,function()if not p.CameraLock then return end local E=p.Target if
not E or not E.Character then return end local F=E.Character:FindFirstChild(
'Head')if not F then return end local G=workspace.CurrentCamera if not G then
return end G.CFrame=CFrame.lookAt(G.CFrame.Position,F.Position)end)local E={[
'Combat']=true,['Dark'..' Step']=true,['Electr'..'ic Claw']=true,['Dragon'..' Talon']=true,[
'Super'..'human']=true,['Death'..' Step']=true,['Sharkma'..'n Karate']=true,['Godhuman']=
true,['Sangui'..'ne Art']=true}local function getToolType(F)local G=F:GetAttribute(
'Weapo'..'nType')or F:GetAttribute('ItemType')if type(G)=='string'then local H=G:
lower()if H:find('sword')then return'Sword'end if H:find('gun')then return'Gun'
end if H:find('melee')or H:find('fighting')then return'Fighting'end if H:find(
'fruit')then return'Fruit'end end if F:GetAttribute('Swor'..'dType')then return
'Sword'end if F:GetAttribute('GunType')then return'Gun'end if F:GetAttribute(
'Frui'..'tType')then return'Fruit'end if E[F.Name]then return'Fighting'end if F:
FindFirstChild('Sword'..'Remote')then return'Sword'end if F:FindFirstChild(
'GunR'..'emote')then return'Gun'end if F:FindFirstChild('Fruit'..'Remote')then return
'Fruit'end return nil end local function findToolByType(F)local G=n.Character if
G then for H,I in ipairs(G:GetChildren())do if I:IsA('Tool')and getToolType(I)==
F then return I,true end end end local H=n:FindFirstChild('Backpack')if not H
then return nil end for I,J in ipairs(H:GetChildren())do if J:IsA('Tool')and
getToolType(J)==F then return J,false end end return nil end local function
equipTool(F)local G=getChar()if not G then return false end local H=G:
FindFirstChildOfClass('Humanoid')if not H then return false end return pcall(
function()H:EquipTool(F)end)end local function fireKey(F)local G=Enum.KeyCode[F]
if not G then return end pcall(function()k:SendKeyEvent(true,G,false,game)task.
wait(0.03)k:SendKeyEvent(false,G,false,game)end)end local function
snapFaceToTarget()local F=p.Target if not F or not F.Character then return end
local G=F.Character:FindFirstChild('Head')local H=getHRP()if not(G and H)then
return end safeSetCFrame(H,CFrame.lookAt(H.CFrame.Position,G.Position))end
local function moveMouseToTarget()local F=p.Target if not F or not F.Character
then return end local G=F.Character:FindFirstChild('Head')if not G then return
end local H=workspace.CurrentCamera if not H then return end local I,J=H:
WorldToViewportPoint(G.Position)if not J then return end pcall(function()k:
SendMouseMoveEvent(I.X,I.Y,game)end)end task.spawn(function()while p.Loaded do
task.wait(0.08)local F=p.Target if not F or not F.Character then continue end
local G=F.Character:FindFirstChildOfClass('Humanoid')local H=F.Character:
FindFirstChild('Humanoid'..'RootPart')local I=getHRP()if not(G and G.Health>0 and H
and I)then continue end if not isAttackable(F)then continue end if(H.Position-I.
Position).Magnitude>d.SkillMaxRange then continue end local J=d.ComboOrder local
K=#J if K==0 then continue end local L=J[p.ComboIndex]local M,N=findToolByType(L
)if not M then p.ComboIndex=(p.ComboIndex%K)+1 continue end p.ComboIndex=(p.
ComboIndex%K)+1 p.CurrentComboWeapon=L if L=='Fighting'and(H.Position-I.Position
).Magnitude>(47+33) then continue end if not N then if not equipTool(M)then continue
end task.wait(d.EquipWait)end local O=p.Target if not O or not O.Character then
continue end local P=d.SkillKeys[L]or{'Z','X','C','V','F'}local Q=d.
SkillCooldowns[L]or{}for R,S in ipairs(P)do local T=r[L]local U=Q[R]or 0.5 local
V=tick()if T and(T[S]or 0)>V then continue end snapFaceToTarget()
moveMouseToTarget()fireKey(S)if T then T[S]=tick()+U end task.wait(d.
SkillInterval)end end end)local F=false local function chaseLoop(G)local H=
getHum()if H then H:ChangeState(Enum.HumanoidStateType.Physics)end do local I=
getHRP()if I and I.Position.Y<5 then safeSetCFrame(I,CFrame.new(I.Position.X,p.
MinFlyHeight+(1+19),I.Position.Z))end end local I,J,K=0,false,nil local L,M=nil,0
local N=d.OrbitSpeedPercent/(1+9) local O=N local P=(math.random()>0.5)and 1 or-1
local Q=tick()+math.random(2,5)local R,S=false,0 while p.TPChase and p.Target==G
and p.Loaded do local T=getHRP()local U=G.Character local V=U and U:
FindFirstChild('Humanoid'..'RootPart')local W=U and U:FindFirstChildOfClass(
'Humanoid')if not(T and V and W)or W.Health<=0 then break end local X=V.Position
local Y=T.Position local Z=(X-Y).Magnitude local _=p.ChaseSpeed if Z<=d.
CloseChaseRange then _=p.ChaseSpeed*d.CloseChaseMultiplier end if not R and Z>p.
MaxTargetDistance then local aa=false for ab,ac in ipairs(g:GetPlayers())do if
ac~=n and ac~=G then local ad=ac.Character and ac.Character:FindFirstChild(
'Humanoid'..'RootPart')local ae=ac.Character and ac.Character:FindFirstChildOfClass(
'Humanoid')if ad and ae and ae.Health>0 and(ad.Position-Y).Magnitude<=(1467+33) then
aa=true break end end end if not aa then R=true S=tick()+3 T.Anchored=true else
p.Target=nil break end end if R then if Z<=p.MaxTargetDistance then R=false T.
Anchored=false safeSetCFrame(T,CFrame.new(T.Position.X,math.max(T.Position.Y,p.
MinFlyHeight),T.Position.Z))J=false K=nil elseif tick()>=S then R=false T.
Anchored=false p.FarBlacklist[G.UserId]=tick()+(7+3) p.Target=nil break else task.
wait(0.05)end end if not R then local aa=X+Vector3.new(0,p.OrbitHeight,0)if aa.Y
<p.MinFlyHeight then aa=Vector3.new(aa.X,p.MinFlyHeight,aa.Z)end local ab=(
Vector3.new(X.X,Y.Y,X.Z)-Y).Magnitude if not J and ab<p.OrbitRadius+(9+1) then J=
true local ac=Y-aa I=math.atan2(ac.Z,ac.X)K=aa end if J then local ac=math.min(
task.wait(),0.05)if K and(K-aa).Magnitude>(16+44) then K=aa end if not K then K=aa
end K=K:Lerp(aa,math.min(1,(7+8)*ac))if K.Y<p.MinFlyHeight then K=Vector3.new(K.X,p
.MinFlyHeight,K.Z)end if tick()>=Q then P=P*-1 Q=tick()+math.random(2,5)end I=I+
O*P*ac local ad=Vector3.new(math.cos(I)*p.OrbitRadius,0,math.sin(I)*p.
OrbitRadius)local ae=K+ad if ae.Y<p.MinFlyHeight then ae=Vector3.new(ae.X,p.
MinFlyHeight,ae.Z)end local af=(ae-T.Position).Magnitude if af>8 then ae=T.
Position+(ae-T.Position).Unit*8 end safeSetCFrame(T,CFrame.lookAt(ae,Vector3.
new(X.X,ae.Y,X.Z)))if L then local ag=(T.Position-L).Magnitude if ag>8 then M=M+
1 if M>=3 then O=math.max(3,O*0.7)M=0 end else M=math.max(0,M-1)O=math.min(N,O+
0.2)end end L=ae else local ac=(aa-Y).Magnitude if ac<5 then J=true K=aa local
ad=Y-aa I=math.atan2(ad.Z,ad.X)else local ad=math.min(task.wait(),0.05)local ae=
math.min(ac,_*ad)local af=(aa-Y).Unit local ag=Y+af*ae if ag.Y<p.MinFlyHeight
then ag=Vector3.new(ag.X,p.MinFlyHeight,ag.Z)end safeSetCFrame(T,CFrame.lookAt(
ag,Vector3.new(X.X,ag.Y,X.Z)))end end end end local aa=getHRP()if aa then aa.
Anchored=false end if H then H:ChangeState(Enum.HumanoidStateType.Running)end
end local function getEquippedTool()local aa=getChar()if not aa then return nil
end for ab,ac in ipairs(aa:GetChildren())do if ac:IsA('Tool')then return ac end
end for ab,ac in ipairs(aa:GetDescendants())do if ac:IsA('Tool')then return ac
end end return nil end local function getRange()local aa=getChar()if aa and(aa:
FindFirstChild('Buddha')or(getHRP()and getHRP():FindFirstChild('Buddha')))then
return d.BuddhaFastRange end return p.AttackRange end local function autoM1()
local aa=getChar()local ab=getHRP()if not(aa and ab)then return end local ac=
getEquippedTool()if not ac then return end local ad=getRange()local ae={}local
af=nil for ag,G in ipairs(g:GetPlayers())do if G~=n and isAttackable(G)then
local H=G.Character local I=H and H:FindFirstChild('Humanoid'..'RootPart')local J=H
and H:FindFirstChild('Head')local K=H and H:FindFirstChildOfClass('Humanoid')if
H and I and J and K and K.Health>0 and not H:GetAttribute('IsBoat')then if(I.
Position-ab.Position).Magnitude<=ad then table.insert(ae,{H,J})if not af then af
=J end end end end end if not af then return end if ac:FindFirstChild(
'LeftCli'..'ckRemote')then local ag=1 for G,H in ipairs(ae)do local I=H[1]:
FindFirstChild('Humanoid'..'RootPart')if I then local J=(I.Position-ab.Position).
Unit pcall(function()ac.LeftClickRemote:FireServer(J,ag)end)ag=ag+1 end end
return end local ag=h:FindFirstChild('Modules')local G=ag and ag:FindFirstChild(
'Net')if not G then return end local H=G:FindFirstChild('RE/Regis'..'terAttack')
local I=G:FindFirstChild('RE/Regi'..'sterHit')if not(H and I)then return end pcall(
function()H:FireServer(0.1)I:FireServer(af,ae)end)end local function
collectLeftClickRemotes()local aa={}local ab=getChar()if ab then for ac,ad in
ipairs(ab:GetDescendants())do if ad:IsA('Remot'..'eEvent')and ad.Name==
'LeftCli'..'ckRemote'then aa[ad]=true end end end local ac=n:FindFirstChild(
'Backpack')if ac then for ad,ae in ipairs(ac:GetDescendants())do if ae:IsA(
'Remot'..'eEvent')and ae.Name=='LeftCli'..'ckRemote'then aa[ae]=true end end end return
aa end local function getNearestEnemyHRP()local aa=getHRP()if not aa then return
nil end local ab,ac=nil,math.huge for ad,ae in ipairs(g:GetPlayers())do if ae~=n
and isAttackable(ae)then local af=ae.Character local ag=af and af:
FindFirstChild('Humanoid'..'RootPart')local G=af and af:FindFirstChildOfClass(
'Humanoid')if ag and G and G.Health>0 and not af:GetAttribute('IsBoat')then
local H=(ag.Position-aa.Position).Magnitude if H<ac then ac=H ab=ag end end end
end return ab end local function fruitM1Tick()local aa=getChar()local ab=getHRP(
)if not(aa and ab)then return end local ac=collectLeftClickRemotes()local ad=
getNearestEnemyHRP()local ae=ad and(ad.Position-ab.Position).Unit or ab.CFrame.
LookVector for af in pairs(ac)do if not af.Parent then ac[af]=nil else pcall(
function()af:FireServer(ae,1)end)end end end task.spawn(function()while p.Loaded
do task.wait(d.FruitM1Interval)if not p.FruitM1 then continue end if p.HopState
~='off'then continue end pcall(fruitM1Tick)end end)local function priorityScore(
aa,ab)local ac=aa.Character local ad=ac and ac:FindFirstChild('Humanoid'..'RootPart'
)local ae=ac and ac:FindFirstChildOfClass('Humanoid')if not(ad and ae)then
return math.huge end if inKillOnSight(aa)then return-1E9 end local af=ab and(ad.
Position-ab).Magnitude or math.huge local ag=d.TargetPriority if ag=='Weakest'
then return ae.Health end if ag=='Highes'..'tLevel'then return-(getLevel(aa)or 0)end
if ag=='Highes'..'tBounty'then return-(getBounty(aa)or 0)end return af end
local function rebuildTargetList()local aa=getHRP()local ab={}if aa then for ac,
ad in pairs(p.FarBlacklist)do if tick()>=ad then p.FarBlacklist[ac]=nil end end
for ac in pairs(p.SafeZoneSkip)do local ad=g:GetPlayerByUserId(ac)if not ad or
not isInSafeZone(ad)then p.SafeZoneSkip[ac]=nil end end local ac=aa.Position for
ad,ae in ipairs(g:GetPlayers())do if ae~=n and not p.FarBlacklist[ae.UserId]and
isAttackable(ae)then local af=ae.Character local ag=af and af:FindFirstChild(
'Humanoid'..'RootPart')local G=af and af:FindFirstChildOfClass('Humanoid')if ag and
G and G.Health>0 and not af:GetAttribute('IsBoat')then local H=(ag.Position-ac).
Magnitude if H<=p.MaxTargetDistance or inKillOnSight(ae)then table.insert(ab,{
Player=ae,Distance=H,Score=priorityScore(ae,ac)})end end end end table.sort(ab,
function(ad,ae)return ad.Score<ae.Score end)end p.TargetList=ab if#ab==0 or p.
HopState~='off'then p.TargetIndex=1 p.Target=nil else if p.TargetIndex>#ab then
p.TargetIndex=1 end p.Target=ab[p.TargetIndex].Player end end local function
anchorCharacter()local aa=getHRP()local ab=getHum()if not aa then return false
end if ab then pcall(function()ab:ChangeState(Enum.HumanoidStateType.Physics)end
)ab.PlatformStand=true end aa.Anchored=true aa.AssemblyLinearVelocity=Vector3.
zero aa.AssemblyAngularVelocity=Vector3.zero return true end local function
unanchorCharacter()local aa=getHRP()local ab=getHum()if aa then aa.Anchored=
false aa.AssemblyLinearVelocity=Vector3.zero aa.AssemblyAngularVelocity=Vector3.
zero end if ab then ab.PlatformStand=false pcall(function()ab:ChangeState(Enum.
HumanoidStateType.Running)end)end end applyNoClip(true)enableUnbreakable()local
aa=false task.spawn(function()while p.Loaded do task.wait(0.2)if not aa and p.
HopState=='off'then local ab=getChar()local ac=getHum()if ab and ac and ac.Sit
and ac.Health>0 then if p.Target or isBountyLossCombat()or isInCombat()then aa=
true local ad,ae,af,ag=p.TPChase,p.AutoM1,p.AutoCombo,p.FruitM1 p.TPChase,p.
AutoM1,p.AutoCombo,p.FruitM1=false,false,false,false ac.Jump=true pcall(function
()ac:ChangeState(Enum.HumanoidStateType.Jumping)end)task.wait(0.2)ac.Sit=false
task.wait(0.5)p.TPChase,p.AutoM1,p.AutoCombo,p.FruitM1=ad,ae,af,ag aa=false end
end end end end)task.spawn(function()while p.Loaded do task.wait(0.2)if tick()-p
.StartupTime<d.HopGraceSeconds then continue end if p.HopState=='off'and not p.
Target then p.HopState='waiting'p.HopStartTime=tick()end if p.HopState==
'waiting'then local ab=getHRP()local ac=getHum()if ab and ac then local ad=
workspace:FindFirstChild('Map')local ae=ad and ad:FindFirstChild(
'WaterBa'..'se-Plane')local af if ae then af=ae.Position.Y+(ae.Size.Y/2)+d.
WaterSurfaceMargin else af=ab.Position.Y end if not ab.Anchored then pcall(
function()ac:ChangeState(Enum.HumanoidStateType.Physics)ac.PlatformStand=true
end)ab.Anchored=true end ab.CFrame=CFrame.new(ab.Position.X,af,ab.Position.Z)ab.
AssemblyLinearVelocity=Vector3.zero if not isInCombat()and not
isBountyLossCombat()then p.HopState='hopping'ab.Anchored=false pcall(function()
ac.PlatformStand=false ac:ChangeState(Enum.HumanoidStateType.Running)end)
startHopLoop()end end elseif p.HopState=='hopping'then p.Target=nil p.AimPos=nil
local ab=getHRP()if ab and ab.Anchored then ab.Anchored=false local ac=getHum()
if ac then ac.PlatformStand=false pcall(function()ac:ChangeState(Enum.
HumanoidStateType.Running)end)end end end end end)task.spawn(function()while p.
Loaded do task.wait(0.1)local ab=getChar()local ac=ab and ab:
FindFirstChildOfClass('Humanoid')local ad=ab and ab:FindFirstChild(
'Humanoid'..'RootPart')if ac and ad and ac.Health>0 then if p.LastHealth==0 then p.
LastHealth=ac.Health elseif ac.Health<p.LastHealth then local ae=nil local af=
(170+30) for ag,G in ipairs(g:GetPlayers())do if G~=n and not isPvpOff(G)then local H
=G.Character local I=H and H:FindFirstChild('Humanoid'..'RootPart')local J=H and H:
FindFirstChildOfClass('Humanoid')if I and J and J.Health>0 then local K=(I.
Position-ad.Position).Magnitude if K<=af then af=K ae=G end end end end if ae
then p.TimeoutBlacklist[ae.UserId]=nil p.FarBlacklist[ae.UserId]=nil p.
AllyBlacklist[ae.UserId]=nil p.SafeZoneSkip[ae.UserId]=nil p.Target=ae p.
TrackedTarget=ae p.TrackedSince=tick()p.HopState='off'end end p.LastHealth=ac.
Health elseif ac and ac.Health<=0 then p.LastHealth=0 end end end)local ab=0
local ac=0 local ad=j.Heartbeat:Connect(function()pcall(scanAllyMessages)if
tick()-ac>1 then ac=tick()local ad=p.Target rebuildTargetList()if p.Target then
if p.TrackedTarget~=p.Target then p.TrackedTarget=p.Target p.TrackedSince=tick()
elseif tick()-p.TrackedSince>d.TargetHoldLimit then p.TimeoutBlacklist[p.Target.
UserId]=true p.Target=nil p.TargetIndex=1 p.TrackedTarget=nil end else p.
TrackedTarget=nil end if ad and p.Target and d.TargetPriority=='Nearest'then for
ae,af in ipairs(p.TargetList)do if af.Player==ad then p.TargetIndex=ae p.Target=
ad break end end end end if p.TPChase and not F and p.HopState=='off'then local
ad=p.Target local ae=ad and ad.Character and ad.Character:FindFirstChildOfClass(
'Humanoid')if ad and ae and ae.Health>0 then F=true task.spawn(function()
chaseLoop(ad)F=false end)end end if p.AutoM1 and p.HopState=='off'then local ad=
tick()if ad-ab>=0.1 then pcall(autoM1)ab=ad end end end)local ae=Instance.new(
'Scre'..'enGui')ae.Name='ABUI'ae.ResetOnSpawn=false ae.Parent=n:WaitForChild(
'Play'..'erGui')local af=Instance.new('Frame')af.Size=UDim2.new(0,(440+60),0,(375+55))af.
AnchorPoint=Vector2.new(0.5,0.5)af.Position=UDim2.new(0.5,0,0.5,0)af.
BackgroundColor3=f.MainBg af.BackgroundTransparency=0.3 af.BorderSizePixel=0 af.
Active=true af.Draggable=true af.Visible=false af.Parent=ae Instance.new(
'UICorner',af).CornerRadius=UDim.new(0,(3+7))local ag=Instance.new('UIStroke',af)ag
.Color=f.Stroke ag.Thickness=1 local G=Instance.new('Frame')G.Size=UDim2.new(1,0
,0,(29+7))G.BackgroundColor3=f.TitleBarBg G.BackgroundTransparency=0.3 G.
BorderSizePixel=0 G.Parent=af Instance.new('UICorner',G).CornerRadius=UDim.new(0
,(4+6))local H=Instance.new('Frame')H.Size=UDim2.new(1,0,0,(6+4))H.Position=UDim2.new(
0,0,1,-(7+3))H.BackgroundColor3=f.TitleBarBg H.BackgroundTransparency=0.3 H.
BorderSizePixel=0 H.Parent=G local I=Instance.new('Frame')I.Size=UDim2.new(1,-(10+6)
,0,1)I.Position=UDim2.new(0,8,1,-1)I.BackgroundColor3=f.TitleSep I.
BorderSizePixel=0 I.Parent=G local J=Instance.new('Text'..'Label')J.Size=UDim2.new(
0.45,-8,1,0)J.Position=UDim2.new(0,(10+2),0,0)J.BackgroundTransparency=1 J.Text=
'Auto bo'..'unty | '..getSeaName()J.TextColor3=f.TextPrimary J.Font=Enum.Font.
GothamBold J.TextSize=(12+3) J.TextXAlignment=Enum.TextXAlignment.Left J.
TextTruncate=Enum.TextTruncate.AtEnd J.Parent=G local K=Instance.new('Frame')K.
Size=UDim2.new(0.42,0,1,-6)K.Position=UDim2.new(0.45,0,0,3)K.
BackgroundTransparency=1 K.Parent=G local L=Instance.new('Image'..'Label')L.Size=
UDim2.new(0,(10+18),0,(12+16))L.Position=UDim2.new(1,-(24+4),0.5,-(12+2))L.BackgroundColor3=Color3
.fromRGB((125+75),(139+61),(30+170))L.BackgroundTransparency=0.3 L.BorderSizePixel=0 L.Parent=K
Instance.new('UICorner',L).CornerRadius=UDim.new(1,0)local M=Instance.new(
'Frame')M.Size=UDim2.new(1,-(3+31),1,0)M.Position=UDim2.new(0,0,0,0)M.
BackgroundTransparency=1 M.Parent=K local N=Instance.new('Text'..'Label')N.Size=
UDim2.new(1,0,0.5,0)N.Position=UDim2.new(0,0,0,0)N.BackgroundTransparency=1 N.
Text=n.DisplayName N.TextColor3=f.TextPrimary N.Font=Enum.Font.GothamBold N.
TextSize=(7+5) N.TextXAlignment=Enum.TextXAlignment.Right N.TextTruncate=Enum.
TextTruncate.AtEnd N.Parent=M local O=Instance.new('Text'..'Label')O.Size=UDim2.new(
1,0,0.5,0)O.Position=UDim2.new(0,0,0.5,0)O.BackgroundTransparency=1 O.Text='@'..
n.Name O.TextColor3=f.TextSecondary O.Font=Enum.Font.Gotham O.TextSize=(3+7) O.
TextXAlignment=Enum.TextXAlignment.Right O.TextTruncate=Enum.TextTruncate.AtEnd
O.Parent=M task.spawn(function()local P,Q=pcall(function()return g:
GetUserThumbnailAsync(n.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size48x48)end)if P and Q then L.Image=Q end end)local P=Instance.new(
'TextB'..'utton')P.Size=UDim2.new(0,(5+21),0,(17+9))P.Position=UDim2.new(1,-(20+40),0,5)P.
BackgroundColor3=f.ButtonBg P.Text='\u{(1653+361)}'P.TextColor3=f.ButtonText P.Font=
Enum.Font.GothamBold P.TextSize=(3+11) P.Parent=G Instance.new('UICorner',P).
CornerRadius=UDim.new(0,5)local Q=Instance.new('TextB'..'utton')Q.Size=UDim2.new(0,
(7+19),0,(7+19))Q.Position=UDim2.new(1,-(23+7),0,5)Q.BackgroundColor3=f.ButtonBg Q.Text=
'\u{d7}'Q.TextColor3=f.ButtonText Q.Font=Enum.Font.GothamBold Q.TextSize=(2+14) Q.
Parent=G Instance.new('UICorner',Q).CornerRadius=UDim.new(0,5)local R=Instance.
new('Frame')R.Size=UDim2.new(1,-(27+5),1,-(90+100))R.Position=UDim2.new(0,(10+6),0,(7+37))R.
BackgroundTransparency=1 R.Parent=af local function makeRow(S,T,U)local V=(S-1)*
(14+14) local W=Instance.new('Text'..'Label')W.Size=UDim2.new(0,(76+64),0,(19+7))W.Position=UDim2
.new(0,0,0,V)W.BackgroundTransparency=1 W.Text=T W.TextColor3=f.TextPrimary W.
Font=Enum.Font.GothamBold W.TextSize=(1+14) W.TextXAlignment=Enum.TextXAlignment.
Left W.Parent=R local X=Instance.new('Text'..'Label')X.Size=UDim2.new(0,(7+3),0,(6+20))X.
Position=UDim2.new(0,(32+108),0,V)X.BackgroundTransparency=1 X.Text=':'X.TextColor3=f
.TextPrimary X.Font=Enum.Font.GothamBold X.TextSize=(5+10) X.TextXAlignment=Enum.
TextXAlignment.Left X.Parent=R local Y=Instance.new('Text'..'Label')Y.Size=UDim2.
new(1,-(54+116),0,(16+10))Y.Position=UDim2.new(0,(54+108),0,V)Y.BackgroundTransparency=1 Y.Text
=U Y.TextColor3=f.TextValue Y.Font=Enum.Font.Gotham Y.TextSize=(2+13) Y.
TextXAlignment=Enum.TextXAlignment.Left Y.TextTruncate=Enum.TextTruncate.AtEnd Y
.Parent=R return Y end local S=makeRow(1,'Status','Idle')local T=makeRow(2,
'Bounty','0')local U=makeRow(3,'Players','0')local V=makeRow(4,'JobId','-')local
W=makeRow(5,'Target','nil')local X=makeRow(6,'Bounty'..' Earned','0')local Y=
makeRow(7,'Time','0M 0S')local Z=Instance.new('Text'..'Label')Z.Size=UDim2.new(0,(2+18),
0,(7+19))Z.Position=UDim2.new(1,-(98+2),0,0)Z.BackgroundTransparency=1 Z.Text=
'\u{25cf}'Z.Font=Enum.Font.GothamBold Z.TextSize=(15+3) Z.TextColor3=Color3.fromRGB(
0,(67+188),(9+91))Z.TextXAlignment=Enum.TextXAlignment.Left Z.Parent=R local _=Instance.
new('Text'..'Label')_.Size=UDim2.new(0,(34+46),0,(14+12))_.Position=UDim2.new(1,-(69+11),0,0)_.
BackgroundTransparency=1 _.Text='FPS:00'_.Font=Enum.Font.GothamBold _.TextSize=
(2+11) _.TextColor3=f.TextValue _.TextXAlignment=Enum.TextXAlignment.Left _.Parent=R
local ah=Instance.new('Text'..'Label')ah.Size=UDim2.new(0,(5+15),0,(9+17))ah.Position=UDim2.
new(1,-(2+98),0,(6+22))ah.BackgroundTransparency=1 ah.Text='\u{25cf}'ah.Font=Enum.Font.
GothamBold ah.TextSize=(8+10) ah.TextColor3=Color3.fromRGB(0,(200+55),(37+63))ah.
TextXAlignment=Enum.TextXAlignment.Left ah.Parent=R local ai=Instance.new(
'Text'..'Label')ai.Size=UDim2.new(0,(75+5),0,(18+8))ai.Position=UDim2.new(1,-(41+39),0,(7+21))ai.
BackgroundTransparency=1 ai.Text='Ping:00'ai.Font=Enum.Font.GothamBold ai.
TextSize=(3+10) ai.TextColor3=f.TextValue ai.TextXAlignment=Enum.TextXAlignment.Left
ai.Parent=R local aj=Instance.new('Frame')aj.Size=UDim2.new(1,0,0,1)aj.Position=
UDim2.new(0,0,0,(184+16))aj.BackgroundColor3=f.Divider aj.BorderSizePixel=0 aj.Parent
=R local ak=Instance.new('Frame')ak.Size=UDim2.new(1,-(8+24),0,(36+98))ak.Position=UDim2
.new(0,(3+13),1,-(65+85))ak.BackgroundTransparency=1 ak.Parent=af local al local am=
Instance.new('TextB'..'utton')am.Size=UDim2.new(1,0,0,(20+18))am.Position=UDim2.new(0,0,0
,0)am.BackgroundColor3=f.SkipBg am.Text='Skip '..'Player'am.TextColor3=f.SkipText am
.Font=Enum.Font.GothamBold am.TextSize=(4+11) am.Parent=ak Instance.new('UICorner',
am).CornerRadius=UDim.new(0,6)am.MouseButton1Click:Connect(function()local an=p.
Target if an then p.TimeoutBlacklist[an.UserId]=true p.Target=nil p.TargetIndex=
1 p.TrackedTarget=nil am.Text='Skipped!'task.wait(0.5)am.Text='Skip '..'Player'end
end)local an=Instance.new('TextB'..'utton')an.Size=UDim2.new(1,0,0,(17+21))an.Position=
UDim2.new(0,0,0,(5+41))an.BackgroundColor3=f.ButtonBg an.Text='Exit'an.TextColor3=f.
ButtonText an.Font=Enum.Font.GothamBold an.TextSize=(11+4) an.Parent=ak Instance.
new('UICorner',an).CornerRadius=UDim.new(0,6)an.MouseButton1Click:Connect(
function()if al then al()end end)local ao=Instance.new('TextB'..'utton')ao.Size=
UDim2.new(1,0,0,(6+32))ao.Position=UDim2.new(0,0,0,(10+82))ao.BackgroundColor3=f.ButtonBg
ao.Text='Serve'..'r Hop'ao.TextColor3=f.ButtonText ao.Font=Enum.Font.GothamBold ao.
TextSize=(1+14) ao.Parent=ak Instance.new('UICorner',ao).CornerRadius=UDim.new(0,6)
ao.MouseButton1Click:Connect(function()if isBountyLossCombat()then ao.Text=
'Bounty'..' Risk!'task.wait(1)ao.Text='Serve'..'r Hop'return end if p.HopState==
'hopping'then return end p.HopState='hopping'startHopLoop()end)local ap=Instance
.new('Text'..'Label')ap.Size=UDim2.new(0,(103+117),0,(8+8))ap.Position=UDim2.new(1,-(39+189),1,-(12+6)
)ap.BackgroundTransparency=1 ap.Text=a..' \u{(248+1766)} made by 5hu_ta'ap.TextColor3=
f.TextValue ap.Font=Enum.Font.GothamBold ap.TextSize=(3+8) ap.TextXAlignment=Enum.
TextXAlignment.Right ap.Parent=af local aq=Instance.new('TextB'..'utton')aq.Size=
UDim2.new(0,(30+14),0,(22+22))aq.Position=UDim2.new(0,(19+1),0,(4+16))aq.BackgroundColor3=f.
ToggleBtnBg aq.Text='\u{1f4cb}'aq.TextSize=(16+6) aq.TextColor3=f.ToggleBtnText aq.
Font=Enum.Font.GothamBold aq.Active=true aq.Draggable=true aq.Parent=ae Instance
.new('UICorner',aq).CornerRadius=UDim.new(1,0)local ar=Instance.new('UIStroke',
aq)ar.Color=f.ToggleBtnStroke ar.Thickness=1 aq.MouseButton1Click:Connect(
function()af.Visible=not af.Visible end)local function getStatusText()if p.
HopState=='waiting'then return'Waiting (InCombat)'end if p.HopState=='hopping'
then return'Hopping'end if p.Target then if p.TPChase then return'Chasing'end
return'Targe'..'t set'end return'Idle'end al=function()p.TPChase=false p.AutoM1=
false p.AutoCombo=false p.CameraLock=false p.AutoHop=false p.FruitM1=false p.
Unbreakable=false p.AimPos=nil p.DeathDodge=false p.GunAimbot=false p.HopState=
'off'if p.NoClip then applyNoClip(false)end if p.WalkWater then applyWalkWater(
false)end for as,at in ipairs(t)do at:Disconnect()end t={}for as,at in ipairs(u)
do pcall(function()at:Disconnect()end)end u={}for as,at in ipairs(g:GetPlayers()
)do removeNameESP(at)end p.Loaded=false local as=getHRP()if as then as.Anchored=
false end if ad then ad:Disconnect()end pcall(function()j:UnbindFromRenderStep(
'ABAi'..'mLock')end)ae:Destroy()getgenv().AB_Lock=false end local as=false P.
MouseButton1Click:Connect(function()as=not as R.Visible=not as ak.Visible=not as
ap.Visible=not as af.Size=as and UDim2.new(0,(8+492),0,(1+35))or UDim2.new(0,(65+435),0,(410+20))
af.Position=as and UDim2.new(0.5,0,0.5,-(86+86))or UDim2.new(0.5,0,0.5,0)end)Q.
MouseButton1Click:Connect(function()if al then al()end end)task.spawn(function()
while p.Loaded do task.wait(0.2)if not af.Parent then break end local at=
getBounty(n)or 0 S.Text=getStatusText()T.Text=shortNumber(at)U.Text=tostring(#g:
GetPlayers())V.Text=game.JobId~=''and game.JobId or'-'W.Text=p.Target and p.
Target.Name or'nil'if q.BountyEarned<0 then q.BountyEarned=0 end X.Text=
commaFormat(q.BountyEarned)Y.Text=formatTime(os.time()-q.StartTime)local au=math
.floor((n:GetNetworkPing()or 0)*(36+964)+0.5)_.Text='FPS:'..tostring(D)ai.Text=
'Ping:'..tostring(au)if D<=(4+21) then Z.TextColor3=Color3.fromRGB((196+59),(4+46),(32+18))elseif
D<=(11+39) then Z.TextColor3=Color3.fromRGB((58+197),(142+113),(27+23))else Z.TextColor3=Color3.
fromRGB((18+32),(55+200),(48+2))end if au<=(23+2) then ah.TextColor3=Color3.fromRGB((23+27),(220+35),(10+40))
elseif au<=(43+32) then ah.TextColor3=Color3.fromRGB((140+115),(200+55),(43+7))else ah.TextColor3=
Color3.fromRGB((199+56),(23+27),(4+46))end end end)print('[AB '..a..'] Loaded.')