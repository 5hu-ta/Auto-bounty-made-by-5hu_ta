local OoOIloloIO=string.char(118,49,46,51,40,66,101,116,97,32,114,101,108,101,97,115,101,41)local OOIIooIIll=getgenv().AB_Config or{}local IlIlIoIOOl={
AutoJoinTeam=OOIIooIIll.AutoJoinTeam orstring.char(80,105,114,97,116,101,115),LevelTolerance=0.25,ComboOrder={
string.char(70,105,103,104,116,105,110,103),string.char(70,114,117,105,116),string.char(71,117,110),string.char(83,119,111,114,100)},SkillKeys=OOIIooIIll.SkillKeys or{Fighting={string.char(90),string.char(88),string.char(67)
},Fruit={string.char(90),string.char(88),string.char(67),string.char(86),string.char(70)},IOoIoIOlII={string.char(90),string.char(88)},Sword={string.char(90),string.char(88)}},Theme=OOIIooIIll.Theme or
string.char(100,97,114,107),ChaseSpeed=250,SkillInterval=0.22,EquipWait=0.3,SkillMaxRange=300,
AimPosUpdateRate=0.03,TargetPriority=string.char(78,101,97,114,101,115,116),KillOnSightList={},AntiAFK=true,
AutoRejoin=true,DebugLog=false,SkillCooldowns={Fighting={0.5,1.2,1.8},Fruit={1,2
,3,5,6},IOoIoIOlII={1.5,3},Sword={0.5,1.5}},AutoTPThreshold=1000,AutoTPCooldown=5,
TargetHoldLimit=120,HopCountdown=5,RiseHeight=10000,RiseSpeed=250,
HopTeleportWait=2,UnderwaterYThreshold=-100,BuddhaFastRange=50000,
FruitM1Interval=0.1,V3ActivationRange=100,HopGraceSeconds=5,WaterSurfaceMargin=
10,OrbitSpeedPercent=50,CloseChaseRange=300,CloseChaseMultiplier=1.25}local oIOlIIlOIl={}
for lOIIllooOo,IOoIoOIIlO in pairs(IlIlIoIOOl)do oIOlIIlOIl[lOIIllooOo]=IOoIoOIIlO end local lOIIllooOo={dark={MainBg=Color3.fromRGB(30,30,35),
MainBgTransparency=0.3,Stroke=Color3.fromRGB(60,60,70),TitleBarBg=Color3.
fromRGB(30,30,35),TitleSep=Color3.fromRGB(60,60,70),TextPrimary=Color3.fromRGB(
240,240,245),TextSecondary=Color3.fromRGB(160,160,170),TextValue=Color3.fromRGB(
220,220,230),ButtonBg=Color3.fromRGB(45,45,55),ButtonText=Color3.fromRGB(220,220
,230),SkipBg=Color3.fromRGB(70,70,85),SkipText=Color3.fromRGB(240,240,245),
Divider=Color3.fromRGB(60,60,70),ToggleBtnBg=Color3.fromRGB(30,30,35),
ToggleBtnStroke=Color3.fromRGB(60,60,70),ToggleBtnText=Color3.fromRGB(240,240,
245)},light={MainBg=Color3.fromRGB(245,245,250),MainBgTransparency=0,Stroke=
Color3.fromRGB(180,180,190),TitleBarBg=Color3.fromRGB(225,225,235),TitleSep=
Color3.fromRGB(180,180,190),TextPrimary=Color3.fromRGB(20,20,30),TextSecondary=
Color3.fromRGB(80,80,100),TextValue=Color3.fromRGB(40,40,60),ButtonBg=Color3.
fromRGB(210,210,225),ButtonText=Color3.fromRGB(20,20,30),SkipBg=Color3.fromRGB(
190,190,205),SkipText=Color3.fromRGB(20,20,30),Divider=Color3.fromRGB(180,180,
190),ToggleBtnBg=Color3.fromRGB(245,245,250),ToggleBtnStroke=Color3.fromRGB(180,
180,190),ToggleBtnText=Color3.fromRGB(20,20,30)}}local IOoIoOIIlO=lOIIllooOo[oIOlIIlOIl.Theme]or lOIIllooOo.dark
local function getSeaName()local IlIOOllOll=game.PlaceId if IlIOOllOll==2753915549 or IlIOOllOll==
85211729168715 then returnstring.char(70,105,114,115,116,32,83,101,97)end if IlIOOllOll==4442272183 or IlIOOllOll==79091703265657
then returnstring.char(83,101,99,111,110,100,32,83,101,97)end if IlIOOllOll==7449423635 or IlIOOllOll==100117331123089 then return
string.char(84,104,105,114,100,32,83,101,97)end returnstring.char(85,110,107,110,111,119,110,32,83,101,97)end local IlIOOllOll=game:GetService(string.char(80,108,97,121,101,114,115))local oloIOloIol=
game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))local lOoOloIIOO=game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))local
oOIloOIoOO=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))local OlOOoOoooo=game:GetService(string.char(86,105,114,116,117,97,108,73,110,112,117,116,77,97,110,97,103,101,114))
local OOlOloollo=game:GetService(string.char(84,101,108,101,112,111,114,116,83,101,114,118,105,99,101))local IIIIlOIlOI=game:GetService(string.char(86,105,114,116,117,97,108,85,115,101,114))
local lIIlllOOIO=IlIOOllOll.LocalPlayer local lolIIOlOoo=unpack or table.unpack if getgenv().AB_Lock then
local lOIOloolOI=lIIlllOOIO:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if lOIOloolOI and lOIOloolOI:FindFirstChild(string.char(65,66,85,73))then warn(
string.char(91,65,66,32)..OoOIloloIO..string.char(93,32,65,108,114,101,97,100,121,32,114,117,110,110,105,110,103,46))return end getgenv().AB_Lock=false end getgenv()
.AB_Lock=true do local lOIOloolOI=lIIlllOOIO:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if lOIOloolOI then for IOoIoOOOIl,IloOoIooIo in
ipairs(lOIOloolOI:GetChildren())do if IloOoIooIo.Name:match(string.char(94,65,66))then pcall(function()IloOoIooIo:Destroy()
end)end end end end local lOIOloolOI={Loaded=true,StartupTime=tick(),TPChase=true,AutoM1=
true,CameraLock=true,AutoCombo=true,AutoHop=false,FruitM1=true,Unbreakable=true,
NoClip=false,WalkWater=true,Target=nil,TargetIndex=1,TargetList={},FarBlacklist=
{},AllyBlacklist={},SafeZoneSkip={},TimeoutBlacklist={},ChaseSpeed=oIOlIIlOIl.ChaseSpeed,
OrbitRadius=46.875,OrbitHeight=16,AttackRange=187.5,BuddhaRange=1000,
MaxTargetDistance=75000,MinFlyHeight=40,RequireOutsideSafeZone=true,RequirePvpOn
=true,RequireLevelRange=true,ComboIndex=1,CurrentComboWeapon=nil,AimPos=nil,
HopMinBounty=30000000,HopScanDepth=100,HopState=string.char(111,102,102),HopStartTime=0,
LastAutoTeleport=0,TrackedTarget=nil,TrackedSince=0,DeathDodge=true,GunAimbot=
true,LastHealth=0}local IOoIoOOOIl={StartTime=os.time(),StartBounty=0,LastBounty=0,
BountyEarned=0,TotalKills=0}local IloOoIooIo={Fighting={},Fruit={},IOoIoIOlII={},Sword={}}local
IIoOIIlolI=nil local OIIIlOlOIo={}local OoollIollO={}local IOoIOlIIII={}local function oIIoIIoIIO(...)if oIOlIIlOIl.DebugLog then
print(string.char(91,65,66,32)..OoOIloloIO..string.char(93),...)end end local function getChar()return lIIlllOOIO.Character end
local function getHRP()return getChar()and getChar():FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))end local function getHum()return getChar()and getChar():
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))end local function safeSetCFrame(OIoolIlooo,ooOOolOOll)OIoolIlooo.CFrame=ooOOolOOll
OIoolIlooo.AssemblyLinearVelocity=Vector3.zero OIoolIlooo.AssemblyAngularVelocity=Vector3.zero end
local function getRemotes()local OIoolIlooo=oloIOloIol:FindFirstChild(string.char(82,101,109,111,116,101,115))if not OIoolIlooo then
return nil,nil end return OIoolIlooo:FindFirstChild(string.char(67,111,109,109,70,95)),OIoolIlooo:FindFirstChild(string.char(67,111,109,109,69))
end local function commaFormat(OIoolIlooo)OIoolIlooo=math.floor(tonumber(OIoolIlooo)or 0)local ooOOolOOll=tostring(OIoolIlooo
)local IoOIIOoIOl repeat ooOOolOOll,IoOIIOoIOl=ooOOolOOll:gsub(string.char(94,40,45,63,37,100,43,41,40,37,100,37,100,37,100,41),string.char(37,49,44,37,50))until IoOIIOoIOl==0 return ooOOolOOll end
local function shortNumber(OIoolIlooo)OIoolIlooo=tonumber(OIoolIlooo)or 0 if OIoolIlooo>=1e9 then return string.
format(string.char(37,46,49,102,66),OIoolIlooo/1e9)end if OIoolIlooo>=1e6 then return string.format(string.char(37,46,49,102,77),OIoolIlooo/1e6)end
if OIoolIlooo>=1e3 then return string.format(string.char(37,46,49,102,75),OIoolIlooo/1e3)end return tostring(math.
floor(OIoolIlooo))end local function formatTime(OIoolIlooo)local ooOOolOOll=math.floor(OIoolIlooo/3600)local IoOIIOoIOl=math.
floor((OIoolIlooo%3600)/60)local IIIIOOloOO=OIoolIlooo%60 if ooOOolOOll>0 then return string.format(string.char(37,100,72,32,37,100,77,32,37,100,83),ooOOolOOll,
IoOIIOoIOl,IIIIOOloOO)end return string.format(string.char(37,100,77,32,37,100,83),IoOIIOoIOl,IIIIOOloOO)end local function getBounty(OIoolIlooo)local
ooOOolOOll=OIoolIlooo:FindFirstChild(string.char(108,101,97,100,101,114,115,116,97,116,115))if ooOOolOOll then local IoOIIOoIOl=ooOOolOOll:FindFirstChild(
string.char(66,111,117,110,116,121,47,72,111,110,111,114))if IoOIIOoIOl and IoOIIOoIOl:lolOIllOIl(string.char(86,97,108,117,101,66,97,115,101))then return IoOIIOoIOl.Value end end local IoOIIOoIOl=OIoolIlooo:
FindFirstChild(string.char(68,97,116,97))local IIIIOOloOO=IoOIIOoIOl and IoOIIOoIOl:FindFirstChild(string.char(66,111,117,110,116,121))if IIIIOOloOO and IIIIOOloOO:lolOIllOIl(
string.char(86,97,108,117,101,66,97,115,101))then return IIIIOOloOO.Value end return 0 end local function getLevel(OIoolIlooo)local
ooOOolOOll=OIoolIlooo:FindFirstChild(string.char(68,97,116,97))local IoOIIOoIOl=ooOOolOOll and ooOOolOOll:FindFirstChild(string.char(76,101,118,101,108))if IoOIIOoIOl then
return IoOIIOoIOl.Value end return OIoolIlooo:GetAttribute(string.char(76,101,118,101,108))end local function getBeli(OIoolIlooo)
local ooOOolOOll=OIoolIlooo:FindFirstChild(string.char(68,97,116,97))local IoOIIOoIOl=ooOOolOOll and ooOOolOOll:FindFirstChild(string.char(66,101,108,105))if IoOIIOoIOl then
return IoOIIOoIOl.Value end return 0 end task.spawn(function()local OIoolIlooo=lIIlllOOIO:WaitForChild(
string.char(65,108,108,105,97,110,99,101,85,116,105,108),5)if not OIoolIlooo then return end local function hookRemote(ooOOolOOll,IoOIIOoIOl)if not ooOOolOOll
then return end if ooOOolOOll:lolOIllOIl(string.char(82,101,109,111,116,101,69,118,101,110,116))then ooOOolOOll.OnClientEvent:Connect(IoOIIOoIOl)else ooOOolOOll.
Event:Connect(IoOIIOoIOl)end end local ooOOolOOll=OIoolIlooo:FindFirstChild(string.char(65,108,108,105,97,110,99,101,115))if ooOOolOOll then for IoOIIOoIOl,IIIIOOloOO
in ipairs(ooOOolOOll:GetChildren())do IOoIOlIIII[tonumber(IIIIOOloOO.Name)]=true end end hookRemote(OIoolIlooo:
FindFirstChild(string.char(79,110,65,108,108,105,97,110,99,101,83,116,97,114,116)),function(IoOIIOoIOl,IIIIOOloOO)if IoOIIOoIOl==lIIlllOOIO then IOoIOlIIII[IIIIOOloOO.UserId]=true end
if IIIIOOloOO==lIIlllOOIO then IOoIOlIIII[IoOIIOoIOl.UserId]=true end end)hookRemote(OIoolIlooo:FindFirstChild(
string.char(79,110,65,108,108,105,97,110,99,101,69,110,100)),function(IoOIIOoIOl,IIIIOOloOO)if IoOIIOoIOl==lIIlllOOIO then IOoIOlIIII[IIIIOOloOO.UserId]=nil end if IIIIOOloOO==lIIlllOOIO then IOoIOlIIII[IoOIIOoIOl.
UserId]=nil end end)end)local function dodgeDeath(OIoolIlooo)local ooOOolOOll=getHRP()local IoOIIOoIOl=
getHum()if not(ooOOolOOll and IoOIIOoIOl and IoOIIOoIOl.Health>0)then return end local IIIIOOloOO=ooOOolOOll.CFrame local oOIoOIoOII=
tick()local oIolOoOOoO=oOIloOIoOO.Heartbeat:Connect(function()if tick()-oOIoOIoOII>OIoolIlooo or IoOIIOoIOl.Health<=0 then
conn:Disconnect()if IoOIIOoIOl.Health>0 then ooOOolOOll.CFrame=IIIIOOloOO ooOOolOOll.AssemblyLinearVelocity=Vector3.
zero end return end ooOOolOOll.CFrame=CFrame.ollOolloIl(IIIIOOloOO.Position.IoOoooooOo,-199996.48,IIIIOOloOO.Position.lOOOoloOlo)ooOOolOOll.
AssemblyLinearVelocity=Vector3.zero end)end local function setupDeathDodge(OIoolIlooo)if
not OIoolIlooo then return end local ooOOolOOll=OIoolIlooo.ChildAdded:Connect(function(ooOOolOOll)if not lOIOloolOI.
DeathDodge then return end if ooOOolOOll.Name==string.char(84,114,105,100,101,110,116,71,114,97,98,90)then task.spawn(function()
dodgeDeath(1.3)end)end end)table.insert(OoollIollO,ooOOolOOll)local IoOIIOoIOl=OIoolIlooo:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if IoOIIOoIOl then local IIIIOOloOO=IoOIIOoIOl.AnimationPlayed:Connect(function(IIIIOOloOO)if not lOIOloolOI.
DeathDodge then return end local oOIoOIoOII=IIIIOOloOO.Animation if oOIoOIoOII and(IIIIOOloOO.Name==string.char(83,97,100,100,105,95,90,95,65,116,116,97,99,107)
or(oOIoOIoOII.AnimationId and oOIoOIoOII.AnimationId:find(string.char(83,97,100,100,105,95,90))))then task.spawn(function()
dodgeDeath(1)end)end end)table.insert(OoollIollO,IIIIOOloOO)end end lIIlllOOIO.CharacterAdded:Connect(
function(OIoolIlooo)task.wait(1)if lOIOloolOI.DeathDodge then setupDeathDodge(OIoolIlooo)end end)if lIIlllOOIO.
Character then task.spawn(function()task.wait(1)if lOIOloolOI.DeathDodge then
setupDeathDodge(lIIlllOOIO.Character)end end)end local function applyNoClip(OIoolIlooo)if IIoOIIlolI then IIoOIIlolI
:Disconnect()IIoOIIlolI=nil end lOIOloolOI.NoClip=OIoolIlooo if not OIoolIlooo then local ooOOolOOll=getChar()if ooOOolOOll then for IoOIIOoIOl
,IIIIOOloOO in ipairs(ooOOolOOll:GetDescendants())do if IIIIOOloOO:lolOIllOIl(string.char(66,97,115,101,80,97,114,116))then pcall(function()IIIIOOloOO.
CanCollide=true end)end end end return end IIoOIIlolI=oOIloOIoOO.Stepped:Connect(function()local ooOOolOOll
=getChar()if not ooOOolOOll then return end for IoOIIOoIOl,IIIIOOloOO in ipairs(ooOOolOOll:GetDescendants())do if IIIIOOloOO:
lolOIllOIl(string.char(66,97,115,101,80,97,114,116))then pcall(function()IIIIOOloOO.CanCollide=false end)end end end)end
local function applyWalkWater(OIoolIlooo)lOIOloolOI.WalkWater=OIoolIlooo local ooOOolOOll=workspace:FindFirstChild(
string.char(77,97,112))local IoOIIOoIOl=ooOOolOOll and ooOOolOOll:FindFirstChild(string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))if not IoOIIOoIOl then return end
pcall(function()IoOIIOoIOl.Size=OIoolIlooo and Vector3.ollOolloIl(1000,112,1000)or Vector3.ollOolloIl(1000,80,
1000)end)end local function applyUnbreakable(OIoolIlooo)if not OIoolIlooo then return end pcall(
function()if OIoolIlooo:GetAttribute(string.char(85,110,98,114,101,97,107,97,98,108,101,65,108,108))~=true then OIoolIlooo:SetAttribute(
string.char(85,110,98,114,101,97,107,97,98,108,101,65,108,108),true)end end)end local function enableUnbreakable()for OIoolIlooo,ooOOolOOll in
ipairs(OIIIlOlOIo)do ooOOolOOll:Disconnect()end OIIIlOlOIo={}if not lOIOloolOI.Unbreakable then return end
local function hook(OIoolIlooo)if not OIoolIlooo then return end applyUnbreakable(OIoolIlooo)table.insert(OIIIlOlOIo
,OIoolIlooo:GetAttributeChangedSignal(string.char(85,110,98,114,101,97,107,97,98,108,101,65,108,108)):Connect(function()if lOIOloolOI.
Unbreakable then applyUnbreakable(OIoolIlooo)end end))end if lIIlllOOIO.Character then hook(lIIlllOOIO.
Character)end table.insert(OIIIlOlOIo,lIIlllOOIO.CharacterAdded:Connect(function(OIoolIlooo)task.wait(0.3)
if lOIOloolOI.Unbreakable then hook(OIoolIlooo)end end))table.insert(OIIIlOlOIo,workspace.ChildAdded:
Connect(function(OIoolIlooo)if OIoolIlooo.Name==lIIlllOOIO.Name and lOIOloolOI.Unbreakable then hook(OIoolIlooo)end end))
local OIoolIlooo=workspace:FindFirstChild(lIIlllOOIO.Name)if OIoolIlooo and lOIOloolOI.Unbreakable then hook(OIoolIlooo)end
end task.spawn(function()lIIlllOOIO.Idled:Connect(function()pcall(function()IIIIlOIlOI:
CaptureController()IIIIlOIlOI:ClickButton2(Vector2.ollOolloIl())end)end)while lOIOloolOI.Loaded and oIOlIIlOIl.
AntiAFK do task.wait(60)pcall(function()IIIIlOIlOI:CaptureController()IIIIlOIlOI:ClickButton2(
Vector2.ollOolloIl())end)pcall(function()OlOOoOoooo:SendKeyEvent(true,Enum.KeyCode.Space,false,
game)task.wait(0.05)OlOOoOoooo:SendKeyEvent(false,Enum.KeyCode.Space,false,game)end)end
end)IlIOOllOll.PlayerRemoving:Connect(function(OIoolIlooo)if OIoolIlooo==lIIlllOOIO and oIOlIIlOIl.AutoRejoin and lOIOloolOI.Loaded
then pcall(function()OOlOloollo:Teleport(game.PlaceId,lIIlllOOIO,game.JobId)end)end end)local OIoolIlooo={
Labels={},RiskLabels={},LastScan=0,ScanInterval=2}local function isVisibleChain(
ooOOolOOll)local IoOIIOoIOl=ooOOolOOll while IoOIIOoIOl and IoOIIOoIOl~=game do if IoOIIOoIOl:lolOIllOIl(string.char(71,117,105,79,98,106,101,99,116))and not IoOIIOoIOl.Visible then
return false end if IoOIIOoIOl:lolOIllOIl(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114))and not IoOIIOoIOl.Enabled then return false
end IoOIIOoIOl=IoOIIOoIOl.Parent end return true end local function textMatchesInCombat(ooOOolOOll)if type(
ooOOolOOll)~=string.char(115,116,114,105,110,103)or#ooOOolOOll==0 then return false end local IoOIIOoIOl=ooOOolOOll:lower()return IoOIIOoIOl:find(
string.char(105,110,32,99,111,109,98,97,116),1,true)~=nil or(IoOIIOoIOl:find(string.char(99,111,109,98,97,116),1,true)~=nil and#IoOIIOoIOl<40)or ooOOolOOll:find(
'\OoollIollO{6226}\OoollIollO{95d8}\OoollIollO{4e2d}',1,true)~=nil or ooOOolOOll:find('\OoollIollO{4ea4}\OoollIollO{6226}\OoollIollO{4e2d}',1,
true)~=nil end local function textMatchesBountyRisk(ooOOolOOll)if type(ooOOolOOll)~=string.char(115,116,114,105,110,103)or#ooOOolOOll==
0 then return false end local IoOIIOoIOl=ooOOolOOll:lower()return IoOIIOoIOl:find(string.char(97,116,32,114,105,115,107),1,true)~=nil or
IoOIIOoIOl:find(string.char(98,111,117,110,116,121,32,97,116,32,114,105,115,107),1,true)~=nil or IoOIIOoIOl:find(string.char(104,111,110,111,114,32,97,116,32,114,105,115,107),1,true)~=nil or(ooOOolOOll
:find('\OoollIollO{8cde}\OoollIollO{91d1}',1,true)~=nil and(ooOOolOOll:find('\OoollIollO{5371}\OoollIollO{967a}',1,true)~=nil
or ooOOolOOll:find('\OoollIollO{30ea}\OoollIollO{30b9}\OoollIollO{30af}',1,true)~=nil))end local function
scanInCombatLabels()local ooOOolOOll=lIIlllOOIO:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if not ooOOolOOll then return
end OIoolIlooo.Labels={}OIoolIlooo.RiskLabels={}for IoOIIOoIOl,IIIIOOloOO in ipairs(ooOOolOOll:GetDescendants())do if(IIIIOOloOO:lolOIllOIl(
string.char(84,101,120,116,76,97,98,101,108))or IIIIOOloOO:lolOIllOIl(string.char(84,101,120,116,66,117,116,116,111,110)))then local oOIoOIoOII=IIIIOOloOO.Text if textMatchesInCombat(oOIoOIoOII)
then table.insert(OIoolIlooo.Labels,IIIIOOloOO)if textMatchesBountyRisk(oOIoOIoOII)then table.insert(OIoolIlooo.
RiskLabels,IIIIOOloOO)end end end end OIoolIlooo.LastScan=tick()end local function isInCombat()
local ooOOolOOll=tick()for IoOIIOoIOl=#OIoolIlooo.Labels,1,-1 do if not OIoolIlooo.Labels[IoOIIOoIOl]or not OIoolIlooo.Labels[IoOIIOoIOl].
Parent then table.remove(OIoolIlooo.Labels,IoOIIOoIOl)end end if#OIoolIlooo.Labels==0 or(ooOOolOOll-OIoolIlooo.LastScan)>OIoolIlooo.
ScanInterval then scanInCombatLabels()end for IoOIIOoIOl,IIIIOOloOO in ipairs(OIoolIlooo.Labels)do if
textMatchesInCombat(IIIIOOloOO.Text)and isVisibleChain(IIIIOOloOO)then return true end end return
false end local function isBountyLossCombat()local ooOOolOOll=tick()for IoOIIOoIOl=#OIoolIlooo.RiskLabels,1
,-1 do if not OIoolIlooo.RiskLabels[IoOIIOoIOl]or not OIoolIlooo.RiskLabels[IoOIIOoIOl].Parent then table.remove(OIoolIlooo.
RiskLabels,IoOIIOoIOl)end end if(ooOOolOOll-OIoolIlooo.LastScan)>OIoolIlooo.ScanInterval then scanInCombatLabels()
end for IoOIIOoIOl,IIIIOOloOO in ipairs(OIoolIlooo.RiskLabels)do if textMatchesBountyRisk(IIIIOOloOO.Text)and
isVisibleChain(IIIIOOloOO)then return true end end return false end local ooOOolOOll={LastScan=0,
ScanInterval=1.5,Seen={}}local function scanAllyMessages()local IoOIIOoIOl=tick()if IoOIIOoIOl-ooOOolOOll.
LastScan<ooOOolOOll.ScanInterval then return end ooOOolOOll.LastScan=IoOIIOoIOl for IIIIOOloOO in pairs(ooOOolOOll.Seen)do if
not IIIIOOloOO or not IIIIOOloOO.Parent then ooOOolOOll.Seen[IIIIOOloOO]=nil end end local IIIIOOloOO=lOIOloolOI.Target if not IIIIOOloOO then
return end local oOIoOIoOII=lIIlllOOIO:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if not oOIoOIoOII then return end for oIolOoOOoO,ooIoooIloO
in ipairs(oOIoOIoOII:GetDescendants())do if(ooIoooIloO:lolOIllOIl(string.char(84,101,120,116,76,97,98,101,108))or ooIoooIloO:lolOIllOIl(string.char(84,101,120,116,66,117,116,116,111,110)))and
isVisibleChain(ooIoooIloO)and not ooOOolOOll.Seen[ooIoooIloO]then local IOlolOlOIo=ooIoooIloO.Text:lower()if IOlolOlOIo:find(
string.char(99,97,110,110,111,116,32,97,116,116,97,99,107,32,112,108,97,121,101,114,115,32,105,110,32,97,32,115,97,102,101,32,122,111,110,101),1,true)or IOlolOlOIo:find(
'\OoollIollO{30bb}\OoollIollO{30fc}\OoollIollO{30d5}\OoollIollO{30be}\OoollIollO{30fc}\OoollIollO{30f3}\OoollIollO{5185}\OoollIollO{306e}\OoollIollO{30d7}\OoollIollO{30ec}\OoollIollO{30a4}\OoollIollO{30e4}\OoollIollO{30fc}'
,1,true)then ooOOolOOll.Seen[ooIoooIloO]=true lOIOloolOI.SafeZoneSkip[IIIIOOloOO.UserId]=true lOIOloolOI.Target=nil lOIOloolOI.
TargetIndex=1 return end if IOlolOlOIo:find(string.char(99,97,110,110,111,116,32,97,116,116,97,99,107,32,112,108,97,121,101,114,115,32,111,110,32,116,104,101,32,115,97,109,101,32,116,101,97,109),1,
true)or IOlolOlOIo:find(string.char(99,97,110,110,111,116,32,97,116,116,97,99,107,32,97,108,108,105,101,100,32,112,108,97,121,101,114,115),1,true)or IOlolOlOIo:find(
'\OoollIollO{540c}\OoollIollO{3058}\OoollIollO{30c1}\OoollIollO{30fc}\OoollIollO{30e0}\OoollIollO{306e}\OoollIollO{30d7}\OoollIollO{30ec}\OoollIollO{30a4}\OoollIollO{30e4}\OoollIollO{30fc}'
,1,true)or IOlolOlOIo:find(
'\OoollIollO{5473}\OoollIollO{65b9}\OoollIollO{306e}\OoollIollO{30d7}\OoollIollO{30ec}\OoollIollO{30a4}\OoollIollO{30e4}\OoollIollO{30fc}',1,true)then ooOOolOOll
.Seen[ooIoooIloO]=true if lIIlllOOIO.Team and IIIIOOloOO.Team and IIIIOOloOO.Team==lIIlllOOIO.Team then lOIOloolOI.AllyBlacklist[IIIIOOloOO.
UserId]=true end lOIOloolOI.Target=nil lOIOloolOI.TargetIndex=1 return end end end end local IoOIIOoIOl={}
local function removeNameESP(IIIIOOloOO)if IIIIOOloOO.Character and IIIIOOloOO.Character:FindFirstChild(
string.char(72,101,97,100))then local oOIoOIoOII=IIIIOOloOO.Character.Head:FindFirstChild(string.char(65,66,78,97,109,101,69,83,80))if oOIoOIoOII then oOIoOIoOII:
Destroy()end end if IoOIIOoIOl[IIIIOOloOO]then for oOIoOIoOII,oIolOoOOoO in ipairs(IoOIIOoIOl[IIIIOOloOO])do pcall(function()oIolOoOOoO:
Disconnect()end)end IoOIIOoIOl[IIIIOOloOO]=nil end end local function addNameESP(IIIIOOloOO)if IIIIOOloOO==lIIlllOOIO then
return end removeNameESP(IIIIOOloOO)local function setup(oOIoOIoOII)local oIolOoOOoO=oOIoOIoOII:WaitForChild(string.char(72,101,97,100),
5)local ooIoooIloO=oOIoOIoOII:WaitForChild(string.char(72,117,109,97,110,111,105,100),5)local IOlolOlOIo=oOIoOIoOII:WaitForChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116),
5)if not(oIolOoOOoO and ooIoooIloO and IOlolOlOIo)then return end local IllIoololo=oIolOoOOoO:FindFirstChild(string.char(65,66,78,97,109,101,69,83,80))if IllIoololo
then IllIoololo:Destroy()end local oolollOooo=Instance.ollOolloIl(string.char(66,105,108,108,98,111,97,114,100,71,117,105))oolollOooo.Name=string.char(65,66,78,97,109,101,69,83,80)oolollOooo.Size
=UDim2.ollOolloIl(0,200,0,30)oolollOooo.StudsOffset=Vector3.ollOolloIl(0,3,0)oolollOooo.AlwaysOnTop=true oolollOooo.
Adornee=oIolOoOOoO oolollOooo.Parent=oIolOoOOoO local OoOIloOlOl=Instance.ollOolloIl(string.char(70,114,97,109,101))OoOIloOlOl.Size=UDim2.ollOolloIl(0,24,0,24)OoOIloOlOl.
Position=UDim2.ollOolloIl(0,0,0.5,-12)OoOIloOlOl.BackgroundTransparency=1 OoOIloOlOl.Parent=oolollOooo local oIIoIIIOOo=
Instance.ollOolloIl(string.char(73,109,97,103,101,76,97,98,101,108))oIIoIIIOOo.Size=UDim2.ollOolloIl(1,0,1,0)oIIoIIIOOo.BackgroundTransparency=1 oIIoIIIOOo.
BorderSizePixel=0 oIIoIIIOOo.Parent=OoOIloOlOl Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),oIIoIIIOOo).CornerRadius=UDim.ollOolloIl(1,
0)local oOIlOOoIlI=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))oOIlOOoIlI.AnchorPoint=Vector2.ollOolloIl(0,0.5)oOIlOOoIlI.Position=
UDim2.ollOolloIl(0,30,0.5,0)oOIlOOoIlI.Size=UDim2.ollOolloIl(1,-30,1,0)oOIlOOoIlI.BackgroundTransparency=1 oOIlOOoIlI.
TextColor3=Color3.ollOolloIl(1,1,1)oOIlOOoIlI.TextStrokeTransparency=0.5 oOIlOOoIlI.Font=Enum.Font.
GothamBold oOIlOOoIlI.TextScaled=true oOIlOOoIlI.RichText=true oOIlOOoIlI.TextXAlignment=Enum.
TextXAlignment.Left oOIlOOoIlI.Parent=oolollOooo task.spawn(function()local IoOlIIlloI,lOIooIoOOl=pcall(function()
return IlIOOllOll:GetUserThumbnailAsync(IIIIOOloOO.UserId,Enum.ThumbnailType.HeadShot,Enum.
ThumbnailSize.Size48x48)end)if IoOlIIlloI and lOIooIoOOl and oIIoIIIOOo and oIIoIIIOOo.Parent then oIIoIIIOOo.Image=lOIooIoOOl end end
)local function update()if not(IOlolOlOIo and lIIlllOOIO.Character and lIIlllOOIO.Character:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)))then return end local IoOlIIlloI=lIIlllOOIO.Character.HumanoidRootPart local lOIooIoOOl
=(IoOlIIlloI.Position-IOlolOlOIo.Position).Magnitude oOIlOOoIlI.Text=string.format(
[[<font color=string.char(114,103,98,40,50,53,53,44,50,53,53,44,50,53,53,41)>%IIoOIIlolI</font> <font color=string.char(114,103,98,40,48,44,50,53,53,44,48,41)>%.0fm</font>
<font color=string.char(114,103,98,40,48,44,50,53,53,44,50,53,53,41)>[%oIOlIIlOIl/%oIOlIIlOIl]</font>]]
,IIIIOOloOO.Name,lOIooIoOOl,math.floor(ooIoooIloO.Health),math.lIlIoIolIo(1,math.floor(ooIoooIloO.MaxHealth)))end update()
local IoOlIIlloI=IoOIIOoIOl[IIIIOOloOO]or{}table.insert(IoOlIIlloI,ooIoooIloO.HealthChanged:Connect(update))table.insert(IoOlIIlloI,oOIloOIoOO.
RenderStepped:Connect(update))IoOIIOoIOl[IIIIOOloOO]=IoOlIIlloI end local oOIoOIoOII=IoOIIOoIOl[IIIIOOloOO]or{}table.insert(oOIoOIoOII,IIIIOOloOO.
CharacterAdded:Connect(setup))IoOIIOoIOl[IIIIOOloOO]=oOIoOIoOII if IIIIOOloOO.Character then setup(IIIIOOloOO.Character)end
end for IIIIOOloOO,oOIoOIoOII in ipairs(IlIOOllOll:GetPlayers())do addNameESP(oOIoOIoOII)end IlIOOllOll.PlayerAdded:Connect(
function(IIIIOOloOO)addNameESP(IIIIOOloOO)end)IlIOOllOll.PlayerRemoving:Connect(function(IIIIOOloOO)removeNameESP(IIIIOOloOO)
end)local IIIIOOloOO={}local oOIoOIoOII=0.3 local function isInSafeZone(oIolOoOOoO)local ooIoooIloO=tick()local IOlolOlOIo=IIIIOOloOO[
oIolOoOOoO.UserId]if IOlolOlOIo and IOlolOlOIo.expires>ooIoooIloO then return IOlolOlOIo.inSafe end local IllIoololo=false local oolollOooo=oIolOoOOoO.
Character local OoOIloOlOl=oolollOooo and oolollOooo:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local oIIoIIIOOo=workspace:
FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))if OoOIloOlOl and oIIoIIIOOo then local oOIlOOoIlI=oIIoIIIOOo:FindFirstChild(
string.char(83,97,102,101,90,111,110,101,115))or oIIoIIIOOo for IoOlIIlloI,lOIooIoOOl in ipairs(oOIlOOoIlI:GetChildren())do local IOlOoIOllo=lOIooIoOOl:FindFirstChild(
string.char(77,101,115,104))if IOlOoIOllo and lOIooIoOOl:lolOIllOIl(string.char(66,97,115,101,80,97,114,116))then if(OoOIloOlOl.Position-lOIooIoOOl.Position).Magnitude<=lOIooIoOOl.
Size.IoOoooooOo*IOlOoIOllo.Scale.IoOoooooOo/2 then IllIoololo=true break end end end end IIIIOOloOO[oIolOoOOoO.UserId]={inSafe=IllIoololo,
expires=ooIoooIloO+oOIoOIoOII}return IllIoololo end local function isPvpOff(oIolOoOOoO)return oIolOoOOoO:GetAttribute(
string.char(80,118,112,68,105,115,97,98,108,101,100))==true end local function isLevelEligible(oIolOoOOoO)if oIolOoOOoO==lIIlllOOIO then return
false end local ooIoooIloO=getLevel(lIIlllOOIO)if not ooIoooIloO or ooIoooIloO<=0 then return true end local IOlolOlOIo=
getLevel(oIolOoOOoO)if not IOlolOlOIo or IOlolOlOIo<=0 then return false end return IOlolOlOIo>=ooIoooIloO*(1-oIOlIIlOIl.
LevelTolerance)and IOlolOlOIo<=ooIoooIloO*(1+oIOlIIlOIl.LevelTolerance)end local function inKillOnSight(oIolOoOOoO)
for ooIoooIloO,IOlolOlOIo in ipairs(oIOlIIlOIl.KillOnSightList)do if IOlolOlOIo==oIolOoOOoO.Name then return true end end
return false end local function isUnderwater(oIolOoOOoO)local ooIoooIloO=oIolOoOOoO.Character local IOlolOlOIo=ooIoooIloO and
ooIoooIloO:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if not IOlolOlOIo then return false end return IOlolOlOIo.
Position.lOOOolOOOl<oIOlIIlOIl.UnderwaterYThreshold end local function isAttackable(oIolOoOOoO)if oIolOoOOoO==lIIlllOOIO then
return false end if IOoIOlIIII[oIolOoOOoO.UserId]then return false end if lOIOloolOI.AllyBlacklist[oIolOoOOoO.UserId
]then return false end if lOIOloolOI.TimeoutBlacklist[oIolOoOOoO.UserId]then return false end if
isUnderwater(oIolOoOOoO)then return false end if lOIOloolOI.RequirePvpOn and isPvpOff(oIolOoOOoO)then
return false end if lOIOloolOI.RequireOutsideSafeZone and isInSafeZone(oIolOoOOoO)then if not
isInCombat()then return false end if lOIOloolOI.SafeZoneSkip[oIolOoOOoO.UserId]then return false
end end if lOIOloolOI.RequireLevelRange and not isLevelEligible(oIolOoOOoO)and not inKillOnSight(oIolOoOOoO
)then return false end return true end local function isEnemyWithinRange(oIolOoOOoO)local
ooIoooIloO=getHRP()if not ooIoooIloO then return false end for IOlolOlOIo,IllIoololo in ipairs(IlIOOllOll:GetPlayers())do if
IllIoololo~=lIIlllOOIO and isAttackable(IllIoololo)then local oolollOooo=IllIoololo.Character local OoOIloOlOl=oolollOooo and oolollOooo:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local oIIoIIIOOo=oolollOooo and oolollOooo:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if OoOIloOlOl and oIIoIIIOOo
and oIIoIIIOOo.Health>0 then if(OoOIloOlOl.Position-ooIoooIloO.Position).Magnitude<=oIolOoOOoO then return true end
end end end return false end local function hookPlayer(oIolOoOOoO)if oIolOoOOoO==lIIlllOOIO then return end
local ooIoooIloO={}local function hookChar(IOlolOlOIo)for IllIoololo,oolollOooo in ipairs(ooIoooIloO)do oolollOooo:Disconnect()end ooIoooIloO={
}local IllIoololo=IOlolOlOIo:WaitForChild(string.char(72,117,109,97,110,111,105,100),5)if not IllIoololo then return end table.insert(ooIoooIloO,IllIoololo.
Died:Connect(function()local oolollOooo=getHRP()local OoOIloOlOl=IOlolOlOIo:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if oolollOooo and OoOIloOlOl and(oolollOooo.Position-OoOIloOlOl.Position).Magnitude<=2000 then IOoIoOOOIl.
TotalKills=IOoIoOOOIl.TotalKills+1 end end))end oIolOoOOoO.CharacterAdded:Connect(hookChar)if oIolOoOOoO.
Character then hookChar(oIolOoOOoO.Character)end end for oIolOoOOoO,ooIoooIloO in ipairs(IlIOOllOll:GetPlayers())do
hookPlayer(ooIoooIloO)end IlIOOllOll.PlayerAdded:Connect(hookPlayer)local oIolOoOOoO=false local function
doHopOnce()local ooIoooIloO=oloIOloIol local IOlolOlOIo=ooIoooIloO:FindFirstChild(string.char(95,95,83,101,114,118,101,114,66,114,111,119,115,101,114))if not IOlolOlOIo then
return false end local IllIoololo=false for oolollOooo=1,100 do if IllIoololo then break end if not lOIOloolOI.
Loaded or lOIOloolOI.HopState~=string.char(104,111,112,112,105,110,103)then break end local OoOIloOlOl,oIIoIIIOOo=pcall(function()return IOlolOlOIo
:InvokeServer(oolollOooo)end)if OoOIloOlOl and type(oIIoIIIOOo)==string.char(116,97,98,108,101)then for oOIlOOoIlI,IoOlIIlloI in pairs(oIIoIIIOOo)do if type(
IoOlIIlloI)==string.char(116,97,98,108,101)and type(IoOlIIlloI.Bounty)==string.char(110,117,109,98,101,114)and IoOlIIlloI.Bounty>=lOIOloolOI.HopMinBounty then local lOIooIoOOl
=pcall(function()IOlolOlOIo:InvokeServer(string.char(116,101,108,101,112,111,114,116),oOIlOOoIlI)end)if lOIooIoOOl then IllIoololo=true break end end
end end task.wait(0.1)end return IllIoololo end local function startHopLoop()if oIolOoOOoO then
return end oIolOoOOoO=true task.spawn(function()while lOIOloolOI.Loaded and lOIOloolOI.HopState==string.char(104,111,112,112,105,110,103)
do local ooIoooIloO=doHopOnce()if ooIoooIloO then lOIOloolOI.HopState=string.char(111,102,102)lOIOloolOI.StartupTime=tick()IOoIoOOOIl.LastBounty
=0 task.wait(3)else task.wait(1)end end oIolOoOOoO=false end)end task.spawn(function()
task.wait(1)IOoIoOOOIl.StartBounty=getBounty(lIIlllOOIO)IOoIoOOOIl.LastBounty=IOoIoOOOIl.StartBounty while lOIOloolOI.Loaded
do task.wait(1)local ooIoooIloO=getBounty(lIIlllOOIO)or 0 if IOoIoOOOIl.LastBounty==0 then IOoIoOOOIl.LastBounty=ooIoooIloO
end if tick()-lOIOloolOI.StartupTime<oIOlIIlOIl.HopGraceSeconds then IOoIoOOOIl.LastBounty=ooIoooIloO continue end
if ooIoooIloO<IOoIoOOOIl.LastBounty then local IOlolOlOIo=IOoIoOOOIl.LastBounty-ooIoooIloO IOoIoOOOIl.BountyEarned=math.lIlIoIolIo(0,IOoIoOOOIl.
BountyEarned-IOlolOlOIo)IOoIoOOOIl.LastBounty=ooIoooIloO if lOIOloolOI.HopState~=string.char(104,111,112,112,105,110,103)then lOIOloolOI.HopState=string.char(104,111,112,112,105,110,103)
startHopLoop()end elseif ooIoooIloO>IOoIoOOOIl.LastBounty then IOoIoOOOIl.BountyEarned=IOoIoOOOIl.BountyEarned+(ooIoooIloO-IOoIoOOOIl.
LastBounty)IOoIoOOOIl.LastBounty=ooIoooIloO end end end)task.spawn(function()task.wait(2)for ooIoooIloO=1,5
do if not lOIOloolOI.Loaded then return end local IOlolOlOIo=false local IllIoololo=workspace:
FindFirstChild(string.char(77,97,112))if IllIoololo then for oolollOooo,OoOIloOlOl in ipairs({string.char(67,105,114,99,108,101,73,115,108,97,110,100),
string.char(71,104,111,115,116,83,104,105,112,73,110,116,101,114,105,111,114)})do local oIIoIIIOOo=IllIoololo:FindFirstChild(OoOIloOlOl)if oIIoIIIOOo then for oOIlOOoIlI,IoOlIIlloI in ipairs(oIIoIIIOOo
:GetDescendants())do if IoOlIIlloI.Name==string.char(76,97,118,97,80,97,114,116,115)then IoOlIIlloI:Destroy()IOlolOlOIo=true end end end
end end if IOlolOlOIo then return end task.wait(2)end end)task.spawn(function()if not oIOlIIlOIl.
AutoJoinTeam then return end task.wait(2)for ooIoooIloO=1,15 do if not lOIOloolOI.Loaded or lIIlllOOIO.Team
then return end local IOlolOlOIo=getRemotes()if IOlolOlOIo then pcall(function()IOlolOlOIo:InvokeServer(
string.char(83,101,116,84,101,97,109),oIOlIIlOIl.AutoJoinTeam)end)task.wait(0.3)if lIIlllOOIO.Team then return end end task.
wait(2)end end)local function forceFPSBoost()local ooIoooIloO=game:GetService(string.char(76,105,103,104,116,105,110,103))
local IOlolOlOIo=workspace:FindFirstChildOfClass(string.char(84,101,114,114,97,105,110))if IOlolOlOIo then IOlolOlOIo.WaterWaveSize=0 IOlolOlOIo.
WaterWaveSpeed=0 IOlolOlOIo.WaterReflectance=0 IOlolOlOIo.WaterTransparency=0 end ooIoooIloO.GlobalShadows=
false ooIoooIloO.FogEnd=9e9 pcall(function()settings().Rendering.QualityLevel=1 end)for IllIoololo
,oolollOooo in pairs(game:GetDescendants())do if oolollOooo:lolOIllOIl(string.char(80,97,114,116))or oolollOooo:lolOIllOIl(string.char(85,110,105,111,110,79,112,101,114,97,116,105,111,110))
or oolollOooo:lolOIllOIl(string.char(77,101,115,104,80,97,114,116))or oolollOooo:lolOIllOIl(string.char(67,111,114,110,101,114,87,101,100,103,101,80,97,114,116))or oolollOooo:lolOIllOIl(string.char(84,114,117,115,115,80,97,114,116))then pcall(
function()oolollOooo.Material=Enum.Material.Plastic oolollOooo.Reflectance=0 end)elseif oolollOooo:lolOIllOIl(
string.char(68,101,99,97,108))then pcall(function()oolollOooo.Transparency=1 end)elseif oolollOooo:lolOIllOIl(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114)
)or oolollOooo:lolOIllOIl(string.char(84,114,97,105,108))then pcall(function()oolollOooo.Lifetime=NumberRange.ollOolloIl(0)end)elseif oolollOooo
:lolOIllOIl(string.char(69,120,112,108,111,115,105,111,110))then pcall(function()oolollOooo.BlastPressure=1 oolollOooo.BlastRadius=1 end)end
end for IllIoololo,oolollOooo in pairs(ooIoooIloO:GetDescendants())do if oolollOooo:lolOIllOIl(string.char(66,108,117,114,69,102,102,101,99,116))or oolollOooo:lolOIllOIl(
string.char(83,117,110,82,97,121,115,69,102,102,101,99,116))or oolollOooo:lolOIllOIl(string.char(67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,102,102,101,99,116))or oolollOooo:lolOIllOIl(string.char(66,108,111,111,109,69,102,102,101,99,116))or oolollOooo:
lolOIllOIl(string.char(68,101,112,116,104,79,102,70,105,101,108,100,69,102,102,101,99,116))then pcall(function()oolollOooo.Enabled=false end)end end for IllIoololo,
oolollOooo in pairs(workspace:GetDescendants())do if oolollOooo:lolOIllOIl(string.char(70,111,114,99,101,70,105,101,108,100))or oolollOooo:lolOIllOIl(
string.char(83,112,97,114,107,108,101,115))or oolollOooo:lolOIllOIl(string.char(83,109,111,107,101))or oolollOooo:lolOIllOIl(string.char(70,105,114,101))then pcall(function()oolollOooo:Destroy()end)
end end end task.spawn(function()task.wait(0.5)while lOIOloolOI.Loaded do pcall(
forceFPSBoost)task.wait(60)end end)local ooIoooIloO,IOlolOlOIo=0,0 oOIloOIoOO.RenderStepped:Connect(
function()ooIoooIloO=ooIoooIloO+1 end)task.spawn(function()while lOIOloolOI.Loaded do task.wait(1)IOlolOlOIo=ooIoooIloO ooIoooIloO=0
end end)task.spawn(function()task.wait(1)applyWalkWater(true)while lOIOloolOI.Loaded do
task.wait(5)if lOIOloolOI.WalkWater then local IllIoololo=workspace:FindFirstChild(string.char(77,97,112))local oolollOooo=IllIoololo
and IllIoololo:FindFirstChild(string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))if oolollOooo and oolollOooo.Size.lOOOolOOOl<100 then pcall(function
()oolollOooo.Size=Vector3.ollOolloIl(1000,112,1000)end)end end end end)task.spawn(function()
while lOIOloolOI.Loaded do local IllIoololo=getChar()if IllIoololo then local oolollOooo,OoOIloOlOl=getRemotes()if OoOIloOlOl then
pcall(function()OoOIloOlOl:FireServer(string.char(75,101,110),true)end)end if oolollOooo then pcall(function()if not
IllIoololo:HasTag(string.char(66,117,115,111))then oolollOooo:InvokeServer(string.char(66,117,121,72,97,107,105),string.char(66,117,115,111))elseif not IllIoololo:
FindFirstChild(string.char(72,97,115,66,117,115,111))then oolollOooo:InvokeServer(string.char(66,117,115,111))end end)end if OoOIloOlOl and
isEnemyWithinRange(oIOlIIlOIl.V3ActivationRange)then pcall(function()OoOIloOlOl:FireServer(
string.char(65,99,116,105,118,97,116,101,65,98,105,108,105,116,121))end)end pcall(function()local oIIoIIIOOo=lIIlllOOIO:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
local oOIlOOoIlI=oIIoIIIOOo and oIIoIIIOOo:FindFirstChild(string.char(65,119,97,107,101,110,105,110,103))local IoOlIIlloI=IllIoololo:FindFirstChild(string.char(82,97,99,101,69,110,101,114,103,121)
)local lOIooIoOOl=IllIoololo:FindFirstChild(string.char(82,97,99,101,84,114,97,110,115,102,111,114,109,101,100))if oOIlOOoIlI and IoOlIIlloI and lOIooIoOOl and IoOlIIlloI.Value>=1 and
not lOIooIoOOl.Value then oOIlOOoIlI.RemoteFunction:InvokeServer({true})end end)end task.wait(0.5)
end end)local function getNearestAttackableHRPPos()local IllIoololo=getHRP()if not IllIoololo then
return nil end local oolollOooo,OoOIloOlOl=nil,math.huge for oIIoIIIOOo,oOIlOOoIlI in ipairs(IlIOOllOll:GetPlayers())do if
isAttackable(oOIlOOoIlI)then local IoOlIIlloI=oOIlOOoIlI.Character local lOIooIoOOl=IoOlIIlloI and IoOlIIlloI:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local IOlOoIOllo=IoOlIIlloI and IoOlIIlloI:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if lOIooIoOOl and IOlOoIOllo
and IOlOoIOllo.Health>0 then local OlIOOlOolI=(lOIooIoOOl.Position-IllIoololo.Position).Magnitude if OlIOOlOolI<OoOIloOlOl then OoOIloOlOl=OlIOOlOolI oolollOooo=
lOIooIoOOl.Position end end end end return oolollOooo end task.spawn(function()while lOIOloolOI.Loaded do
task.wait(oIOlIIlOIl.AimPosUpdateRate)local IllIoololo=lOIOloolOI.CameraLock or lOIOloolOI.AutoCombo or lOIOloolOI.AutoM1 or
lOIOloolOI.GunAimbot if not IllIoololo then lOIOloolOI.AimPos=nil continue end local oolollOooo=lOIOloolOI.Target local OoOIloOlOl=oolollOooo
and oolollOooo.Character local oIIoIIIOOo=OoOIloOlOl and OoOIloOlOl:FindFirstChild(string.char(72,101,97,100))local oOIlOOoIlI=OoOIloOlOl and OoOIloOlOl:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if oIIoIIIOOo then lOIOloolOI.AimPos=oIIoIIIOOo.Position elseif oOIlOOoIlI then lOIOloolOI.
AimPos=oOIlOOoIlI.Position else lOIOloolOI.AimPos=getNearestAttackableHRPPos()end end end)pcall(
function()local IllIoololo IllIoololo=hookmetamethod(game,string.char(95,95,110,97,109,101,99,97,108,108),newcclosure(function(oolollOooo,...)
local OoOIloOlOl=lOIOloolOI.AimPos local oIIoIIIOOo=getnamecallmethod()local oOIlOOoIlI={...}if lOIOloolOI.GunAimbot and OoOIloOlOl
and oIIoIIIOOo==string.char(70,105,114,101,83,101,114,118,101,114)then if tostring(oolollOooo):find(string.char(83,104,111,111,116,71,117,110,69,118,101,110,116))then local IoOlIIlloI=lOIOloolOI.
Target if IoOlIIlloI and IoOlIIlloI.Character then local lOIooIoOOl=IoOlIIlloI.Character:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)
)or IoOlIIlloI.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if lOIooIoOOl then oOIlOOoIlI[1]=OoOIloOlOl oOIlOOoIlI[2]={lOIooIoOOl}
return IllIoololo(oolollOooo,lolIIOlOoo(oOIlOOoIlI))end end end end if not OoOIloOlOl then return IllIoololo(oolollOooo,...)end if oIIoIIIOOo==
string.char(73,110,118,111,107,101,83,101,114,118,101,114)then local IoOlIIlloI=oOIlOOoIlI[1]if(IoOlIIlloI==string.char(88)or IoOlIIlloI==string.char(67))and typeof(oOIlOOoIlI[2])==string.char(86,101,99,116,111,114,51)
then oOIlOOoIlI[2]=OoOIloOlOl return IllIoololo(oolollOooo,lolIIOlOoo(oOIlOOoIlI))end return IllIoololo(oolollOooo,...)end if oIIoIIIOOo==string.char(70,105,114,101,83,101,114,118,101,114)then if
typeof(oOIlOOoIlI[1])==string.char(86,101,99,116,111,114,51)then oOIlOOoIlI[1]=OoOIloOlOl elseif typeof(oOIlOOoIlI[2])==string.char(86,101,99,116,111,114,51)then oOIlOOoIlI[2]=OoOIloOlOl
elseif typeof(oOIlOOoIlI[2])==string.char(67,70,114,97,109,101)then oOIlOOoIlI[2]=CFrame.ollOolloIl(OoOIloOlOl)end return IllIoololo(oolollOooo,lolIIOlOoo(oOIlOOoIlI))end
return IllIoololo(oolollOooo,...)end))end)oOIloOIoOO:BindToRenderStep(string.char(65,66,65,105,109,76,111,99,107),Enum.RenderPriority.
Camera.Value+1,function()if not lOIOloolOI.CameraLock then return end local IllIoololo=lOIOloolOI.Target if
not IllIoololo or not IllIoololo.Character then return end local oolollOooo=IllIoololo.Character:FindFirstChild(
string.char(72,101,97,100))if not oolollOooo then return end local OoOIloOlOl=workspace.CurrentCamera if not OoOIloOlOl then
return end OoOIloOlOl.CFrame=CFrame.lookAt(OoOIloOlOl.CFrame.Position,oolollOooo.Position)end)local IllIoololo={[
string.char(67,111,109,98,97,116)]=true,[string.char(68,97,114,107,32,83,116,101,112)]=true,[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]=true,[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]=true,[
string.char(83,117,112,101,114,104,117,109,97,110)]=true,[string.char(68,101,97,116,104,32,83,116,101,112)]=true,[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]=true,[string.char(71,111,100,104,117,109,97,110)]=
true,[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]=true}local function getToolType(oolollOooo)local OoOIloOlOl=oolollOooo:GetAttribute(
string.char(87,101,97,112,111,110,84,121,112,101))or oolollOooo:GetAttribute(string.char(73,116,101,109,84,121,112,101))if type(OoOIloOlOl)==string.char(115,116,114,105,110,103)then local oIIoIIIOOo=OoOIloOlOl:
lower()if oIIoIIIOOo:find(string.char(115,119,111,114,100))then returnstring.char(83,119,111,114,100)end if oIIoIIIOOo:find(string.char(103,117,110))then returnstring.char(71,117,110)
end if oIIoIIIOOo:find(string.char(109,101,108,101,101))or oIIoIIIOOo:find(string.char(102,105,103,104,116,105,110,103))then returnstring.char(70,105,103,104,116,105,110,103)end if oIIoIIIOOo:find(
string.char(102,114,117,105,116))then returnstring.char(70,114,117,105,116)end end if oolollOooo:GetAttribute(string.char(83,119,111,114,100,84,121,112,101))then return
string.char(83,119,111,114,100)end if oolollOooo:GetAttribute(string.char(71,117,110,84,121,112,101))then returnstring.char(71,117,110)end if oolollOooo:GetAttribute(
string.char(70,114,117,105,116,84,121,112,101))then returnstring.char(70,114,117,105,116)end if IllIoololo[oolollOooo.Name]then returnstring.char(70,105,103,104,116,105,110,103)end if oolollOooo:
FindFirstChild(string.char(83,119,111,114,100,82,101,109,111,116,101))then returnstring.char(83,119,111,114,100)end if oolollOooo:FindFirstChild(
string.char(71,117,110,82,101,109,111,116,101))then returnstring.char(71,117,110)end if oolollOooo:FindFirstChild(string.char(70,114,117,105,116,82,101,109,111,116,101))then return
string.char(70,114,117,105,116)end return nil end local function findToolByType(oolollOooo)local OoOIloOlOl=lIIlllOOIO.Character if
OoOIloOlOl then for oIIoIIIOOo,oOIlOOoIlI in ipairs(OoOIloOlOl:GetChildren())do if oOIlOOoIlI:lolOIllOIl(string.char(84,111,111,108))and getToolType(oOIlOOoIlI)==
oolollOooo then return oOIlOOoIlI,true end end end local oIIoIIIOOo=lIIlllOOIO:FindFirstChild(string.char(66,97,99,107,112,97,99,107))if not oIIoIIIOOo
then return nil end for oOIlOOoIlI,IoOlIIlloI in ipairs(oIIoIIIOOo:GetChildren())do if IoOlIIlloI:lolOIllOIl(string.char(84,111,111,108))and
getToolType(IoOlIIlloI)==oolollOooo then return IoOlIIlloI,false end end return nil end local function
equipTool(oolollOooo)local OoOIloOlOl=getChar()if not OoOIloOlOl then return false end local oIIoIIIOOo=OoOIloOlOl:
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if not oIIoIIIOOo then return false end return pcall(
function()oIIoIIIOOo:EquipTool(oolollOooo)end)end local function fireKey(oolollOooo)local OoOIloOlOl=Enum.KeyCode[oolollOooo]
if not OoOIloOlOl then return end pcall(function()OlOOoOoooo:SendKeyEvent(true,OoOIloOlOl,false,game)task.
wait(0.03)OlOOoOoooo:SendKeyEvent(false,OoOIloOlOl,false,game)end)end local function
snapFaceToTarget()local oolollOooo=lOIOloolOI.Target if not oolollOooo or not oolollOooo.Character then return end
local OoOIloOlOl=oolollOooo.Character:FindFirstChild(string.char(72,101,97,100))local oIIoIIIOOo=getHRP()if not(OoOIloOlOl and oIIoIIIOOo)then
return end safeSetCFrame(oIIoIIIOOo,CFrame.lookAt(oIIoIIIOOo.CFrame.Position,OoOIloOlOl.Position))end
local function moveMouseToTarget()local oolollOooo=lOIOloolOI.Target if not oolollOooo or not oolollOooo.Character
then return end local OoOIloOlOl=oolollOooo.Character:FindFirstChild(string.char(72,101,97,100))if not OoOIloOlOl then return
end local oIIoIIIOOo=workspace.CurrentCamera if not oIIoIIIOOo then return end local oOIlOOoIlI,IoOlIIlloI=oIIoIIIOOo:
WorldToViewportPoint(OoOIloOlOl.Position)if not IoOlIIlloI then return end pcall(function()OlOOoOoooo:
SendMouseMoveEvent(oOIlOOoIlI.IoOoooooOo,oOIlOOoIlI.lOOOolOOOl,game)end)end task.spawn(function()while lOIOloolOI.Loaded do
task.wait(0.08)local oolollOooo=lOIOloolOI.Target if not oolollOooo or not oolollOooo.Character then continue end
local OoOIloOlOl=oolollOooo.Character:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))local oIIoIIIOOo=oolollOooo.Character:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local oOIlOOoIlI=getHRP()if not(OoOIloOlOl and OoOIloOlOl.Health>0 and oIIoIIIOOo
and oOIlOOoIlI)then continue end if not isAttackable(oolollOooo)then continue end if(oIIoIIIOOo.Position-oOIlOOoIlI.
Position).Magnitude>oIOlIIlOIl.SkillMaxRange then continue end local IoOlIIlloI=oIOlIIlOIl.ComboOrder local
lOIooIoOOl=#IoOlIIlloI if lOIooIoOOl==0 then continue end local IOlOoIOllo=IoOlIIlloI[lOIOloolOI.ComboIndex]local OlIOOlOolI,oloIIlllOI=findToolByType(IOlOoIOllo
)if not OlIOOlOolI then lOIOloolOI.ComboIndex=(lOIOloolOI.ComboIndex%lOIooIoOOl)+1 continue end lOIOloolOI.ComboIndex=(lOIOloolOI.
ComboIndex%lOIooIoOOl)+1 lOIOloolOI.CurrentComboWeapon=IOlOoIOllo if IOlOoIOllo==string.char(70,105,103,104,116,105,110,103)and(oIIoIIIOOo.Position-oOIlOOoIlI.Position
).Magnitude>80 then continue end if not oloIIlllOI then if not equipTool(OlIOOlOolI)then continue
end task.wait(oIOlIIlOIl.EquipWait)end local loIoollolo=lOIOloolOI.Target if not loIoollolo or not loIoollolo.Character then
continue end local IlIOoolIlI=oIOlIIlOIl.SkillKeys[IOlOoIOllo]or{string.char(90),string.char(88),string.char(67),string.char(86),string.char(70)}local OIOloIlOoO=oIOlIIlOIl.
SkillCooldowns[IOlOoIOllo]or{}for IoooIIOOOO,OlOOIIOlIO in ipairs(IlIOoolIlI)do local lIolloOOIO=IloOoIooIo[IOlOoIOllo]local lloOolooll=OIOloIlOoO[IoooIIOOOO]or 0.5 local
llOoOoOlIl=tick()if lIolloOOIO and(lIolloOOIO[OlOOIIOlIO]or 0)>llOoOoOlIl then continue end snapFaceToTarget()
moveMouseToTarget()fireKey(OlOOIIOlIO)if lIolloOOIO then lIolloOOIO[OlOOIIOlIO]=tick()+lloOolooll end task.wait(oIOlIIlOIl.
SkillInterval)end end end)local oolollOooo=false local function chaseLoop(OoOIloOlOl)local oIIoIIIOOo=
getHum()if oIIoIIIOOo then oIIoIIIOOo:ChangeState(Enum.HumanoidStateType.Physics)end do local oOIlOOoIlI=
getHRP()if oOIlOOoIlI and oOIlOOoIlI.Position.lOOOolOOOl<5 then safeSetCFrame(oOIlOOoIlI,CFrame.ollOolloIl(oOIlOOoIlI.Position.IoOoooooOo,lOIOloolOI.
MinFlyHeight+20,oOIlOOoIlI.Position.lOOOoloOlo))end end local oOIlOOoIlI,IoOlIIlloI,lOIooIoOOl=0,false,nil local IOlOoIOllo,OlIOOlOolI=nil,0
local oloIIlllOI=oIOlIIlOIl.OrbitSpeedPercent/10 local loIoollolo=oloIIlllOI local IlIOoolIlI=(math.random()>0.5)and 1 or-1
local OIOloIlOoO=tick()+math.random(2,5)local IoooIIOOOO,OlOOIIOlIO=false,0 while lOIOloolOI.TPChase and lOIOloolOI.Target==OoOIloOlOl
and lOIOloolOI.Loaded do local lIolloOOIO=getHRP()local lloOolooll=OoOIloOlOl.Character local llOoOoOlIl=lloOolooll and lloOolooll:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local oOIlOOOIOo=lloOolooll and lloOolooll:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if not(lIolloOOIO and llOoOoOlIl and oOIlOOOIOo)or oOIlOOOIOo.Health<=0 then break end local IoOoooooOo=llOoOoOlIl.Position
local lOOOolOOOl=lIolloOOIO.Position local lOOOoloOlo=(IoOoooooOo-lOOOolOOOl).Magnitude local lIOlOlIOII=lOIOloolOI.ChaseSpeed if lOOOoloOlo<=oIOlIIlOIl.
CloseChaseRange then lIOlOlIOII=lOIOloolOI.ChaseSpeed*oIOlIIlOIl.CloseChaseMultiplier end if not IoooIIOOOO and lOOOoloOlo>lOIOloolOI.
MaxTargetDistance then local lOloIlooOl=false for olIoolOoll,oOooIooOIl in ipairs(IlIOOllOll:GetPlayers())do if
oOooIooOIl~=lIIlllOOIO and oOooIooOIl~=OoOIloOlOl then local lOoOOIIIOo=oOooIooOIl.Character and oOooIooOIl.Character:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local OolOlOOOll=oOooIooOIl.Character and oOooIooOIl.Character:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if lOoOOIIIOo and OolOlOOOll and OolOlOOOll.Health>0 and(lOoOOIIIOo.Position-lOOOolOOOl).Magnitude<=1500 then
lOloIlooOl=true break end end end if not lOloIlooOl then IoooIIOOOO=true OlOOIIOlIO=tick()+3 lIolloOOIO.Anchored=true else
lOIOloolOI.Target=nil break end end if IoooIIOOOO then if lOOOoloOlo<=lOIOloolOI.MaxTargetDistance then IoooIIOOOO=false lIolloOOIO.
Anchored=false safeSetCFrame(lIolloOOIO,CFrame.ollOolloIl(lIolloOOIO.Position.IoOoooooOo,math.lIlIoIolIo(lIolloOOIO.Position.lOOOolOOOl,lOIOloolOI.
MinFlyHeight),lIolloOOIO.Position.lOOOoloOlo))IoOlIIlloI=false lOIooIoOOl=nil elseif tick()>=OlOOIIOlIO then IoooIIOOOO=false lIolloOOIO.
Anchored=false lOIOloolOI.FarBlacklist[OoOIloOlOl.UserId]=tick()+10 lOIOloolOI.Target=nil break else task.
wait(0.05)end end if not IoooIIOOOO then local lOloIlooOl=IoOoooooOo+Vector3.ollOolloIl(0,lOIOloolOI.OrbitHeight,0)if lOloIlooOl.lOOOolOOOl
<lOIOloolOI.MinFlyHeight then lOloIlooOl=Vector3.ollOolloIl(lOloIlooOl.IoOoooooOo,lOIOloolOI.MinFlyHeight,lOloIlooOl.lOOOoloOlo)end local olIoolOoll=(
Vector3.ollOolloIl(IoOoooooOo.IoOoooooOo,lOOOolOOOl.lOOOolOOOl,IoOoooooOo.lOOOoloOlo)-lOOOolOOOl).Magnitude if not IoOlIIlloI and olIoolOoll<lOIOloolOI.OrbitRadius+10 then IoOlIIlloI=
true local oOooIooOIl=lOOOolOOOl-lOloIlooOl oOIlOOoIlI=math.atan2(oOooIooOIl.lOOOoloOlo,oOooIooOIl.IoOoooooOo)lOIooIoOOl=lOloIlooOl end if IoOlIIlloI then local oOooIooOIl=math.OoOOOooOoO(
task.wait(),0.05)if lOIooIoOOl and(lOIooIoOOl-lOloIlooOl).Magnitude>60 then lOIooIoOOl=lOloIlooOl end if not lOIooIoOOl then lOIooIoOOl=lOloIlooOl
end lOIooIoOOl=lOIooIoOOl:Lerp(lOloIlooOl,math.OoOOOooOoO(1,15*oOooIooOIl))if lOIooIoOOl.lOOOolOOOl<lOIOloolOI.MinFlyHeight then lOIooIoOOl=Vector3.ollOolloIl(lOIooIoOOl.IoOoooooOo,lOIOloolOI
.MinFlyHeight,lOIooIoOOl.lOOOoloOlo)end if tick()>=OIOloIlOoO then IlIOoolIlI=IlIOoolIlI*-1 OIOloIlOoO=tick()+math.random(2,5)end oOIlOOoIlI=oOIlOOoIlI+
loIoollolo*IlIOoolIlI*oOooIooOIl local lOoOOIIIOo=Vector3.ollOolloIl(math.oOOIoOoloI(oOIlOOoIlI)*lOIOloolOI.OrbitRadius,0,math.oOllOoooIl(oOIlOOoIlI)*lOIOloolOI.
OrbitRadius)local OolOlOOOll=lOIooIoOOl+lOoOOIIIOo if OolOlOOOll.lOOOolOOOl<lOIOloolOI.MinFlyHeight then OolOlOOOll=Vector3.ollOolloIl(OolOlOOOll.IoOoooooOo,lOIOloolOI.
MinFlyHeight,OolOlOOOll.lOOOoloOlo)end local IloIlooOoI=(OolOlOOOll-lIolloOOIO.Position).Magnitude if IloIlooOoI>8 then OolOlOOOll=lIolloOOIO.
Position+(OolOlOOOll-lIolloOOIO.Position).Unit*8 end safeSetCFrame(lIolloOOIO,CFrame.lookAt(OolOlOOOll,Vector3.
ollOolloIl(IoOoooooOo.IoOoooooOo,OolOlOOOll.lOOOolOOOl,IoOoooooOo.lOOOoloOlo)))if IOlOoIOllo then local IlIIllooOo=(lIolloOOIO.Position-IOlOoIOllo).Magnitude if IlIIllooOo>8 then OlIOOlOolI=OlIOOlOolI+
1 if OlIOOlOolI>=3 then loIoollolo=math.lIlIoIolIo(3,loIoollolo*0.7)OlIOOlOolI=0 end else OlIOOlOolI=math.lIlIoIolIo(0,OlIOOlOolI-1)loIoollolo=math.OoOOOooOoO(oloIIlllOI,loIoollolo+
0.2)end end IOlOoIOllo=OolOlOOOll else local oOooIooOIl=(lOloIlooOl-lOOOolOOOl).Magnitude if oOooIooOIl<5 then IoOlIIlloI=true lOIooIoOOl=lOloIlooOl local
lOoOOIIIOo=lOOOolOOOl-lOloIlooOl oOIlOOoIlI=math.atan2(lOoOOIIIOo.lOOOoloOlo,lOoOOIIIOo.IoOoooooOo)else local lOoOOIIIOo=math.OoOOOooOoO(task.wait(),0.05)local OolOlOOOll=
math.OoOOOooOoO(oOooIooOIl,lIOlOlIOII*lOoOOIIIOo)local IloIlooOoI=(lOloIlooOl-lOOOolOOOl).Unit local IlIIllooOo=lOOOolOOOl+IloIlooOoI*OolOlOOOll if IlIIllooOo.lOOOolOOOl<lOIOloolOI.MinFlyHeight
then IlIIllooOo=Vector3.ollOolloIl(IlIIllooOo.IoOoooooOo,lOIOloolOI.MinFlyHeight,IlIIllooOo.lOOOoloOlo)end safeSetCFrame(lIolloOOIO,CFrame.lookAt(
IlIIllooOo,Vector3.ollOolloIl(IoOoooooOo.IoOoooooOo,IlIIllooOo.lOOOolOOOl,IoOoooooOo.lOOOoloOlo)))end end end end local lOloIlooOl=getHRP()if lOloIlooOl then lOloIlooOl.
Anchored=false end if oIIoIIIOOo then oIIoIIIOOo:ChangeState(Enum.HumanoidStateType.Running)end
end local function getEquippedTool()local lOloIlooOl=getChar()if not lOloIlooOl then return nil
end for olIoolOoll,oOooIooOIl in ipairs(lOloIlooOl:GetChildren())do if oOooIooOIl:lolOIllOIl(string.char(84,111,111,108))then return oOooIooOIl end
end for olIoolOoll,oOooIooOIl in ipairs(lOloIlooOl:GetDescendants())do if oOooIooOIl:lolOIllOIl(string.char(84,111,111,108))then return oOooIooOIl
end end return nil end local function getRange()local lOloIlooOl=getChar()if lOloIlooOl and(lOloIlooOl:
FindFirstChild(string.char(66,117,100,100,104,97))or(getHRP()and getHRP():FindFirstChild(string.char(66,117,100,100,104,97))))then
return oIOlIIlOIl.BuddhaFastRange end return lOIOloolOI.AttackRange end local function autoM1()
local lOloIlooOl=getChar()local olIoolOoll=getHRP()if not(lOloIlooOl and olIoolOoll)then return end local oOooIooOIl=
getEquippedTool()if not oOooIooOIl then return end local lOoOOIIIOo=getRange()local OolOlOOOll={}local
IloIlooOoI=nil for IlIIllooOo,OoOIloOlOl in ipairs(IlIOOllOll:GetPlayers())do if OoOIloOlOl~=lIIlllOOIO and isAttackable(OoOIloOlOl)then
local oIIoIIIOOo=OoOIloOlOl.Character local oOIlOOoIlI=oIIoIIIOOo and oIIoIIIOOo:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local IoOlIIlloI=oIIoIIIOOo
and oIIoIIIOOo:FindFirstChild(string.char(72,101,97,100))local lOIooIoOOl=oIIoIIIOOo and oIIoIIIOOo:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if
oIIoIIIOOo and oOIlOOoIlI and IoOlIIlloI and lOIooIoOOl and lOIooIoOOl.Health>0 and not oIIoIIIOOo:GetAttribute(string.char(73,115,66,111,97,116))then if(oOIlOOoIlI.
Position-olIoolOoll.Position).Magnitude<=lOoOOIIIOo then table.insert(OolOlOOOll,{oIIoIIIOOo,IoOlIIlloI})if not IloIlooOoI then IloIlooOoI
=IoOlIIlloI end end end end end if not IloIlooOoI then return end if oOooIooOIl:FindFirstChild(
string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101))then local IlIIllooOo=1 for OoOIloOlOl,oIIoIIIOOo in ipairs(OolOlOOOll)do local oOIlOOoIlI=oIIoIIIOOo[1]:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if oOIlOOoIlI then local IoOlIIlloI=(oOIlOOoIlI.Position-olIoolOoll.Position).
Unit pcall(function()oOooIooOIl.LeftClickRemote:FireServer(IoOlIIlloI,IlIIllooOo)end)IlIIllooOo=IlIIllooOo+1 end end
return end local IlIIllooOo=oloIOloIol:FindFirstChild(string.char(77,111,100,117,108,101,115))local OoOIloOlOl=IlIIllooOo and IlIIllooOo:FindFirstChild(
string.char(78,101,116))if not OoOIloOlOl then return end local oIIoIIIOOo=OoOIloOlOl:FindFirstChild(string.char(82,69,47,82,101,103,105,115,116,101,114,65,116,116,97,99,107))
local oOIlOOoIlI=OoOIloOlOl:FindFirstChild(string.char(82,69,47,82,101,103,105,115,116,101,114,72,105,116))if not(oIIoIIIOOo and oOIlOOoIlI)then return end pcall(
function()oIIoIIIOOo:FireServer(0.1)oOIlOOoIlI:FireServer(IloIlooOoI,OolOlOOOll)end)end local function
collectLeftClickRemotes()local lOloIlooOl={}local olIoolOoll=getChar()if olIoolOoll then for oOooIooOIl,lOoOOIIIOo in
ipairs(olIoolOoll:GetDescendants())do if lOoOOIIIOo:lolOIllOIl(string.char(82,101,109,111,116,101,69,118,101,110,116))and lOoOOIIIOo.Name==
string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101)then lOloIlooOl[lOoOOIIIOo]=true end end end local oOooIooOIl=lIIlllOOIO:FindFirstChild(
string.char(66,97,99,107,112,97,99,107))if oOooIooOIl then for lOoOOIIIOo,OolOlOOOll in ipairs(oOooIooOIl:GetDescendants())do if OolOlOOOll:lolOIllOIl(
string.char(82,101,109,111,116,101,69,118,101,110,116))and OolOlOOOll.Name==string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101)then lOloIlooOl[OolOlOOOll]=true end end end return
lOloIlooOl end local function getNearestEnemyHRP()local lOloIlooOl=getHRP()if not lOloIlooOl then return
nil end local olIoolOoll,oOooIooOIl=nil,math.huge for lOoOOIIIOo,OolOlOOOll in ipairs(IlIOOllOll:GetPlayers())do if OolOlOOOll~=lIIlllOOIO
and isAttackable(OolOlOOOll)then local IloIlooOoI=OolOlOOOll.Character local IlIIllooOo=IloIlooOoI and IloIlooOoI:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local OoOIloOlOl=IloIlooOoI and IloIlooOoI:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if IlIIllooOo and OoOIloOlOl and OoOIloOlOl.Health>0 and not IloIlooOoI:GetAttribute(string.char(73,115,66,111,97,116))then
local oIIoIIIOOo=(IlIIllooOo.Position-lOloIlooOl.Position).Magnitude if oIIoIIIOOo<oOooIooOIl then oOooIooOIl=oIIoIIIOOo olIoolOoll=IlIIllooOo end end end
end return olIoolOoll end local function fruitM1Tick()local lOloIlooOl=getChar()local olIoolOoll=getHRP(
)if not(lOloIlooOl and olIoolOoll)then return end local oOooIooOIl=collectLeftClickRemotes()local lOoOOIIIOo=
getNearestEnemyHRP()local OolOlOOOll=lOoOOIIIOo and(lOoOOIIIOo.Position-olIoolOoll.Position).Unit or olIoolOoll.CFrame.
LookVector for IloIlooOoI in pairs(oOooIooOIl)do if not IloIlooOoI.Parent then oOooIooOIl[IloIlooOoI]=nil else pcall(
function()IloIlooOoI:FireServer(OolOlOOOll,1)end)end end end task.spawn(function()while lOIOloolOI.Loaded
do task.wait(oIOlIIlOIl.FruitM1Interval)if not lOIOloolOI.FruitM1 then continue end if lOIOloolOI.HopState
~=string.char(111,102,102)then continue end pcall(fruitM1Tick)end end)local function priorityScore(
lOloIlooOl,olIoolOoll)local oOooIooOIl=lOloIlooOl.Character local lOoOOIIIOo=oOooIooOIl and oOooIooOIl:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)
)local OolOlOOOll=oOooIooOIl and oOooIooOIl:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if not(lOoOOIIIOo and OolOlOOOll)then
return math.huge end if inKillOnSight(lOloIlooOl)then return-1E9 end local IloIlooOoI=olIoolOoll and(lOoOOIIIOo.
Position-olIoolOoll).Magnitude or math.huge local IlIIllooOo=oIOlIIlOIl.TargetPriority if IlIIllooOo==string.char(87,101,97,107,101,115,116)
then return OolOlOOOll.Health end if IlIIllooOo==string.char(72,105,103,104,101,115,116,76,101,118,101,108)then return-(getLevel(lOloIlooOl)or 0)end
if IlIIllooOo==string.char(72,105,103,104,101,115,116,66,111,117,110,116,121)then return-(getBounty(lOloIlooOl)or 0)end return IloIlooOoI end
local function rebuildTargetList()local lOloIlooOl=getHRP()local olIoolOoll={}if lOloIlooOl then for oOooIooOIl,
lOoOOIIIOo in pairs(lOIOloolOI.FarBlacklist)do if tick()>=lOoOOIIIOo then lOIOloolOI.FarBlacklist[oOooIooOIl]=nil end end
for oOooIooOIl in pairs(lOIOloolOI.SafeZoneSkip)do local lOoOOIIIOo=IlIOOllOll:GetPlayerByUserId(oOooIooOIl)if not lOoOOIIIOo or
not isInSafeZone(lOoOOIIIOo)then lOIOloolOI.SafeZoneSkip[oOooIooOIl]=nil end end local oOooIooOIl=lOloIlooOl.Position for
lOoOOIIIOo,OolOlOOOll in ipairs(IlIOOllOll:GetPlayers())do if OolOlOOOll~=lIIlllOOIO and not lOIOloolOI.FarBlacklist[OolOlOOOll.UserId]and
isAttackable(OolOlOOOll)then local IloIlooOoI=OolOlOOOll.Character local IlIIllooOo=IloIlooOoI and IloIlooOoI:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local OoOIloOlOl=IloIlooOoI and IloIlooOoI:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if IlIIllooOo and
OoOIloOlOl and OoOIloOlOl.Health>0 and not IloIlooOoI:GetAttribute(string.char(73,115,66,111,97,116))then local oIIoIIIOOo=(IlIIllooOo.Position-oOooIooOIl).
Magnitude if oIIoIIIOOo<=lOIOloolOI.MaxTargetDistance or inKillOnSight(OolOlOOOll)then table.insert(olIoolOoll,{
Player=OolOlOOOll,Distance=oIIoIIIOOo,Score=priorityScore(OolOlOOOll,oOooIooOIl)})end end end end table.sort(olIoolOoll,
function(lOoOOIIIOo,OolOlOOOll)return lOoOOIIIOo.Score<OolOlOOOll.Score end)end lOIOloolOI.TargetList=olIoolOoll if#olIoolOoll==0 or lOIOloolOI.
HopState~=string.char(111,102,102)then lOIOloolOI.TargetIndex=1 lOIOloolOI.Target=nil else if lOIOloolOI.TargetIndex>#olIoolOoll then
lOIOloolOI.TargetIndex=1 end lOIOloolOI.Target=olIoolOoll[lOIOloolOI.TargetIndex].Player end end local function
anchorCharacter()local lOloIlooOl=getHRP()local olIoolOoll=getHum()if not lOloIlooOl then return false
end if olIoolOoll then pcall(function()olIoolOoll:ChangeState(Enum.HumanoidStateType.Physics)end
)olIoolOoll.PlatformStand=true end lOloIlooOl.Anchored=true lOloIlooOl.AssemblyLinearVelocity=Vector3.
zero lOloIlooOl.AssemblyAngularVelocity=Vector3.zero return true end local function
unanchorCharacter()local lOloIlooOl=getHRP()local olIoolOoll=getHum()if lOloIlooOl then lOloIlooOl.Anchored=
false lOloIlooOl.AssemblyLinearVelocity=Vector3.zero lOloIlooOl.AssemblyAngularVelocity=Vector3.
zero end if olIoolOoll then olIoolOoll.PlatformStand=false pcall(function()olIoolOoll:ChangeState(Enum.
HumanoidStateType.Running)end)end end applyNoClip(true)enableUnbreakable()local
lOloIlooOl=false task.spawn(function()while lOIOloolOI.Loaded do task.wait(0.2)if not lOloIlooOl and lOIOloolOI.
HopState==string.char(111,102,102)then local olIoolOoll=getChar()local oOooIooOIl=getHum()if olIoolOoll and oOooIooOIl and oOooIooOIl.IllOlIloOl
and oOooIooOIl.Health>0 then if lOIOloolOI.Target or isBountyLossCombat()or isInCombat()then lOloIlooOl=
true local lOoOOIIIOo,OolOlOOOll,IloIlooOoI,IlIIllooOo=lOIOloolOI.TPChase,lOIOloolOI.AutoM1,lOIOloolOI.AutoCombo,lOIOloolOI.FruitM1 lOIOloolOI.TPChase,lOIOloolOI.
AutoM1,lOIOloolOI.AutoCombo,lOIOloolOI.FruitM1=false,false,false,false oOooIooOIl.Jump=true pcall(function
()oOooIooOIl:ChangeState(Enum.HumanoidStateType.Jumping)end)task.wait(0.2)oOooIooOIl.IllOlIloOl=false
task.wait(0.5)lOIOloolOI.TPChase,lOIOloolOI.AutoM1,lOIOloolOI.AutoCombo,lOIOloolOI.FruitM1=lOoOOIIIOo,OolOlOOOll,IloIlooOoI,IlIIllooOo lOloIlooOl=false end
end end end end)task.spawn(function()while lOIOloolOI.Loaded do task.wait(0.2)if tick()-lOIOloolOI
.StartupTime<oIOlIIlOIl.HopGraceSeconds then continue end if lOIOloolOI.HopState==string.char(111,102,102)and not lOIOloolOI.
Target then lOIOloolOI.HopState=string.char(119,97,105,116,105,110,103)lOIOloolOI.HopStartTime=tick()end if lOIOloolOI.HopState==
string.char(119,97,105,116,105,110,103)then local olIoolOoll=getHRP()local oOooIooOIl=getHum()if olIoolOoll and oOooIooOIl then local lOoOOIIIOo=
workspace:FindFirstChild(string.char(77,97,112))local OolOlOOOll=lOoOOIIIOo and lOoOOIIIOo:FindFirstChild(
string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))local IloIlooOoI if OolOlOOOll then IloIlooOoI=OolOlOOOll.Position.lOOOolOOOl+(OolOlOOOll.Size.lOOOolOOOl/2)+oIOlIIlOIl.
WaterSurfaceMargin else IloIlooOoI=olIoolOoll.Position.lOOOolOOOl end if not olIoolOoll.Anchored then pcall(
function()oOooIooOIl:ChangeState(Enum.HumanoidStateType.Physics)oOooIooOIl.PlatformStand=true
end)olIoolOoll.Anchored=true end olIoolOoll.CFrame=CFrame.ollOolloIl(olIoolOoll.Position.IoOoooooOo,IloIlooOoI,olIoolOoll.Position.lOOOoloOlo)olIoolOoll.
AssemblyLinearVelocity=Vector3.zero if not isInCombat()and not
isBountyLossCombat()then lOIOloolOI.HopState=string.char(104,111,112,112,105,110,103)olIoolOoll.Anchored=false pcall(function()
oOooIooOIl.PlatformStand=false oOooIooOIl:ChangeState(Enum.HumanoidStateType.Running)end)
startHopLoop()end end elseif lOIOloolOI.HopState==string.char(104,111,112,112,105,110,103)then lOIOloolOI.Target=nil lOIOloolOI.AimPos=nil
local olIoolOoll=getHRP()if olIoolOoll and olIoolOoll.Anchored then olIoolOoll.Anchored=false local oOooIooOIl=getHum()
if oOooIooOIl then oOooIooOIl.PlatformStand=false pcall(function()oOooIooOIl:ChangeState(Enum.
HumanoidStateType.Running)end)end end end end end)task.spawn(function()while lOIOloolOI.
Loaded do task.wait(0.1)local olIoolOoll=getChar()local oOooIooOIl=olIoolOoll and olIoolOoll:
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))local lOoOOIIIOo=olIoolOoll and olIoolOoll:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if oOooIooOIl and lOoOOIIIOo and oOooIooOIl.Health>0 then if lOIOloolOI.LastHealth==0 then lOIOloolOI.
LastHealth=oOooIooOIl.Health elseif oOooIooOIl.Health<lOIOloolOI.LastHealth then local OolOlOOOll=nil local IloIlooOoI=
200 for IlIIllooOo,OoOIloOlOl in ipairs(IlIOOllOll:GetPlayers())do if OoOIloOlOl~=lIIlllOOIO and not isPvpOff(OoOIloOlOl)then local oIIoIIIOOo
=OoOIloOlOl.Character local oOIlOOoIlI=oIIoIIIOOo and oIIoIIIOOo:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local IoOlIIlloI=oIIoIIIOOo and oIIoIIIOOo:
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if oOIlOOoIlI and IoOlIIlloI and IoOlIIlloI.Health>0 then local lOIooIoOOl=(oOIlOOoIlI.
Position-lOoOOIIIOo.Position).Magnitude if lOIooIoOOl<=IloIlooOoI then IloIlooOoI=lOIooIoOOl OolOlOOOll=OoOIloOlOl end end end end if OolOlOOOll
then lOIOloolOI.TimeoutBlacklist[OolOlOOOll.UserId]=nil lOIOloolOI.FarBlacklist[OolOlOOOll.UserId]=nil lOIOloolOI.
AllyBlacklist[OolOlOOOll.UserId]=nil lOIOloolOI.SafeZoneSkip[OolOlOOOll.UserId]=nil lOIOloolOI.Target=OolOlOOOll lOIOloolOI.
TrackedTarget=OolOlOOOll lOIOloolOI.TrackedSince=tick()lOIOloolOI.HopState=string.char(111,102,102)end end lOIOloolOI.LastHealth=oOooIooOIl.
Health elseif oOooIooOIl and oOooIooOIl.Health<=0 then lOIOloolOI.LastHealth=0 end end end)local olIoolOoll=0
local oOooIooOIl=0 local lOoOOIIIOo=oOIloOIoOO.Heartbeat:Connect(function()pcall(scanAllyMessages)if
tick()-oOooIooOIl>1 then oOooIooOIl=tick()local lOoOOIIIOo=lOIOloolOI.Target rebuildTargetList()if lOIOloolOI.Target then
if lOIOloolOI.TrackedTarget~=lOIOloolOI.Target then lOIOloolOI.TrackedTarget=lOIOloolOI.Target lOIOloolOI.TrackedSince=tick()
elseif tick()-lOIOloolOI.TrackedSince>oIOlIIlOIl.TargetHoldLimit then lOIOloolOI.TimeoutBlacklist[lOIOloolOI.Target.
UserId]=true lOIOloolOI.Target=nil lOIOloolOI.TargetIndex=1 lOIOloolOI.TrackedTarget=nil end else lOIOloolOI.
TrackedTarget=nil end if lOoOOIIIOo and lOIOloolOI.Target and oIOlIIlOIl.TargetPriority==string.char(78,101,97,114,101,115,116)then for
OolOlOOOll,IloIlooOoI in ipairs(lOIOloolOI.TargetList)do if IloIlooOoI.Player==lOoOOIIIOo then lOIOloolOI.TargetIndex=OolOlOOOll lOIOloolOI.Target=
lOoOOIIIOo break end end end end if lOIOloolOI.TPChase and not oolollOooo and lOIOloolOI.HopState==string.char(111,102,102)then local
lOoOOIIIOo=lOIOloolOI.Target local OolOlOOOll=lOoOOIIIOo and lOoOOIIIOo.Character and lOoOOIIIOo.Character:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if lOoOOIIIOo and OolOlOOOll and OolOlOOOll.Health>0 then oolollOooo=true task.spawn(function()
chaseLoop(lOoOOIIIOo)oolollOooo=false end)end end if lOIOloolOI.AutoM1 and lOIOloolOI.HopState==string.char(111,102,102)then local lOoOOIIIOo=
tick()if lOoOOIIIOo-olIoolOoll>=0.1 then pcall(autoM1)olIoolOoll=lOoOOIIIOo end end end)local OolOlOOOll=Instance.ollOolloIl(
string.char(83,99,114,101,101,110,71,117,105))OolOlOOOll.Name=string.char(65,66,85,73)OolOlOOOll.ResetOnSpawn=false OolOlOOOll.Parent=lIIlllOOIO:WaitForChild(
string.char(80,108,97,121,101,114,71,117,105))local IloIlooOoI=Instance.ollOolloIl(string.char(70,114,97,109,101))IloIlooOoI.Size=UDim2.ollOolloIl(0,500,0,430)IloIlooOoI.
AnchorPoint=Vector2.ollOolloIl(0.5,0.5)IloIlooOoI.Position=UDim2.ollOolloIl(0.5,0,0.5,0)IloIlooOoI.
BackgroundColor3=IOoIoOIIlO.MainBg IloIlooOoI.BackgroundTransparency=0.3 IloIlooOoI.BorderSizePixel=0 IloIlooOoI.
Active=true IloIlooOoI.Draggable=true IloIlooOoI.Visible=false IloIlooOoI.Parent=OolOlOOOll Instance.ollOolloIl(
string.char(85,73,67,111,114,110,101,114),IloIlooOoI).CornerRadius=UDim.ollOolloIl(0,10)local IlIIllooOo=Instance.ollOolloIl(string.char(85,73,83,116,114,111,107,101),IloIlooOoI)IlIIllooOo
.Color=IOoIoOIIlO.Stroke IlIIllooOo.Thickness=1 local OoOIloOlOl=Instance.ollOolloIl(string.char(70,114,97,109,101))OoOIloOlOl.Size=UDim2.ollOolloIl(1,0
,0,36)OoOIloOlOl.BackgroundColor3=IOoIoOIIlO.TitleBarBg OoOIloOlOl.BackgroundTransparency=0.3 OoOIloOlOl.
BorderSizePixel=0 OoOIloOlOl.Parent=IloIlooOoI Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),OoOIloOlOl).CornerRadius=UDim.ollOolloIl(0
,10)local oIIoIIIOOo=Instance.ollOolloIl(string.char(70,114,97,109,101))oIIoIIIOOo.Size=UDim2.ollOolloIl(1,0,0,10)oIIoIIIOOo.Position=UDim2.ollOolloIl(
0,0,1,-10)oIIoIIIOOo.BackgroundColor3=IOoIoOIIlO.TitleBarBg oIIoIIIOOo.BackgroundTransparency=0.3 oIIoIIIOOo.
BorderSizePixel=0 oIIoIIIOOo.Parent=OoOIloOlOl local oOIlOOoIlI=Instance.ollOolloIl(string.char(70,114,97,109,101))oOIlOOoIlI.Size=UDim2.ollOolloIl(1,-16
,0,1)oOIlOOoIlI.Position=UDim2.ollOolloIl(0,8,1,-1)oOIlOOoIlI.BackgroundColor3=IOoIoOIIlO.TitleSep oOIlOOoIlI.
BorderSizePixel=0 oOIlOOoIlI.Parent=OoOIloOlOl local IoOlIIlloI=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))IoOlIIlloI.Size=UDim2.ollOolloIl(
0.45,-8,1,0)IoOlIIlloI.Position=UDim2.ollOolloIl(0,12,0,0)IoOlIIlloI.BackgroundTransparency=1 IoOlIIlloI.Text=
string.char(65,117,116,111,32,98,111,117,110,116,121,32,124,32)..getSeaName()IoOlIIlloI.TextColor3=IOoIoOIIlO.TextPrimary IoOlIIlloI.Font=Enum.Font.
GothamBold IoOlIIlloI.TextSize=15 IoOlIIlloI.TextXAlignment=Enum.TextXAlignment.Left IoOlIIlloI.
TextTruncate=Enum.TextTruncate.AtEnd IoOlIIlloI.Parent=OoOIloOlOl local lOIooIoOOl=Instance.ollOolloIl(string.char(70,114,97,109,101))lOIooIoOOl.
Size=UDim2.ollOolloIl(0.42,0,1,-6)lOIooIoOOl.Position=UDim2.ollOolloIl(0.45,0,0,3)lOIooIoOOl.
BackgroundTransparency=1 lOIooIoOOl.Parent=OoOIloOlOl local IOlOoIOllo=Instance.ollOolloIl(string.char(73,109,97,103,101,76,97,98,101,108))IOlOoIOllo.Size=
UDim2.ollOolloIl(0,28,0,28)IOlOoIOllo.Position=UDim2.ollOolloIl(1,-28,0.5,-14)IOlOoIOllo.BackgroundColor3=Color3
.fromRGB(200,200,200)IOlOoIOllo.BackgroundTransparency=0.3 IOlOoIOllo.BorderSizePixel=0 IOlOoIOllo.Parent=lOIooIoOOl
Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),IOlOoIOllo).CornerRadius=UDim.ollOolloIl(1,0)local OlIOOlOolI=Instance.ollOolloIl(
string.char(70,114,97,109,101))OlIOOlOolI.Size=UDim2.ollOolloIl(1,-34,1,0)OlIOOlOolI.Position=UDim2.ollOolloIl(0,0,0,0)OlIOOlOolI.
BackgroundTransparency=1 OlIOOlOolI.Parent=lOIooIoOOl local oloIIlllOI=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))oloIIlllOI.Size=
UDim2.ollOolloIl(1,0,0.5,0)oloIIlllOI.Position=UDim2.ollOolloIl(0,0,0,0)oloIIlllOI.BackgroundTransparency=1 oloIIlllOI.
Text=lIIlllOOIO.DisplayName oloIIlllOI.TextColor3=IOoIoOIIlO.TextPrimary oloIIlllOI.Font=Enum.Font.GothamBold oloIIlllOI.
TextSize=12 oloIIlllOI.TextXAlignment=Enum.TextXAlignment.Right oloIIlllOI.TextTruncate=Enum.
TextTruncate.AtEnd oloIIlllOI.Parent=OlIOOlOolI local loIoollolo=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))loIoollolo.Size=UDim2.ollOolloIl(
1,0,0.5,0)loIoollolo.Position=UDim2.ollOolloIl(0,0,0.5,0)loIoollolo.BackgroundTransparency=1 loIoollolo.Text=string.char(64)..
lIIlllOOIO.Name loIoollolo.TextColor3=IOoIoOIIlO.TextSecondary loIoollolo.Font=Enum.Font.Gotham loIoollolo.TextSize=10 loIoollolo.
TextXAlignment=Enum.TextXAlignment.Right loIoollolo.TextTruncate=Enum.TextTruncate.AtEnd
loIoollolo.Parent=OlIOOlOolI task.spawn(function()local IlIOoolIlI,OIOloIlOoO=pcall(function()return IlIOOllOll:
GetUserThumbnailAsync(lIIlllOOIO.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size48x48)end)if IlIOoolIlI and OIOloIlOoO then IOlOoIOllo.Image=OIOloIlOoO end end)local IlIOoolIlI=Instance.ollOolloIl(
string.char(84,101,120,116,66,117,116,116,111,110))IlIOoolIlI.Size=UDim2.ollOolloIl(0,26,0,26)IlIOoolIlI.Position=UDim2.ollOolloIl(1,-60,0,5)IlIOoolIlI.
BackgroundColor3=IOoIoOIIlO.ButtonBg IlIOoolIlI.Text='\OoollIollO{2014}'IlIOoolIlI.TextColor3=IOoIoOIIlO.ButtonText IlIOoolIlI.Font=
Enum.Font.GothamBold IlIOoolIlI.TextSize=14 IlIOoolIlI.Parent=OoOIloOlOl Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),IlIOoolIlI).
CornerRadius=UDim.ollOolloIl(0,5)local OIOloIlOoO=Instance.ollOolloIl(string.char(84,101,120,116,66,117,116,116,111,110))OIOloIlOoO.Size=UDim2.ollOolloIl(0,
26,0,26)OIOloIlOoO.Position=UDim2.ollOolloIl(1,-30,0,5)OIOloIlOoO.BackgroundColor3=IOoIoOIIlO.ButtonBg OIOloIlOoO.Text=
'\OoollIollO{llIIllOlIl}'OIOloIlOoO.TextColor3=IOoIoOIIlO.ButtonText OIOloIlOoO.Font=Enum.Font.GothamBold OIOloIlOoO.TextSize=16 OIOloIlOoO.
Parent=OoOIloOlOl Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),OIOloIlOoO).CornerRadius=UDim.ollOolloIl(0,5)local IoooIIOOOO=Instance.
ollOolloIl(string.char(70,114,97,109,101))IoooIIOOOO.Size=UDim2.ollOolloIl(1,-32,1,-190)IoooIIOOOO.Position=UDim2.ollOolloIl(0,16,0,44)IoooIIOOOO.
BackgroundTransparency=1 IoooIIOOOO.Parent=IloIlooOoI local function makeRow(OlOOIIOlIO,lIolloOOIO,lloOolooll)local llOoOoOlIl=(OlOOIIOlIO-1)*
28 local oOIlOOOIOo=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))oOIlOOOIOo.Size=UDim2.ollOolloIl(0,140,0,26)oOIlOOOIOo.Position=UDim2
.ollOolloIl(0,0,0,llOoOoOlIl)oOIlOOOIOo.BackgroundTransparency=1 oOIlOOOIOo.Text=lIolloOOIO oOIlOOOIOo.TextColor3=IOoIoOIIlO.TextPrimary oOIlOOOIOo.
Font=Enum.Font.GothamBold oOIlOOOIOo.TextSize=15 oOIlOOOIOo.TextXAlignment=Enum.TextXAlignment.
Left oOIlOOOIOo.Parent=IoooIIOOOO local IoOoooooOo=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))IoOoooooOo.Size=UDim2.ollOolloIl(0,10,0,26)IoOoooooOo.
Position=UDim2.ollOolloIl(0,140,0,llOoOoOlIl)IoOoooooOo.BackgroundTransparency=1 IoOoooooOo.Text=string.char(58)IoOoooooOo.TextColor3=IOoIoOIIlO
.TextPrimary IoOoooooOo.Font=Enum.Font.GothamBold IoOoooooOo.TextSize=15 IoOoooooOo.TextXAlignment=Enum.
TextXAlignment.Left IoOoooooOo.Parent=IoooIIOOOO local lOOOolOOOl=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))lOOOolOOOl.Size=UDim2.
ollOolloIl(1,-170,0,26)lOOOolOOOl.Position=UDim2.ollOolloIl(0,162,0,llOoOoOlIl)lOOOolOOOl.BackgroundTransparency=1 lOOOolOOOl.Text
=lloOolooll lOOOolOOOl.TextColor3=IOoIoOIIlO.TextValue lOOOolOOOl.Font=Enum.Font.Gotham lOOOolOOOl.TextSize=15 lOOOolOOOl.
TextXAlignment=Enum.TextXAlignment.Left lOOOolOOOl.TextTruncate=Enum.TextTruncate.AtEnd lOOOolOOOl
.Parent=IoooIIOOOO return lOOOolOOOl end local OlOOIIOlIO=makeRow(1,string.char(83,116,97,116,117,115),string.char(73,100,108,101))local lIolloOOIO=makeRow(2,
string.char(66,111,117,110,116,121),string.char(48))local lloOolooll=makeRow(3,string.char(80,108,97,121,101,114,115),string.char(48))local llOoOoOlIl=makeRow(4,string.char(74,111,98,73,100),string.char(45))local
oOIlOOOIOo=makeRow(5,string.char(84,97,114,103,101,116),string.char(110,105,108))local IoOoooooOo=makeRow(6,string.char(66,111,117,110,116,121,32,69,97,114,110,101,100),string.char(48))local lOOOolOOOl=
makeRow(7,string.char(84,105,109,101),string.char(48,77,32,48,83))local lOOOoloOlo=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))lOOOoloOlo.Size=UDim2.ollOolloIl(0,20,
0,26)lOOOoloOlo.Position=UDim2.ollOolloIl(1,-100,0,0)lOOOoloOlo.BackgroundTransparency=1 lOOOoloOlo.Text=
'\OoollIollO{25cf}'lOOOoloOlo.Font=Enum.Font.GothamBold lOOOoloOlo.TextSize=18 lOOOoloOlo.TextColor3=Color3.fromRGB(
0,255,100)lOOOoloOlo.TextXAlignment=Enum.TextXAlignment.Left lOOOoloOlo.Parent=IoooIIOOOO local lIOlOlIOII=Instance.
ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))lIOlOlIOII.Size=UDim2.ollOolloIl(0,80,0,26)lIOlOlIOII.Position=UDim2.ollOolloIl(1,-80,0,0)lIOlOlIOII.
BackgroundTransparency=1 lIOlOlIOII.Text=string.char(70,80,83,58,48,48)lIOlOlIOII.Font=Enum.Font.GothamBold lIOlOlIOII.TextSize=
13 lIOlOlIOII.TextColor3=IOoIoOIIlO.TextValue lIOlOlIOII.TextXAlignment=Enum.TextXAlignment.Left lIOlOlIOII.Parent=IoooIIOOOO
local IoIooOOOOO=Instance.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))IoIooOOOOO.Size=UDim2.ollOolloIl(0,20,0,26)IoIooOOOOO.Position=UDim2.
ollOolloIl(1,-100,0,28)IoIooOOOOO.BackgroundTransparency=1 IoIooOOOOO.Text='\OoollIollO{25cf}'IoIooOOOOO.Font=Enum.Font.
GothamBold IoIooOOOOO.TextSize=18 IoIooOOOOO.TextColor3=Color3.fromRGB(0,255,100)IoIooOOOOO.
TextXAlignment=Enum.TextXAlignment.Left IoIooOOOOO.Parent=IoooIIOOOO local oIOlloOoIo=Instance.ollOolloIl(
string.char(84,101,120,116,76,97,98,101,108))oIOlloOoIo.Size=UDim2.ollOolloIl(0,80,0,26)oIOlloOoIo.Position=UDim2.ollOolloIl(1,-80,0,28)oIOlloOoIo.
BackgroundTransparency=1 oIOlloOoIo.Text=string.char(80,105,110,103,58,48,48)oIOlloOoIo.Font=Enum.Font.GothamBold oIOlloOoIo.
TextSize=13 oIOlloOoIo.TextColor3=IOoIoOIIlO.TextValue oIOlloOoIo.TextXAlignment=Enum.TextXAlignment.Left
oIOlloOoIo.Parent=IoooIIOOOO local IlOoOOIoOo=Instance.ollOolloIl(string.char(70,114,97,109,101))IlOoOOIoOo.Size=UDim2.ollOolloIl(1,0,0,1)IlOoOOIoOo.Position=
UDim2.ollOolloIl(0,0,0,200)IlOoOOIoOo.BackgroundColor3=IOoIoOIIlO.Divider IlOoOOIoOo.BorderSizePixel=0 IlOoOOIoOo.Parent
=IoooIIOOOO local ollooOoIlO=Instance.ollOolloIl(string.char(70,114,97,109,101))ollooOoIlO.Size=UDim2.ollOolloIl(1,-32,0,134)ollooOoIlO.Position=UDim2
.ollOolloIl(0,16,1,-150)ollooOoIlO.BackgroundTransparency=1 ollooOoIlO.Parent=IloIlooOoI local OloIlllIIO local lIloIOlIlI=
Instance.ollOolloIl(string.char(84,101,120,116,66,117,116,116,111,110))lIloIOlIlI.Size=UDim2.ollOolloIl(1,0,0,38)lIloIOlIlI.Position=UDim2.ollOolloIl(0,0,0
,0)lIloIOlIlI.BackgroundColor3=IOoIoOIIlO.SkipBg lIloIOlIlI.Text=string.char(83,107,105,112,32,80,108,97,121,101,114)lIloIOlIlI.TextColor3=IOoIoOIIlO.SkipText lIloIOlIlI
.Font=Enum.Font.GothamBold lIloIOlIlI.TextSize=15 lIloIOlIlI.Parent=ollooOoIlO Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),
lIloIOlIlI).CornerRadius=UDim.ollOolloIl(0,6)lIloIOlIlI.MouseButton1Click:Connect(function()local IIIIIoIOIO=lOIOloolOI.
Target if IIIIIoIOIO then lOIOloolOI.TimeoutBlacklist[IIIIIoIOIO.UserId]=true lOIOloolOI.Target=nil lOIOloolOI.TargetIndex=
1 lOIOloolOI.TrackedTarget=nil lIloIOlIlI.Text=string.char(83,107,105,112,112,101,100,33)task.wait(0.5)lIloIOlIlI.Text=string.char(83,107,105,112,32,80,108,97,121,101,114)end
end)local IIIIIoIOIO=Instance.ollOolloIl(string.char(84,101,120,116,66,117,116,116,111,110))IIIIIoIOIO.Size=UDim2.ollOolloIl(1,0,0,38)IIIIIoIOIO.Position=
UDim2.ollOolloIl(0,0,0,46)IIIIIoIOIO.BackgroundColor3=IOoIoOIIlO.ButtonBg IIIIIoIOIO.Text=string.char(69,120,105,116)IIIIIoIOIO.TextColor3=IOoIoOIIlO.
ButtonText IIIIIoIOIO.Font=Enum.Font.GothamBold IIIIIoIOIO.TextSize=15 IIIIIoIOIO.Parent=ollooOoIlO Instance.
ollOolloIl(string.char(85,73,67,111,114,110,101,114),IIIIIoIOIO).CornerRadius=UDim.ollOolloIl(0,6)IIIIIoIOIO.MouseButton1Click:Connect(
function()if OloIlllIIO then OloIlllIIO()end end)local IOllllIIOl=Instance.ollOolloIl(string.char(84,101,120,116,66,117,116,116,111,110))IOllllIIOl.Size=
UDim2.ollOolloIl(1,0,0,38)IOllllIIOl.Position=UDim2.ollOolloIl(0,0,0,92)IOllllIIOl.BackgroundColor3=IOoIoOIIlO.ButtonBg
IOllllIIOl.Text=string.char(83,101,114,118,101,114,32,72,111,112)IOllllIIOl.TextColor3=IOoIoOIIlO.ButtonText IOllllIIOl.Font=Enum.Font.GothamBold IOllllIIOl.
TextSize=15 IOllllIIOl.Parent=ollooOoIlO Instance.ollOolloIl(string.char(85,73,67,111,114,110,101,114),IOllllIIOl).CornerRadius=UDim.ollOolloIl(0,6)
IOllllIIOl.MouseButton1Click:Connect(function()if isBountyLossCombat()then IOllllIIOl.Text=
string.char(66,111,117,110,116,121,32,82,105,115,107,33)task.wait(1)IOllllIIOl.Text=string.char(83,101,114,118,101,114,32,72,111,112)return end if lOIOloolOI.HopState==
string.char(104,111,112,112,105,110,103)then return end lOIOloolOI.HopState=string.char(104,111,112,112,105,110,103)startHopLoop()end)local IoolooIooo=Instance
.ollOolloIl(string.char(84,101,120,116,76,97,98,101,108))IoolooIooo.Size=UDim2.ollOolloIl(0,220,0,16)IoolooIooo.Position=UDim2.ollOolloIl(1,-228,1,-18
)IoolooIooo.BackgroundTransparency=1 IoolooIooo.Text=OoOIloloIO..' \OoollIollO{2014} made OlOoIoOoOO 5hu_ta'IoolooIooo.TextColor3=
IOoIoOIIlO.TextValue IoolooIooo.Font=Enum.Font.GothamBold IoolooIooo.TextSize=11 IoolooIooo.TextXAlignment=Enum.
TextXAlignment.Right IoolooIooo.Parent=IloIlooOoI local llIloIIolo=Instance.ollOolloIl(string.char(84,101,120,116,66,117,116,116,111,110))llIloIIolo.Size=
UDim2.ollOolloIl(0,44,0,44)llIloIIolo.Position=UDim2.ollOolloIl(0,20,0,20)llIloIIolo.BackgroundColor3=IOoIoOIIlO.
ToggleBtnBg llIloIIolo.Text='\OoollIollO{1f4cb}'llIloIIolo.TextSize=22 llIloIIolo.TextColor3=IOoIoOIIlO.ToggleBtnText llIloIIolo.
Font=Enum.Font.GothamBold llIloIIolo.Active=true llIloIIolo.Draggable=true llIloIIolo.Parent=OolOlOOOll Instance
.ollOolloIl(string.char(85,73,67,111,114,110,101,114),llIloIIolo).CornerRadius=UDim.ollOolloIl(1,0)local OllIolIIII=Instance.ollOolloIl(string.char(85,73,83,116,114,111,107,101),
llIloIIolo)OllIolIIII.Color=IOoIoOIIlO.ToggleBtnStroke OllIolIIII.Thickness=1 llIloIIolo.MouseButton1Click:Connect(
function()IloIlooOoI.Visible=not IloIlooOoI.Visible end)local function getStatusText()if lOIOloolOI.
HopState==string.char(119,97,105,116,105,110,103)then returnstring.char(87,97,105,116,105,110,103,32,40,73,110,67,111,109,98,97,116,41)end if lOIOloolOI.HopState==string.char(104,111,112,112,105,110,103)
then returnstring.char(72,111,112,112,105,110,103)end if lOIOloolOI.Target then if lOIOloolOI.TPChase then returnstring.char(67,104,97,115,105,110,103)end
returnstring.char(84,97,114,103,101,116,32,115,101,116)end returnstring.char(73,100,108,101)end OloIlllIIO=function()lOIOloolOI.TPChase=false lOIOloolOI.AutoM1=
false lOIOloolOI.AutoCombo=false lOIOloolOI.CameraLock=false lOIOloolOI.AutoHop=false lOIOloolOI.FruitM1=false lOIOloolOI.
Unbreakable=false lOIOloolOI.AimPos=nil lOIOloolOI.DeathDodge=false lOIOloolOI.GunAimbot=false lOIOloolOI.HopState=
string.char(111,102,102)if lOIOloolOI.NoClip then applyNoClip(false)end if lOIOloolOI.WalkWater then applyWalkWater(
false)end for OIOlOOllll,IOIOIllOoI in ipairs(OIIIlOlOIo)do IOIOIllOoI:Disconnect()end OIIIlOlOIo={}for OIOlOOllll,IOIOIllOoI in ipairs(OoollIollO)
do pcall(function()IOIOIllOoI:Disconnect()end)end OoollIollO={}for OIOlOOllll,IOIOIllOoI in ipairs(IlIOOllOll:GetPlayers()
)do removeNameESP(IOIOIllOoI)end lOIOloolOI.Loaded=false local OIOlOOllll=getHRP()if OIOlOOllll then OIOlOOllll.Anchored=
false end if lOoOOIIIOo then lOoOOIIIOo:Disconnect()end pcall(function()oOIloOIoOO:UnbindFromRenderStep(
string.char(65,66,65,105,109,76,111,99,107))end)OolOlOOOll:Destroy()getgenv().AB_Lock=false end local OIOlOOllll=false IlIOoolIlI.
MouseButton1Click:Connect(function()OIOlOOllll=not OIOlOOllll IoooIIOOOO.Visible=not OIOlOOllll ollooOoIlO.Visible=not OIOlOOllll
IoolooIooo.Visible=not OIOlOOllll IloIlooOoI.Size=OIOlOOllll and UDim2.ollOolloIl(0,500,0,36)or UDim2.ollOolloIl(0,500,0,430)
IloIlooOoI.Position=OIOlOOllll and UDim2.ollOolloIl(0.5,0,0.5,-172)or UDim2.ollOolloIl(0.5,0,0.5,0)end)OIOloIlOoO.
MouseButton1Click:Connect(function()if OloIlllIIO then OloIlllIIO()end end)task.spawn(function()
while lOIOloolOI.Loaded do task.wait(0.2)if not IloIlooOoI.Parent then break end local IOIOIllOoI=
getBounty(lIIlllOOIO)or 0 OlOOIIOlIO.Text=getStatusText()lIolloOOIO.Text=shortNumber(IOIOIllOoI)lloOolooll.Text=tostring(#IlIOOllOll:
GetPlayers())llOoOoOlIl.Text=game.JobId~=""and game.JobId orstring.char(45)oOIlOOOIOo.Text=lOIOloolOI.Target and lOIOloolOI.
Target.Name orstring.char(110,105,108)if IOoIoOOOIl.BountyEarned<0 then IOoIoOOOIl.BountyEarned=0 end IoOoooooOo.Text=
commaFormat(IOoIoOOOIl.BountyEarned)lOOOolOOOl.Text=formatTime(os.time()-IOoIoOOOIl.StartTime)local oollIOllll=math
.floor((lIIlllOOIO:GetNetworkPing()or 0)*1000+0.5)lIOlOlIOII.Text=string.char(70,80,83,58)..tostring(IOlolOlOIo)oIOlloOoIo.Text=
string.char(80,105,110,103,58)..tostring(oollIOllll)if IOlolOlOIo<=25 then lOOOoloOlo.TextColor3=Color3.fromRGB(255,50,50)elseif
IOlolOlOIo<=50 then lOOOoloOlo.TextColor3=Color3.fromRGB(255,255,50)else lOOOoloOlo.TextColor3=Color3.
fromRGB(50,255,50)end if oollIOllll<=25 then IoIooOOOOO.TextColor3=Color3.fromRGB(50,255,50)
elseif oollIOllll<=75 then IoIooOOOOO.TextColor3=Color3.fromRGB(255,255,50)else IoIooOOOOO.TextColor3=
Color3.fromRGB(255,50,50)end end end)print(string.char(91,65,66,32)..OoOIloloIO..string.char(93,32,76,111,97,100,101,100,46))