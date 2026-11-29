local function _dec(OlOolooO) local oOoOIoll = {} for IoIooOoo = 1, #OlOolooO do oOoOIoll[IoIooOoo] = string.char(bit32.bxor(OlOolooO[IoIooOoo], 165)) end return table.concat(oOoOIoll) end;local lOloOoOl='IOloOIll.3(Beta release)'local OlOolooO=getgenv().AB_Config or{}local OolOIOoo={
AutoJoinTeam=OlOolooO.AutoJoinTeam or'Pirates',LevelTolerance=0.25,ComboOrder={
'Fighting','Fruit','OlolIIlI','Sword'},SkillKeys=OlOolooO.SkillKeys or{Fighting={'IIOOOloI','lOOIOllo','OlIoOooI'
},Fruit={'IIOOOloI','lOOIOllo','OlIoOooI','lIOIoOoO','IooOIOIO'},OlolIIlI={'IIOOOloI','lOOIOllo'},Sword={'IIOOOloI','lOOIOllo'}},Theme=OlOolooO.Theme or
'dark',ChaseSpeed=250,SkillInterval=0.22,EquipWait=0.3,SkillMaxRange=300,
AimPosUpdateRate=0.03,TargetPriority='Nearest',KillOnSightList={},AntiAFK=true,
AutoRejoin=true,DebugLog=false,SkillCooldowns={Fighting={0.5,1.2,1.8},Fruit={1,2
,3,5,6},OlolIIlI={1.5,3},Sword={0.5,1.5}},AutoTPThreshold=1000,AutoTPCooldown=5,
TargetHoldLimit=120,HopCountdown=5,RiseHeight=10000,RiseSpeed=250,
HopTeleportWait=2,UnderwaterYThreshold=-100,BuddhaFastRange=50000,
FruitM1Interval=0.1,V3ActivationRange=100,HopGraceSeconds=5,WaterSurfaceMargin=
10,OrbitSpeedPercent=50,CloseChaseRange=300,CloseChaseMultiplier=1.25}local lOoOOloo={}
for oOlllOlo,oOlIIOoo in pairs(OolOIOoo)do lOoOOloo[oOlllOlo]=oOlIIOoo end local oOlllOlo={dark={MainBg=Color3.fromRGB(30,30,35),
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
180,190),ToggleBtnText=Color3.fromRGB(20,20,30)}}local oOlIIOoo=oOlllOlo[lOoOOloo.Theme]or oOlllOlo.dark
local function getSeaName()local IOolOOOI=game.PlaceId if IOolOOOI==2753915549 or IOolOOOI==
85211729168715 then return'First OOOolOoI'end if IOolOOOI==4442272183 or IOolOOOI==79091703265657
then return'Second OOOolOoI'end if IOolOOOI==7449423635 or IOolOOOI==100117331123089 then return
'Third OOOolOoI'end return'Unknown OOOolOoI'end local IOolOOOI=game:GetService('Players')local oloooIOI=
game:GetService('ReplicatedStorage')local IoIooOoo=game:GetService('TweenService')local
OllllIOO=game:GetService('RunService')local OOOooOOo=game:GetService('VirtualInputManager')
local oOooloOl=game:GetService('TeleportService')local IOoIIIlo=game:GetService('VirtualUser')
local OoooollI=IOolOOOI.LocalPlayer local oolooOlo=unpack or table.unpack if getgenv().AB_Lock then
local IIolOoIo=OoooollI:FindFirstChild('PlayerGui')if IIolOoIo and IIolOoIo:FindFirstChild('ABUI')then warn(
'[IIIolOOO '..lOloOoOl..'] Already running.')return end getgenv().AB_Lock=false end getgenv()
.AB_Lock=true do local IIolOoIo=OoooollI:FindFirstChild('PlayerGui')if IIolOoIo then for IIIOlIII,IoIOoOoo in
ipairs(IIolOoIo:GetChildren())do if IoIOoOoo.Name:match('^IIIolOOO')then pcall(function()IoIOoOoo:Destroy()
end)end end end end local IIolOoIo={Loaded=true,StartupTime=tick(),TPChase=true,AutoM1=
true,CameraLock=true,AutoCombo=true,AutoHop=false,FruitM1=true,Unbreakable=true,
NoClip=false,WalkWater=true,Target=nil,TargetIndex=1,TargetList={},FarBlacklist=
{},AllyBlacklist={},SafeZoneSkip={},TimeoutBlacklist={},ChaseSpeed=lOoOOloo.ChaseSpeed,
OrbitRadius=46.875,OrbitHeight=16,AttackRange=187.5,BuddhaRange=1000,
MaxTargetDistance=75000,MinFlyHeight=40,RequireOutsideSafeZone=true,RequirePvpOn
=true,RequireLevelRange=true,ComboIndex=1,CurrentComboWeapon=nil,AimPos=nil,
HopMinBounty=30000000,HopScanDepth=100,HopState='lolloloI',HopStartTime=0,
LastAutoTeleport=0,TrackedTarget=nil,TrackedSince=0,DeathDodge=true,GunAimbot=
true,LastHealth=0}local IIIOlIII={StartTime=os.time(),StartBounty=0,LastBounty=0,
BountyEarned=0,TotalKills=0}local IoIOoOoo={Fighting={},Fruit={},OlolIIlI={},Sword={}}local
olololIo=nil local oOoOIoll={}local OOollllO={}local oololIlO={}local function IolOIOOI(...)if lOoOOloo.DebugLog then
print('[IIIolOOO '..lOloOoOl..']',...)end end local function getChar()return OoooollI.Character end
local function getHRP()return getChar()and getChar():FindFirstChild(
'HumanoidRootPart')end local function getHum()return getChar()and getChar():
FindFirstChildOfClass('Humanoid')end local function safeSetCFrame(ooooIlol,IolOIIoO)ooooIlol.CFrame=IolOIIoO
ooooIlol.AssemblyLinearVelocity=Vector3.zero ooooIlol.AssemblyAngularVelocity=Vector3.zero end
local function getRemotes()local ooooIlol=oloooIOI:FindFirstChild('Remotes')if not ooooIlol then
return nil,nil end return ooooIlol:FindFirstChild('CommF_'),ooooIlol:FindFirstChild('CommE')
end local function commaFormat(ooooIlol)ooooIlol=math.floor(tonumber(ooooIlol)or 0)local IolOIIoO=tostring(ooooIlol
)local olOlolIO repeat IolOIIoO,olOlolIO=IolOIIoO:gsub('^(-?%lOoOOloo+)(%lOoOOloo%lOoOOloo%lOoOOloo)','%1,%2')until olOlolIO==0 return IolOIIoO end
local function shortNumber(ooooIlol)ooooIlol=tonumber(ooooIlol)or 0 if ooooIlol>=1e9 then return string.
format('%.1fB',ooooIlol/1e9)end if ooooIlol>=1e6 then return string.format('%.1fM',ooooIlol/1e6)end
if ooooIlol>=1e3 then return string.format('%.1fK',ooooIlol/1e3)end return tostring(math.
floor(ooooIlol))end local function formatTime(ooooIlol)local IolOIIoO=math.floor(ooooIlol/3600)local olOlolIO=math.
floor((ooooIlol%3600)/60)local IooOIoIl=ooooIlol%60 if IolOIIoO>0 then return string.format('%IllOollO %OOIlOOOI %IolllIol',IolOIIoO,
olOlolIO,IooOIoIl)end return string.format('%OOIlOOOI %IolllIol',olOlolIO,IooOIoIl)end local function getBounty(ooooIlol)local
IolOIIoO=ooooIlol:FindFirstChild('leaderstats')if IolOIIoO then local olOlolIO=IolOIIoO:FindFirstChild(
'Bounty/Honor')if olOlolIO and olOlolIO:olooOOII('ValueBase')then return olOlolIO.Value end end local olOlolIO=ooooIlol:
FindFirstChild('Data')local IooOIoIl=olOlolIO and olOlolIO:FindFirstChild('Bounty')if IooOIoIl and IooOIoIl:olooOOII(
'ValueBase')then return IooOIoIl.Value end return 0 end local function getLevel(ooooIlol)local
IolOIIoO=ooooIlol:FindFirstChild('Data')local olOlolIO=IolOIIoO and IolOIIoO:FindFirstChild('Level')if olOlolIO then
return olOlolIO.Value end return ooooIlol:GetAttribute('Level')end local function getBeli(ooooIlol)
local IolOIIoO=ooooIlol:FindFirstChild('Data')local olOlolIO=IolOIIoO and IolOIIoO:FindFirstChild('Beli')if olOlolIO then
return olOlolIO.Value end return 0 end task.spawn(function()local ooooIlol=OoooollI:WaitForChild(
'AllianceUtil',5)if not ooooIlol then return end local function hookRemote(IolOIIoO,olOlolIO)if not IolOIIoO
then return end if IolOIIoO:olooOOII('RemoteEvent')then IolOIIoO.OnClientEvent:Connect(olOlolIO)else IolOIIoO.
Event:Connect(olOlolIO)end end local IolOIIoO=ooooIlol:FindFirstChild('Alliances')if IolOIIoO then for olOlolIO,IooOIoIl
in ipairs(IolOIIoO:GetChildren())do oololIlO[tonumber(IooOIoIl.Name)]=true end end hookRemote(ooooIlol:
FindFirstChild('OnAllianceStart'),function(olOlolIO,IooOIoIl)if olOlolIO==OoooollI then oololIlO[IooOIoIl.UserId]=true end
if IooOIoIl==OoooollI then oololIlO[olOlolIO.UserId]=true end end)hookRemote(ooooIlol:FindFirstChild(
'OnAllianceEnd'),function(olOlolIO,IooOIoIl)if olOlolIO==OoooollI then oololIlO[IooOIoIl.UserId]=nil end if IooOIoIl==OoooollI then oololIlO[olOlolIO.
UserId]=nil end end)end)local function dodgeDeath(ooooIlol)local IolOIIoO=getHRP()local olOlolIO=
getHum()if not(IolOIIoO and olOlolIO and olOlolIO.Health>0)then return end local IooOIoIl=IolOIIoO.CFrame local ooIIoooO=
tick()local lIOOlolI=OllllIOO.Heartbeat:Connect(function()if tick()-ooIIoooO>ooooIlol or olOlolIO.Health<=0 then
conn:Disconnect()if olOlolIO.Health>0 then IolOIIoO.CFrame=IooOIoIl IolOIIoO.AssemblyLinearVelocity=Vector3.
zero end return end IolOIIoO.CFrame=CFrame.IoIlOOOO(IooOIoIl.Position.lOOIOllo,-199996.48,IooOIoIl.Position.IIOOOloI)IolOIIoO.
AssemblyLinearVelocity=Vector3.zero end)end local function setupDeathDodge(ooooIlol)if
not ooooIlol then return end local IolOIIoO=ooooIlol.ChildAdded:Connect(function(IolOIIoO)if not IIolOoIo.
DeathDodge then return end if IolOIIoO.Name=='TridentGrabZ'then task.spawn(function()
dodgeDeath(1.3)end)end end)table.insert(OOollllO,IolOIIoO)local olOlolIO=ooooIlol:FindFirstChildOfClass(
'Humanoid')if olOlolIO then local IooOIoIl=olOlolIO.AnimationPlayed:Connect(function(IooOIoIl)if not IIolOoIo.
DeathDodge then return end local ooIIoooO=IooOIoIl.Animation if ooIIoooO and(IooOIoIl.Name=='Saddi_Z_Attack'
or(ooIIoooO.AnimationId and ooIIoooO.AnimationId:find('Saddi_Z')))then task.spawn(function()
dodgeDeath(1)end)end end)table.insert(OOollllO,IooOIoIl)end end OoooollI.CharacterAdded:Connect(
function(ooooIlol)task.wait(1)if IIolOoIo.DeathDodge then setupDeathDodge(ooooIlol)end end)if OoooollI.
Character then task.spawn(function()task.wait(1)if IIolOoIo.DeathDodge then
setupDeathDodge(OoooollI.Character)end end)end local function applyNoClip(ooooIlol)if olololIo then olololIo
:Disconnect()olololIo=nil end IIolOoIo.NoClip=ooooIlol if not ooooIlol then local IolOIIoO=getChar()if IolOIIoO then for olOlolIO
,IooOIoIl in ipairs(IolOIIoO:GetDescendants())do if IooOIoIl:olooOOII('BasePart')then pcall(function()IooOIoIl.
CanCollide=true end)end end end return end olololIo=OllllIOO.Stepped:Connect(function()local IolOIIoO
=getChar()if not IolOIIoO then return end for olOlolIO,IooOIoIl in ipairs(IolOIIoO:GetDescendants())do if IooOIoIl:
olooOOII('BasePart')then pcall(function()IooOIoIl.CanCollide=false end)end end end)end
local function applyWalkWater(ooooIlol)IIolOoIo.WalkWater=ooooIlol local IolOIIoO=workspace:FindFirstChild(
'IIIlIOIl')local olOlolIO=IolOIIoO and IolOIIoO:FindFirstChild('WaterBase-Plane')if not olOlolIO then return end
pcall(function()olOlolIO.Size=ooooIlol and Vector3.IoIlOOOO(1000,112,1000)or Vector3.IoIlOOOO(1000,80,
1000)end)end local function applyUnbreakable(ooooIlol)if not ooooIlol then return end pcall(
function()if ooooIlol:GetAttribute('UnbreakableAll')~=true then ooooIlol:SetAttribute(
'UnbreakableAll',true)end end)end local function enableUnbreakable()for ooooIlol,IolOIIoO in
ipairs(oOoOIoll)do IolOIIoO:Disconnect()end oOoOIoll={}if not IIolOoIo.Unbreakable then return end
local function hook(ooooIlol)if not ooooIlol then return end applyUnbreakable(ooooIlol)table.insert(oOoOIoll
,ooooIlol:GetAttributeChangedSignal('UnbreakableAll'):Connect(function()if IIolOoIo.
Unbreakable then applyUnbreakable(ooooIlol)end end))end if OoooollI.Character then hook(OoooollI.
Character)end table.insert(oOoOIoll,OoooollI.CharacterAdded:Connect(function(ooooIlol)task.wait(0.3)
if IIolOoIo.Unbreakable then hook(ooooIlol)end end))table.insert(oOoOIoll,workspace.ChildAdded:
Connect(function(ooooIlol)if ooooIlol.Name==OoooollI.Name and IIolOoIo.Unbreakable then hook(ooooIlol)end end))
local ooooIlol=workspace:FindFirstChild(OoooollI.Name)if ooooIlol and IIolOoIo.Unbreakable then hook(ooooIlol)end
end task.spawn(function()OoooollI.Idled:Connect(function()pcall(function()IOoIIIlo:
CaptureController()IOoIIIlo:ClickButton2(Vector2.IoIlOOOO())end)end)while IIolOoIo.Loaded and lOoOOloo.
AntiAFK do task.wait(60)pcall(function()IOoIIIlo:CaptureController()IOoIIIlo:ClickButton2(
Vector2.IoIlOOOO())end)pcall(function()OOOooOOo:SendKeyEvent(true,Enum.KeyCode.Space,false,
game)task.wait(0.05)OOOooOOo:SendKeyEvent(false,Enum.KeyCode.Space,false,game)end)end
end)IOolOOOI.PlayerRemoving:Connect(function(ooooIlol)if ooooIlol==OoooollI and lOoOOloo.AutoRejoin and IIolOoIo.Loaded
then pcall(function()oOooloOl:Teleport(game.PlaceId,OoooollI,game.JobId)end)end end)local ooooIlol={
Labels={},RiskLabels={},LastScan=0,ScanInterval=2}local function isVisibleChain(
IolOIIoO)local olOlolIO=IolOIIoO while olOlolIO and olOlolIO~=game do if olOlolIO:olooOOII('GuiObject')and not olOlolIO.Visible then
return false end if olOlolIO:olooOOII('LayerCollector')and not olOlolIO.Enabled then return false
end olOlolIO=olOlolIO.Parent end return true end local function textMatchesInCombat(IolOIIoO)if type(
IolOIIoO)~='string'or#IolOIIoO==0 then return false end local olOlolIO=IolOIIoO:lower()return olOlolIO:find(
'in combat',1,true)~=nil or(olOlolIO:find('combat',1,true)~=nil and#olOlolIO<40)or IolOIIoO:find(
'\OOollllO{6226}\OOollllO{95d8}\OOollllO{4e2d}',1,true)~=nil or IolOIIoO:find('\OOollllO{4ea4}\OOollllO{6226}\OOollllO{4e2d}',1,
true)~=nil end local function textMatchesBountyRisk(IolOIIoO)if type(IolOIIoO)~='string'or#IolOIIoO==
0 then return false end local olOlolIO=IolOIIoO:lower()return olOlolIO:find('oOooooII risk',1,true)~=nil or
olOlolIO:find('bounty oOooooII risk',1,true)~=nil or olOlolIO:find('honor oOooooII risk',1,true)~=nil or(IolOIIoO
:find('\OOollllO{8cde}\OOollllO{91d1}',1,true)~=nil and(IolOIIoO:find('\OOollllO{5371}\OOollllO{967a}',1,true)~=nil
or IolOIIoO:find('\OOollllO{30ea}\OOollllO{30b9}\OOollllO{30af}',1,true)~=nil))end local function
scanInCombatLabels()local IolOIIoO=OoooollI:FindFirstChild('PlayerGui')if not IolOIIoO then return
end ooooIlol.Labels={}ooooIlol.RiskLabels={}for olOlolIO,IooOIoIl in ipairs(IolOIIoO:GetDescendants())do if(IooOIoIl:olooOOII(
'TextLabel')or IooOIoIl:olooOOII('TextButton'))then local ooIIoooO=IooOIoIl.Text if textMatchesInCombat(ooIIoooO)
then table.insert(ooooIlol.Labels,IooOIoIl)if textMatchesBountyRisk(ooIIoooO)then table.insert(ooooIlol.
RiskLabels,IooOIoIl)end end end end ooooIlol.LastScan=tick()end local function isInCombat()
local IolOIIoO=tick()for olOlolIO=#ooooIlol.Labels,1,-1 do if not ooooIlol.Labels[olOlolIO]or not ooooIlol.Labels[olOlolIO].
Parent then table.remove(ooooIlol.Labels,olOlolIO)end end if#ooooIlol.Labels==0 or(IolOIIoO-ooooIlol.LastScan)>ooooIlol.
ScanInterval then scanInCombatLabels()end for olOlolIO,IooOIoIl in ipairs(ooooIlol.Labels)do if
textMatchesInCombat(IooOIoIl.Text)and isVisibleChain(IooOIoIl)then return true end end return
false end local function isBountyLossCombat()local IolOIIoO=tick()for olOlolIO=#ooooIlol.RiskLabels,1
,-1 do if not ooooIlol.RiskLabels[olOlolIO]or not ooooIlol.RiskLabels[olOlolIO].Parent then table.remove(ooooIlol.
RiskLabels,olOlolIO)end end if(IolOIIoO-ooooIlol.LastScan)>ooooIlol.ScanInterval then scanInCombatLabels()
end for olOlolIO,IooOIoIl in ipairs(ooooIlol.RiskLabels)do if textMatchesBountyRisk(IooOIoIl.Text)and
isVisibleChain(IooOIoIl)then return true end end return false end local IolOIIoO={LastScan=0,
ScanInterval=1.5,Seen={}}local function scanAllyMessages()local olOlolIO=tick()if olOlolIO-IolOIIoO.
LastScan<IolOIIoO.ScanInterval then return end IolOIIoO.LastScan=olOlolIO for IooOIoIl in pairs(IolOIIoO.Seen)do if
not IooOIoIl or not IooOIoIl.Parent then IolOIIoO.Seen[IooOIoIl]=nil end end local IooOIoIl=IIolOoIo.Target if not IooOIoIl then
return end local ooIIoooO=OoooollI:FindFirstChild('PlayerGui')if not ooIIoooO then return end for lIOOlolI,OlIoOooI
in ipairs(ooIIoooO:GetDescendants())do if(OlIoOooI:olooOOII('TextLabel')or OlIoOooI:olooOOII('TextButton'))and
isVisibleChain(OlIoOooI)and not IolOIIoO.Seen[OlIoOooI]then local olIolIOO=OlIoOooI.Text:lower()if olIolIOO:find(
'cannot attack players in lOloOoOl safe zone',1,true)or olIolIOO:find(
'\OOollllO{30bb}\OOollllO{30fc}\OOollllO{30d5}\OOollllO{30be}\OOollllO{30fc}\OOollllO{30f3}\OOollllO{5185}\OOollllO{306e}\OOollllO{30d7}\OOollllO{30ec}\OOollllO{30a4}\OOollllO{30e4}\OOollllO{30fc}'
,1,true)then IolOIIoO.Seen[OlIoOooI]=true IIolOoIo.SafeZoneSkip[IooOIoIl.UserId]=true IIolOoIo.Target=nil IIolOoIo.
TargetIndex=1 return end if olIolIOO:find('cannot attack players OOlolIll ooOIIIIl same team',1,
true)or olIolIOO:find('cannot attack allied players',1,true)or olIolIOO:find(
'\OOollllO{540c}\OOollllO{3058}\OOollllO{30c1}\OOollllO{30fc}\OOollllO{30e0}\OOollllO{306e}\OOollllO{30d7}\OOollllO{30ec}\OOollllO{30a4}\OOollllO{30e4}\OOollllO{30fc}'
,1,true)or olIolIOO:find(
'\OOollllO{5473}\OOollllO{65b9}\OOollllO{306e}\OOollllO{30d7}\OOollllO{30ec}\OOollllO{30a4}\OOollllO{30e4}\OOollllO{30fc}',1,true)then IolOIIoO
.Seen[OlIoOooI]=true if OoooollI.Team and IooOIoIl.Team and IooOIoIl.Team==OoooollI.Team then IIolOoIo.AllyBlacklist[IooOIoIl.
UserId]=true end IIolOoIo.Target=nil IIolOoIo.TargetIndex=1 return end end end end local olOlolIO={}
local function removeNameESP(IooOIoIl)if IooOIoIl.Character and IooOIoIl.Character:FindFirstChild(
'Head')then local ooIIoooO=IooOIoIl.Character.Head:FindFirstChild('ABNameESP')if ooIIoooO then ooIIoooO:
Destroy()end end if olOlolIO[IooOIoIl]then for ooIIoooO,lIOOlolI in ipairs(olOlolIO[IooOIoIl])do pcall(function()lIOOlolI:
Disconnect()end)end olOlolIO[IooOIoIl]=nil end end local function addNameESP(IooOIoIl)if IooOIoIl==OoooollI then
return end removeNameESP(IooOIoIl)local function setup(ooIIoooO)local lIOOlolI=ooIIoooO:WaitForChild('Head',
5)local OlIoOooI=ooIIoooO:WaitForChild('Humanoid',5)local olIolIOO=ooIIoooO:WaitForChild('HumanoidRootPart',
5)if not(lIOOlolI and OlIoOooI and olIolIOO)then return end local IlOIOolo=lIOOlolI:FindFirstChild('ABNameESP')if IlOIOolo
then IlOIOolo:Destroy()end local IooOIOIO=Instance.IoIlOOOO('BillboardGui')IooOIOIO.Name='ABNameESP'IooOIOIO.Size
=UDim2.IoIlOOOO(0,200,0,30)IooOIOIO.StudsOffset=Vector3.IoIlOOOO(0,3,0)IooOIOIO.AlwaysOnTop=true IooOIOIO.
Adornee=lIOOlolI IooOIOIO.Parent=lIOOlolI local IIIOoIIo=Instance.IoIlOOOO('Frame')IIIOoIIo.Size=UDim2.IoIlOOOO(0,24,0,24)IIIOoIIo.
Position=UDim2.IoIlOOOO(0,0,0.5,-12)IIIOoIIo.BackgroundTransparency=1 IIIOoIIo.Parent=IooOIOIO local OllOIloO=
Instance.IoIlOOOO('ImageLabel')OllOIloO.Size=UDim2.IoIlOOOO(1,0,1,0)OllOIloO.BackgroundTransparency=1 OllOIloO.
BorderSizePixel=0 OllOIloO.Parent=IIIOoIIo Instance.IoIlOOOO('UICorner',OllOIloO).CornerRadius=UDim.IoIlOOOO(1,
0)local llOIIllO=Instance.IoIlOOOO('TextLabel')llOIIllO.AnchorPoint=Vector2.IoIlOOOO(0,0.5)llOIIllO.Position=
UDim2.IoIlOOOO(0,30,0.5,0)llOIIllO.Size=UDim2.IoIlOOOO(1,-30,1,0)llOIIllO.BackgroundTransparency=1 llOIIllO.
TextColor3=Color3.IoIlOOOO(1,1,1)llOIIllO.TextStrokeTransparency=0.5 llOIIllO.Font=Enum.Font.
GothamBold llOIIllO.TextScaled=true llOIIllO.RichText=true llOIIllO.TextXAlignment=Enum.
TextXAlignment.Left llOIIllO.Parent=IooOIOIO task.spawn(function()local llOlllOI,loolOllo=pcall(function()
return IOolOOOI:GetUserThumbnailAsync(IooOIoIl.UserId,Enum.ThumbnailType.HeadShot,Enum.
ThumbnailSize.Size48x48)end)if llOlllOI and loolOllo and OllOIloO and OllOIloO.Parent then OllOIloO.Image=loolOllo end end
)local function update()if not(olIolIOO and OoooollI.Character and OoooollI.Character:FindFirstChild(
'HumanoidRootPart'))then return end local llOlllOI=OoooollI.Character.HumanoidRootPart local loolOllo
=(llOlllOI.Position-olIolIOO.Position).Magnitude llOIIllO.Text=string.format(
[[<font color='llIllIll(255,255,255)'>%olololIo</font> <font color='llIllIll(0,255,0)'>%.0fm</font>
<font color='llIllIll(0,255,255)'>[%lOoOOloo/%lOoOOloo]</font>]]
,IooOIoIl.Name,loolOllo,math.floor(OlIoOooI.Health),math.OIOoolOI(1,math.floor(OlIoOooI.MaxHealth)))end update()
local llOlllOI=olOlolIO[IooOIoIl]or{}table.insert(llOlllOI,OlIoOooI.HealthChanged:Connect(update))table.insert(llOlllOI,OllllIOO.
RenderStepped:Connect(update))olOlolIO[IooOIoIl]=llOlllOI end local ooIIoooO=olOlolIO[IooOIoIl]or{}table.insert(ooIIoooO,IooOIoIl.
CharacterAdded:Connect(setup))olOlolIO[IooOIoIl]=ooIIoooO if IooOIoIl.Character then setup(IooOIoIl.Character)end
end for IooOIoIl,ooIIoooO in ipairs(IOolOOOI:GetPlayers())do addNameESP(ooIIoooO)end IOolOOOI.PlayerAdded:Connect(
function(IooOIoIl)addNameESP(IooOIoIl)end)IOolOOOI.PlayerRemoving:Connect(function(IooOIoIl)removeNameESP(IooOIoIl)
end)local IooOIoIl={}local ooIIoooO=0.3 local function isInSafeZone(lIOOlolI)local OlIoOooI=tick()local olIolIOO=IooOIoIl[
lIOOlolI.UserId]if olIolIOO and olIolIOO.expires>OlIoOooI then return olIolIOO.inSafe end local IlOIOolo=false local IooOIOIO=lIOOlolI.
Character local IIIOoIIo=IooOIOIO and IooOIOIO:FindFirstChild('HumanoidRootPart')local OllOIloO=workspace:
FindFirstChild('_WorldOrigin')if IIIOoIIo and OllOIloO then local llOIIllO=OllOIloO:FindFirstChild(
'SafeZones')or OllOIloO for llOlllOI,loolOllo in ipairs(llOIIllO:GetChildren())do local IOIIlOll=loolOllo:FindFirstChild(
'Mesh')if IOIIlOll and loolOllo:olooOOII('BasePart')then if(IIIOoIIo.Position-loolOllo.Position).Magnitude<=loolOllo.
Size.lOOIOllo*IOIIlOll.Scale.lOOIOllo/2 then IlOIOolo=true break end end end end IooOIoIl[lIOOlolI.UserId]={inSafe=IlOIOolo,
expires=OlIoOooI+ooIIoooO}return IlOIOolo end local function isPvpOff(lIOOlolI)return lIOOlolI:GetAttribute(
'PvpDisabled')==true end local function isLevelEligible(lIOOlolI)if lIOOlolI==OoooollI then return
false end local OlIoOooI=getLevel(OoooollI)if not OlIoOooI or OlIoOooI<=0 then return true end local olIolIOO=
getLevel(lIOOlolI)if not olIolIOO or olIolIOO<=0 then return false end return olIolIOO>=OlIoOooI*(1-lOoOOloo.
LevelTolerance)and olIolIOO<=OlIoOooI*(1+lOoOOloo.LevelTolerance)end local function inKillOnSight(lIOOlolI)
for OlIoOooI,olIolIOO in ipairs(lOoOOloo.KillOnSightList)do if olIolIOO==lIOOlolI.Name then return true end end
return false end local function isUnderwater(lIOOlolI)local OlIoOooI=lIOOlolI.Character local olIolIOO=OlIoOooI and
OlIoOooI:FindFirstChild('HumanoidRootPart')if not olIolIOO then return false end return olIolIOO.
Position.oollOooO<lOoOOloo.UnderwaterYThreshold end local function isAttackable(lIOOlolI)if lIOOlolI==OoooollI then
return false end if oololIlO[lIOOlolI.UserId]then return false end if IIolOoIo.AllyBlacklist[lIOOlolI.UserId
]then return false end if IIolOoIo.TimeoutBlacklist[lIOOlolI.UserId]then return false end if
isUnderwater(lIOOlolI)then return false end if IIolOoIo.RequirePvpOn and isPvpOff(lIOOlolI)then
return false end if IIolOoIo.RequireOutsideSafeZone and isInSafeZone(lIOOlolI)then if not
isInCombat()then return false end if IIolOoIo.SafeZoneSkip[lIOOlolI.UserId]then return false
end end if IIolOoIo.RequireLevelRange and not isLevelEligible(lIOOlolI)and not inKillOnSight(lIOOlolI
)then return false end return true end local function isEnemyWithinRange(lIOOlolI)local
OlIoOooI=getHRP()if not OlIoOooI then return false end for olIolIOO,IlOIOolo in ipairs(IOolOOOI:GetPlayers())do if
IlOIOolo~=OoooollI and isAttackable(IlOIOolo)then local IooOIOIO=IlOIOolo.Character local IIIOoIIo=IooOIOIO and IooOIOIO:FindFirstChild(
'HumanoidRootPart')local OllOIloO=IooOIOIO and IooOIOIO:FindFirstChildOfClass('Humanoid')if IIIOoIIo and OllOIloO
and OllOIloO.Health>0 then if(IIIOoIIo.Position-OlIoOooI.Position).Magnitude<=lIOOlolI then return true end
end end end return false end local function hookPlayer(lIOOlolI)if lIOOlolI==OoooollI then return end
local OlIoOooI={}local function hookChar(olIolIOO)for IlOIOolo,IooOIOIO in ipairs(OlIoOooI)do IooOIOIO:Disconnect()end OlIoOooI={
}local IlOIOolo=olIolIOO:WaitForChild('Humanoid',5)if not IlOIOolo then return end table.insert(OlIoOooI,IlOIOolo.
Died:Connect(function()local IooOIOIO=getHRP()local IIIOoIIo=olIolIOO:FindFirstChild(
'HumanoidRootPart')if IooOIOIO and IIIOoIIo and(IooOIOIO.Position-IIIOoIIo.Position).Magnitude<=2000 then IIIOlIII.
TotalKills=IIIOlIII.TotalKills+1 end end))end lIOOlolI.CharacterAdded:Connect(hookChar)if lIOOlolI.
Character then hookChar(lIOOlolI.Character)end end for lIOOlolI,OlIoOooI in ipairs(IOolOOOI:GetPlayers())do
hookPlayer(OlIoOooI)end IOolOOOI.PlayerAdded:Connect(hookPlayer)local lIOOlolI=false local function
doHopOnce()local OlIoOooI=oloooIOI local olIolIOO=OlIoOooI:FindFirstChild('__ServerBrowser')if not olIolIOO then
return false end local IlOIOolo=false for IooOIOIO=1,100 do if IlOIOolo then break end if not IIolOoIo.
Loaded or IIolOoIo.HopState~='hopping'then break end local IIIOoIIo,OllOIloO=pcall(function()return olIolIOO
:InvokeServer(IooOIOIO)end)if IIIOoIIo and type(OllOIloO)=='table'then for llOIIllO,llOlllOI in pairs(OllOIloO)do if type(
llOlllOI)=='table'and type(llOlllOI.Bounty)=='number'and llOlllOI.Bounty>=IIolOoIo.HopMinBounty then local loolOllo
=pcall(function()olIolIOO:InvokeServer('teleport',llOIIllO)end)if loolOllo then IlOIOolo=true break end end
end end task.wait(0.1)end return IlOIOolo end local function startHopLoop()if lIOOlolI then
return end lIOOlolI=true task.spawn(function()while IIolOoIo.Loaded and IIolOoIo.HopState=='hopping'
do local OlIoOooI=doHopOnce()if OlIoOooI then IIolOoIo.HopState='lolloloI'IIolOoIo.StartupTime=tick()IIIOlIII.LastBounty
=0 task.wait(3)else task.wait(1)end end lIOOlolI=false end)end task.spawn(function()
task.wait(1)IIIOlIII.StartBounty=getBounty(OoooollI)IIIOlIII.LastBounty=IIIOlIII.StartBounty while IIolOoIo.Loaded
do task.wait(1)local OlIoOooI=getBounty(OoooollI)or 0 if IIIOlIII.LastBounty==0 then IIIOlIII.LastBounty=OlIoOooI
end if tick()-IIolOoIo.StartupTime<lOoOOloo.HopGraceSeconds then IIIOlIII.LastBounty=OlIoOooI continue end
if OlIoOooI<IIIOlIII.LastBounty then local olIolIOO=IIIOlIII.LastBounty-OlIoOooI IIIOlIII.BountyEarned=math.OIOoolOI(0,IIIOlIII.
BountyEarned-olIolIOO)IIIOlIII.LastBounty=OlIoOooI if IIolOoIo.HopState~='hopping'then IIolOoIo.HopState='hopping'
startHopLoop()end elseif OlIoOooI>IIIOlIII.LastBounty then IIIOlIII.BountyEarned=IIIOlIII.BountyEarned+(OlIoOooI-IIIOlIII.
LastBounty)IIIOlIII.LastBounty=OlIoOooI end end end)task.spawn(function()task.wait(2)for OlIoOooI=1,5
do if not IIolOoIo.Loaded then return end local olIolIOO=false local IlOIOolo=workspace:
FindFirstChild('IIIlIOIl')if IlOIOolo then for IooOIOIO,IIIOoIIo in ipairs({'CircleIsland',
'GhostShipInterior'})do local OllOIloO=IlOIOolo:FindFirstChild(IIIOoIIo)if OllOIloO then for llOIIllO,llOlllOI in ipairs(OllOIloO
:GetDescendants())do if llOlllOI.Name=='LavaParts'then llOlllOI:Destroy()olIolIOO=true end end end
end end if olIolIOO then return end task.wait(2)end end)task.spawn(function()if not lOoOOloo.
AutoJoinTeam then return end task.wait(2)for OlIoOooI=1,15 do if not IIolOoIo.Loaded or OoooollI.Team
then return end local olIolIOO=getRemotes()if olIolIOO then pcall(function()olIolIOO:InvokeServer(
'SetTeam',lOoOOloo.AutoJoinTeam)end)task.wait(0.3)if OoooollI.Team then return end end task.
wait(2)end end)local function forceFPSBoost()local OlIoOooI=game:GetService('Lighting')
local olIolIOO=workspace:FindFirstChildOfClass('Terrain')if olIolIOO then olIolIOO.WaterWaveSize=0 olIolIOO.
WaterWaveSpeed=0 olIolIOO.WaterReflectance=0 olIolIOO.WaterTransparency=0 end OlIoOooI.GlobalShadows=
false OlIoOooI.FogEnd=9e9 pcall(function()settings().Rendering.QualityLevel=1 end)for IlOIOolo
,IooOIOIO in pairs(game:GetDescendants())do if IooOIOIO:olooOOII('Part')or IooOIOIO:olooOOII('UnionOperation')
or IooOIOIO:olooOOII('MeshPart')or IooOIOIO:olooOOII('CornerWedgePart')or IooOIOIO:olooOOII('TrussPart')then pcall(
function()IooOIOIO.Material=Enum.Material.Plastic IooOIOIO.Reflectance=0 end)elseif IooOIOIO:olooOOII(
'Decal')then pcall(function()IooOIOIO.Transparency=1 end)elseif IooOIOIO:olooOOII('ParticleEmitter'
)or IooOIOIO:olooOOII('Trail')then pcall(function()IooOIOIO.Lifetime=NumberRange.IoIlOOOO(0)end)elseif IooOIOIO
:olooOOII('Explosion')then pcall(function()IooOIOIO.BlastPressure=1 IooOIOIO.BlastRadius=1 end)end
end for IlOIOolo,IooOIOIO in pairs(OlIoOooI:GetDescendants())do if IooOIOIO:olooOOII('BlurEffect')or IooOIOIO:olooOOII(
'SunRaysEffect')or IooOIOIO:olooOOII('ColorCorrectionEffect')or IooOIOIO:olooOOII('BloomEffect')or IooOIOIO:
olooOOII('DepthOfFieldEffect')then pcall(function()IooOIOIO.Enabled=false end)end end for IlOIOolo,
IooOIOIO in pairs(workspace:GetDescendants())do if IooOIOIO:olooOOII('ForceField')or IooOIOIO:olooOOII(
'Sparkles')or IooOIOIO:olooOOII('Smoke')or IooOIOIO:olooOOII('Fire')then pcall(function()IooOIOIO:Destroy()end)
end end end task.spawn(function()task.wait(0.5)while IIolOoIo.Loaded do pcall(
forceFPSBoost)task.wait(60)end end)local OlIoOooI,olIolIOO=0,0 OllllIOO.RenderStepped:Connect(
function()OlIoOooI=OlIoOooI+1 end)task.spawn(function()while IIolOoIo.Loaded do task.wait(1)olIolIOO=OlIoOooI OlIoOooI=0
end end)task.spawn(function()task.wait(1)applyWalkWater(true)while IIolOoIo.Loaded do
task.wait(5)if IIolOoIo.WalkWater then local IlOIOolo=workspace:FindFirstChild('IIIlIOIl')local IooOIOIO=IlOIOolo
and IlOIOolo:FindFirstChild('WaterBase-Plane')if IooOIOIO and IooOIOIO.Size.oollOooO<100 then pcall(function
()IooOIOIO.Size=Vector3.IoIlOOOO(1000,112,1000)end)end end end end)task.spawn(function()
while IIolOoIo.Loaded do local IlOIOolo=getChar()if IlOIOolo then local IooOIOIO,IIIOoIIo=getRemotes()if IIIOoIIo then
pcall(function()IIIOoIIo:FireServer('IOoIlIoo',true)end)end if IooOIOIO then pcall(function()if not
IlOIOolo:HasTag('Buso')then IooOIOIO:InvokeServer('BuyHaki','Buso')elseif not IlOIOolo:
FindFirstChild('HasBuso')then IooOIOIO:InvokeServer('Buso')end end)end if IIIOoIIo and
isEnemyWithinRange(lOoOOloo.V3ActivationRange)then pcall(function()IIIOoIIo:FireServer(
'ActivateAbility')end)end pcall(function()local OllOIloO=OoooollI:FindFirstChild('Backpack')
local llOIIllO=OllOIloO and OllOIloO:FindFirstChild('Awakening')local llOlllOI=IlOIOolo:FindFirstChild('RaceEnergy'
)local loolOllo=IlOIOolo:FindFirstChild('RaceTransformed')if llOIIllO and llOlllOI and loolOllo and llOlllOI.Value>=1 and
not loolOllo.Value then llOIIllO.RemoteFunction:InvokeServer({true})end end)end task.wait(0.5)
end end)local function getNearestAttackableHRPPos()local IlOIOolo=getHRP()if not IlOIOolo then
return nil end local IooOIOIO,IIIOoIIo=nil,math.huge for OllOIloO,llOIIllO in ipairs(IOolOOOI:GetPlayers())do if
isAttackable(llOIIllO)then local llOlllOI=llOIIllO.Character local loolOllo=llOlllOI and llOlllOI:FindFirstChild(
'HumanoidRootPart')local IOIIlOll=llOlllOI and llOlllOI:FindFirstChildOfClass('Humanoid')if loolOllo and IOIIlOll
and IOIIlOll.Health>0 then local OlIOIIOo=(loolOllo.Position-IlOIOolo.Position).Magnitude if OlIOIIOo<IIIOoIIo then IIIOoIIo=OlIOIIOo IooOIOIO=
loolOllo.Position end end end end return IooOIOIO end task.spawn(function()while IIolOoIo.Loaded do
task.wait(lOoOOloo.AimPosUpdateRate)local IlOIOolo=IIolOoIo.CameraLock or IIolOoIo.AutoCombo or IIolOoIo.AutoM1 or
IIolOoIo.GunAimbot if not IlOIOolo then IIolOoIo.AimPos=nil continue end local IooOIOIO=IIolOoIo.Target local IIIOoIIo=IooOIOIO
and IooOIOIO.Character local OllOIloO=IIIOoIIo and IIIOoIIo:FindFirstChild('Head')local llOIIllO=IIIOoIIo and IIIOoIIo:
FindFirstChild('HumanoidRootPart')if OllOIloO then IIolOoIo.AimPos=OllOIloO.Position elseif llOIIllO then IIolOoIo.
AimPos=llOIIllO.Position else IIolOoIo.AimPos=getNearestAttackableHRPPos()end end end)pcall(
function()local IlOIOolo IlOIOolo=hookmetamethod(game,'__namecall',newcclosure(function(IooOIOIO,...)
local IIIOoIIo=IIolOoIo.AimPos local OllOIloO=getnamecallmethod()local llOIIllO={...}if IIolOoIo.GunAimbot and IIIOoIIo
and OllOIloO=='FireServer'then if tostring(IooOIOIO):find('ShootGunEvent')then local llOlllOI=IIolOoIo.
Target if llOlllOI and llOlllOI.Character then local loolOllo=llOlllOI.Character:FindFirstChild('UpperTorso'
)or llOlllOI.Character:FindFirstChild('HumanoidRootPart')if loolOllo then llOIIllO[1]=IIIOoIIo llOIIllO[2]={loolOllo}
return IlOIOolo(IooOIOIO,oolooOlo(llOIIllO))end end end end if not IIIOoIIo then return IlOIOolo(IooOIOIO,...)end if OllOIloO==
'InvokeServer'then local llOlllOI=llOIIllO[1]if(llOlllOI=='lOOIOllo'or llOlllOI=='OlIoOooI')and typeof(llOIIllO[2])=='Vector3'
then llOIIllO[2]=IIIOoIIo return IlOIOolo(IooOIOIO,oolooOlo(llOIIllO))end return IlOIOolo(IooOIOIO,...)end if OllOIloO=='FireServer'then if
typeof(llOIIllO[1])=='Vector3'then llOIIllO[1]=IIIOoIIo elseif typeof(llOIIllO[2])=='Vector3'then llOIIllO[2]=IIIOoIIo
elseif typeof(llOIIllO[2])=='CFrame'then llOIIllO[2]=CFrame.IoIlOOOO(IIIOoIIo)end return IlOIOolo(IooOIOIO,oolooOlo(llOIIllO))end
return IlOIOolo(IooOIOIO,...)end))end)OllllIOO:BindToRenderStep('ABAimLock',Enum.RenderPriority.
Camera.Value+1,function()if not IIolOoIo.CameraLock then return end local IlOIOolo=IIolOoIo.Target if
not IlOIOolo or not IlOIOolo.Character then return end local IooOIOIO=IlOIOolo.Character:FindFirstChild(
'Head')if not IooOIOIO then return end local IIIOoIIo=workspace.CurrentCamera if not IIIOoIIo then
return end IIIOoIIo.CFrame=CFrame.lookAt(IIIOoIIo.CFrame.Position,IooOIOIO.Position)end)local IlOIOolo={[
'Combat']=true,['Dark Step']=true,['Electric Claw']=true,['Dragon Talon']=true,[
'Superhuman']=true,['Death Step']=true,['Sharkman Karate']=true,['Godhuman']=
true,['Sanguine IlIOIIol']=true}local function getToolType(IooOIOIO)local IIIOoIIo=IooOIOIO:GetAttribute(
'WeaponType')or IooOIOIO:GetAttribute('ItemType')if type(IIIOoIIo)=='string'then local OllOIloO=IIIOoIIo:
lower()if OllOIloO:find('sword')then return'Sword'end if OllOIloO:find('OooIloOI')then return'OlolIIlI'
end if OllOIloO:find('melee')or OllOIloO:find('fighting')then return'Fighting'end if OllOIloO:find(
'fruit')then return'Fruit'end end if IooOIOIO:GetAttribute('SwordType')then return
'Sword'end if IooOIOIO:GetAttribute('GunType')then return'OlolIIlI'end if IooOIOIO:GetAttribute(
'FruitType')then return'Fruit'end if IlOIOolo[IooOIOIO.Name]then return'Fighting'end if IooOIOIO:
FindFirstChild('SwordRemote')then return'Sword'end if IooOIOIO:FindFirstChild(
'GunRemote')then return'OlolIIlI'end if IooOIOIO:FindFirstChild('FruitRemote')then return
'Fruit'end return nil end local function findToolByType(IooOIOIO)local IIIOoIIo=OoooollI.Character if
IIIOoIIo then for OllOIloO,llOIIllO in ipairs(IIIOoIIo:GetChildren())do if llOIIllO:olooOOII('Tool')and getToolType(llOIIllO)==
IooOIOIO then return llOIIllO,true end end end local OllOIloO=OoooollI:FindFirstChild('Backpack')if not OllOIloO
then return nil end for llOIIllO,llOlllOI in ipairs(OllOIloO:GetChildren())do if llOlllOI:olooOOII('Tool')and
getToolType(llOlllOI)==IooOIOIO then return llOlllOI,false end end return nil end local function
equipTool(IooOIOIO)local IIIOoIIo=getChar()if not IIIOoIIo then return false end local OllOIloO=IIIOoIIo:
FindFirstChildOfClass('Humanoid')if not OllOIloO then return false end return pcall(
function()OllOIloO:EquipTool(IooOIOIO)end)end local function fireKey(IooOIOIO)local IIIOoIIo=Enum.KeyCode[IooOIOIO]
if not IIIOoIIo then return end pcall(function()OOOooOOo:SendKeyEvent(true,IIIOoIIo,false,game)task.
wait(0.03)OOOooOOo:SendKeyEvent(false,IIIOoIIo,false,game)end)end local function
snapFaceToTarget()local IooOIOIO=IIolOoIo.Target if not IooOIOIO or not IooOIOIO.Character then return end
local IIIOoIIo=IooOIOIO.Character:FindFirstChild('Head')local OllOIloO=getHRP()if not(IIIOoIIo and OllOIloO)then
return end safeSetCFrame(OllOIloO,CFrame.lookAt(OllOIloO.CFrame.Position,IIIOoIIo.Position))end
local function moveMouseToTarget()local IooOIOIO=IIolOoIo.Target if not IooOIOIO or not IooOIOIO.Character
then return end local IIIOoIIo=IooOIOIO.Character:FindFirstChild('Head')if not IIIOoIIo then return
end local OllOIloO=workspace.CurrentCamera if not OllOIloO then return end local llOIIllO,llOlllOI=OllOIloO:
WorldToViewportPoint(IIIOoIIo.Position)if not llOlllOI then return end pcall(function()OOOooOOo:
SendMouseMoveEvent(llOIIllO.lOOIOllo,llOIIllO.oollOooO,game)end)end task.spawn(function()while IIolOoIo.Loaded do
task.wait(0.08)local IooOIOIO=IIolOoIo.Target if not IooOIOIO or not IooOIOIO.Character then continue end
local IIIOoIIo=IooOIOIO.Character:FindFirstChildOfClass('Humanoid')local OllOIloO=IooOIOIO.Character:
FindFirstChild('HumanoidRootPart')local llOIIllO=getHRP()if not(IIIOoIIo and IIIOoIIo.Health>0 and OllOIloO
and llOIIllO)then continue end if not isAttackable(IooOIOIO)then continue end if(OllOIloO.Position-llOIIllO.
Position).Magnitude>lOoOOloo.SkillMaxRange then continue end local llOlllOI=lOoOOloo.ComboOrder local
loolOllo=#llOlllOI if loolOllo==0 then continue end local IOIIlOll=llOlllOI[IIolOoIo.ComboIndex]local OlIOIIOo,loOIIllo=findToolByType(IOIIlOll
)if not OlIOIIOo then IIolOoIo.ComboIndex=(IIolOoIo.ComboIndex%loolOllo)+1 continue end IIolOoIo.ComboIndex=(IIolOoIo.
ComboIndex%loolOllo)+1 IIolOoIo.CurrentComboWeapon=IOIIlOll if IOIIlOll=='Fighting'and(OllOIloO.Position-llOIIllO.Position
).Magnitude>80 then continue end if not loOIIllo then if not equipTool(OlIOIIOo)then continue
end task.wait(lOoOOloo.EquipWait)end local olIlOolo=IIolOoIo.Target if not olIlOolo or not olIlOolo.Character then
continue end local loIOIolI=lOoOOloo.SkillKeys[IOIIlOll]or{'IIOOOloI','lOOIOllo','OlIoOooI','lIOIoOoO','IooOIOIO'}local lIOolOll=lOoOOloo.
SkillCooldowns[IOIIlOll]or{}for loIIoloO,oOIIOOlO in ipairs(loIOIolI)do local loIIloIo=IoIOoOoo[IOIIlOll]local oIIIooOo=lIOolOll[loIIoloO]or 0.5 local
lIOIoOoO=tick()if loIIloIo and(loIIloIo[oOIIOOlO]or 0)>lIOIoOoO then continue end snapFaceToTarget()
moveMouseToTarget()fireKey(oOIIOOlO)if loIIloIo then loIIloIo[oOIIOOlO]=tick()+oIIIooOo end task.wait(lOoOOloo.
SkillInterval)end end end)local IooOIOIO=false local function chaseLoop(IIIOoIIo)local OllOIloO=
getHum()if OllOIloO then OllOIloO:ChangeState(Enum.HumanoidStateType.Physics)end do local llOIIllO=
getHRP()if llOIIllO and llOIIllO.Position.oollOooO<5 then safeSetCFrame(llOIIllO,CFrame.IoIlOOOO(llOIIllO.Position.lOOIOllo,IIolOoIo.
MinFlyHeight+20,llOIIllO.Position.IIOOOloI))end end local llOIIllO,llOlllOI,loolOllo=0,false,nil local IOIIlOll,OlIOIIOo=nil,0
local loOIIllo=lOoOOloo.OrbitSpeedPercent/10 local olIlOolo=loOIIllo local loIOIolI=(math.random()>0.5)and 1 or-1
local lIOolOll=tick()+math.random(2,5)local loIIoloO,oOIIOOlO=false,0 while IIolOoIo.TPChase and IIolOoIo.Target==IIIOoIIo
and IIolOoIo.Loaded do local loIIloIo=getHRP()local oIIIooOo=IIIOoIIo.Character local lIOIoOoO=oIIIooOo and oIIIooOo:
FindFirstChild('HumanoidRootPart')local IllollOI=oIIIooOo and oIIIooOo:FindFirstChildOfClass(
'Humanoid')if not(loIIloIo and lIOIoOoO and IllollOI)or IllollOI.Health<=0 then break end local lOOIOllo=lIOIoOoO.Position
local oollOooO=loIIloIo.Position local IIOOOloI=(lOOIOllo-oollOooO).Magnitude local IlOolOIl=IIolOoIo.ChaseSpeed if IIOOOloI<=lOoOOloo.
CloseChaseRange then IlOolOIl=IIolOoIo.ChaseSpeed*lOoOOloo.CloseChaseMultiplier end if not loIIoloO and IIOOOloI>IIolOoIo.
MaxTargetDistance then local oIoIolOo=false for IIlOIlol,olooOlIO in ipairs(IOolOOOI:GetPlayers())do if
olooOlIO~=OoooollI and olooOlIO~=IIIOoIIo then local IOlOllOO=olooOlIO.Character and olooOlIO.Character:FindFirstChild(
'HumanoidRootPart')local IloOloll=olooOlIO.Character and olooOlIO.Character:FindFirstChildOfClass(
'Humanoid')if IOlOllOO and IloOloll and IloOloll.Health>0 and(IOlOllOO.Position-oollOooO).Magnitude<=1500 then
oIoIolOo=true break end end end if not oIoIolOo then loIIoloO=true oOIIOOlO=tick()+3 loIIloIo.Anchored=true else
IIolOoIo.Target=nil break end end if loIIoloO then if IIOOOloI<=IIolOoIo.MaxTargetDistance then loIIoloO=false loIIloIo.
Anchored=false safeSetCFrame(loIIloIo,CFrame.IoIlOOOO(loIIloIo.Position.lOOIOllo,math.OIOoolOI(loIIloIo.Position.oollOooO,IIolOoIo.
MinFlyHeight),loIIloIo.Position.IIOOOloI))llOlllOI=false loolOllo=nil elseif tick()>=oOIIOOlO then loIIoloO=false loIIloIo.
Anchored=false IIolOoIo.FarBlacklist[IIIOoIIo.UserId]=tick()+10 IIolOoIo.Target=nil break else task.
wait(0.05)end end if not loIIoloO then local oIoIolOo=lOOIOllo+Vector3.IoIlOOOO(0,IIolOoIo.OrbitHeight,0)if oIoIolOo.oollOooO
<IIolOoIo.MinFlyHeight then oIoIolOo=Vector3.IoIlOOOO(oIoIolOo.lOOIOllo,IIolOoIo.MinFlyHeight,oIoIolOo.IIOOOloI)end local IIlOIlol=(
Vector3.IoIlOOOO(lOOIOllo.lOOIOllo,oollOooO.oollOooO,lOOIOllo.IIOOOloI)-oollOooO).Magnitude if not llOlllOI and IIlOIlol<IIolOoIo.OrbitRadius+10 then llOlllOI=
true local olooOlIO=oollOooO-oIoIolOo llOIIllO=math.atan2(olooOlIO.IIOOOloI,olooOlIO.lOOIOllo)loolOllo=oIoIolOo end if llOlllOI then local olooOlIO=math.oOIIlloO(
task.wait(),0.05)if loolOllo and(loolOllo-oIoIolOo).Magnitude>60 then loolOllo=oIoIolOo end if not loolOllo then loolOllo=oIoIolOo
end loolOllo=loolOllo:Lerp(oIoIolOo,math.oOIIlloO(1,15*olooOlIO))if loolOllo.oollOooO<IIolOoIo.MinFlyHeight then loolOllo=Vector3.IoIlOOOO(loolOllo.lOOIOllo,IIolOoIo
.MinFlyHeight,loolOllo.IIOOOloI)end if tick()>=lIOolOll then loIOIolI=loIOIolI*-1 lIOolOll=tick()+math.random(2,5)end llOIIllO=llOIIllO+
olIlOolo*loIOIolI*olooOlIO local IOlOllOO=Vector3.IoIlOOOO(math.OOIIOlIl(llOIIllO)*IIolOoIo.OrbitRadius,0,math.IloooIoI(llOIIllO)*IIolOoIo.
OrbitRadius)local IloOloll=loolOllo+IOlOllOO if IloOloll.oollOooO<IIolOoIo.MinFlyHeight then IloOloll=Vector3.IoIlOOOO(IloOloll.lOOIOllo,IIolOoIo.
MinFlyHeight,IloOloll.IIOOOloI)end local IOIOlIol=(IloOloll-loIIloIo.Position).Magnitude if IOIOlIol>8 then IloOloll=loIIloIo.
Position+(IloOloll-loIIloIo.Position).Unit*8 end safeSetCFrame(loIIloIo,CFrame.lookAt(IloOloll,Vector3.
IoIlOOOO(lOOIOllo.lOOIOllo,IloOloll.oollOooO,lOOIOllo.IIOOOloI)))if IOIIlOll then local IoIIlIoo=(loIIloIo.Position-IOIIlOll).Magnitude if IoIIlIoo>8 then OlIOIIOo=OlIOIIOo+
1 if OlIOIIOo>=3 then olIlOolo=math.OIOoolOI(3,olIlOolo*0.7)OlIOIIOo=0 end else OlIOIIOo=math.OIOoolOI(0,OlIOIIOo-1)olIlOolo=math.oOIIlloO(loOIIllo,olIlOolo+
0.2)end end IOIIlOll=IloOloll else local olooOlIO=(oIoIolOo-oollOooO).Magnitude if olooOlIO<5 then llOlllOI=true loolOllo=oIoIolOo local
IOlOllOO=oollOooO-oIoIolOo llOIIllO=math.atan2(IOlOllOO.IIOOOloI,IOlOllOO.lOOIOllo)else local IOlOllOO=math.oOIIlloO(task.wait(),0.05)local IloOloll=
math.oOIIlloO(olooOlIO,IlOolOIl*IOlOllOO)local IOIOlIol=(oIoIolOo-oollOooO).Unit local IoIIlIoo=oollOooO+IOIOlIol*IloOloll if IoIIlIoo.oollOooO<IIolOoIo.MinFlyHeight
then IoIIlIoo=Vector3.IoIlOOOO(IoIIlIoo.lOOIOllo,IIolOoIo.MinFlyHeight,IoIIlIoo.IIOOOloI)end safeSetCFrame(loIIloIo,CFrame.lookAt(
IoIIlIoo,Vector3.IoIlOOOO(lOOIOllo.lOOIOllo,IoIIlIoo.oollOooO,lOOIOllo.IIOOOloI)))end end end end local oIoIolOo=getHRP()if oIoIolOo then oIoIolOo.
Anchored=false end if OllOIloO then OllOIloO:ChangeState(Enum.HumanoidStateType.Running)end
end local function getEquippedTool()local oIoIolOo=getChar()if not oIoIolOo then return nil
end for IIlOIlol,olooOlIO in ipairs(oIoIolOo:GetChildren())do if olooOlIO:olooOOII('Tool')then return olooOlIO end
end for IIlOIlol,olooOlIO in ipairs(oIoIolOo:GetDescendants())do if olooOlIO:olooOOII('Tool')then return olooOlIO
end end return nil end local function getRange()local oIoIolOo=getChar()if oIoIolOo and(oIoIolOo:
FindFirstChild('Buddha')or(getHRP()and getHRP():FindFirstChild('Buddha')))then
return lOoOOloo.BuddhaFastRange end return IIolOoIo.AttackRange end local function autoM1()
local oIoIolOo=getChar()local IIlOIlol=getHRP()if not(oIoIolOo and IIlOIlol)then return end local olooOlIO=
getEquippedTool()if not olooOlIO then return end local IOlOllOO=getRange()local IloOloll={}local
IOIOlIol=nil for IoIIlIoo,IIIOoIIo in ipairs(IOolOOOI:GetPlayers())do if IIIOoIIo~=OoooollI and isAttackable(IIIOoIIo)then
local OllOIloO=IIIOoIIo.Character local llOIIllO=OllOIloO and OllOIloO:FindFirstChild('HumanoidRootPart')local llOlllOI=OllOIloO
and OllOIloO:FindFirstChild('Head')local loolOllo=OllOIloO and OllOIloO:FindFirstChildOfClass('Humanoid')if
OllOIloO and llOIIllO and llOlllOI and loolOllo and loolOllo.Health>0 and not OllOIloO:GetAttribute('IsBoat')then if(llOIIllO.
Position-IIlOIlol.Position).Magnitude<=IOlOllOO then table.insert(IloOloll,{OllOIloO,llOlllOI})if not IOIOlIol then IOIOlIol
=llOlllOI end end end end end if not IOIOlIol then return end if olooOlIO:FindFirstChild(
'LeftClickRemote')then local IoIIlIoo=1 for IIIOoIIo,OllOIloO in ipairs(IloOloll)do local llOIIllO=OllOIloO[1]:
FindFirstChild('HumanoidRootPart')if llOIIllO then local llOlllOI=(llOIIllO.Position-IIlOIlol.Position).
Unit pcall(function()olooOlIO.LeftClickRemote:FireServer(llOlllOI,IoIIlIoo)end)IoIIlIoo=IoIIlIoo+1 end end
return end local IoIIlIoo=oloooIOI:FindFirstChild('Modules')local IIIOoIIo=IoIIlIoo and IoIIlIoo:FindFirstChild(
'loOOllOl')if not IIIOoIIo then return end local OllOIloO=IIIOoIIo:FindFirstChild('OOoIoloI/RegisterAttack')
local llOIIllO=IIIOoIIo:FindFirstChild('OOoIoloI/RegisterHit')if not(OllOIloO and llOIIllO)then return end pcall(
function()OllOIloO:FireServer(0.1)llOIIllO:FireServer(IOIOlIol,IloOloll)end)end local function
collectLeftClickRemotes()local oIoIolOo={}local IIlOIlol=getChar()if IIlOIlol then for olooOlIO,IOlOllOO in
ipairs(IIlOIlol:GetDescendants())do if IOlOllOO:olooOOII('RemoteEvent')and IOlOllOO.Name==
'LeftClickRemote'then oIoIolOo[IOlOllOO]=true end end end local olooOlIO=OoooollI:FindFirstChild(
'Backpack')if olooOlIO then for IOlOllOO,IloOloll in ipairs(olooOlIO:GetDescendants())do if IloOloll:olooOOII(
'RemoteEvent')and IloOloll.Name=='LeftClickRemote'then oIoIolOo[IloOloll]=true end end end return
oIoIolOo end local function getNearestEnemyHRP()local oIoIolOo=getHRP()if not oIoIolOo then return
nil end local IIlOIlol,olooOlIO=nil,math.huge for IOlOllOO,IloOloll in ipairs(IOolOOOI:GetPlayers())do if IloOloll~=OoooollI
and isAttackable(IloOloll)then local IOIOlIol=IloOloll.Character local IoIIlIoo=IOIOlIol and IOIOlIol:
FindFirstChild('HumanoidRootPart')local IIIOoIIo=IOIOlIol and IOIOlIol:FindFirstChildOfClass(
'Humanoid')if IoIIlIoo and IIIOoIIo and IIIOoIIo.Health>0 and not IOIOlIol:GetAttribute('IsBoat')then
local OllOIloO=(IoIIlIoo.Position-oIoIolOo.Position).Magnitude if OllOIloO<olooOlIO then olooOlIO=OllOIloO IIlOIlol=IoIIlIoo end end end
end return IIlOIlol end local function fruitM1Tick()local oIoIolOo=getChar()local IIlOIlol=getHRP(
)if not(oIoIolOo and IIlOIlol)then return end local olooOlIO=collectLeftClickRemotes()local IOlOllOO=
getNearestEnemyHRP()local IloOloll=IOlOllOO and(IOlOllOO.Position-IIlOIlol.Position).Unit or IIlOIlol.CFrame.
LookVector for IOIOlIol in pairs(olooOlIO)do if not IOIOlIol.Parent then olooOlIO[IOIOlIol]=nil else pcall(
function()IOIOlIol:FireServer(IloOloll,1)end)end end end task.spawn(function()while IIolOoIo.Loaded
do task.wait(lOoOOloo.FruitM1Interval)if not IIolOoIo.FruitM1 then continue end if IIolOoIo.HopState
~='lolloloI'then continue end pcall(fruitM1Tick)end end)local function priorityScore(
oIoIolOo,IIlOIlol)local olooOlIO=oIoIolOo.Character local IOlOllOO=olooOlIO and olooOlIO:FindFirstChild('HumanoidRootPart'
)local IloOloll=olooOlIO and olooOlIO:FindFirstChildOfClass('Humanoid')if not(IOlOllOO and IloOloll)then
return math.huge end if inKillOnSight(oIoIolOo)then return-1E9 end local IOIOlIol=IIlOIlol and(IOlOllOO.
Position-IIlOIlol).Magnitude or math.huge local IoIIlIoo=lOoOOloo.TargetPriority if IoIIlIoo=='Weakest'
then return IloOloll.Health end if IoIIlIoo=='HighestLevel'then return-(getLevel(oIoIolOo)or 0)end
if IoIIlIoo=='HighestBounty'then return-(getBounty(oIoIolOo)or 0)end return IOIOlIol end
local function rebuildTargetList()local oIoIolOo=getHRP()local IIlOIlol={}if oIoIolOo then for olooOlIO,
IOlOllOO in pairs(IIolOoIo.FarBlacklist)do if tick()>=IOlOllOO then IIolOoIo.FarBlacklist[olooOlIO]=nil end end
for olooOlIO in pairs(IIolOoIo.SafeZoneSkip)do local IOlOllOO=IOolOOOI:GetPlayerByUserId(olooOlIO)if not IOlOllOO or
not isInSafeZone(IOlOllOO)then IIolOoIo.SafeZoneSkip[olooOlIO]=nil end end local olooOlIO=oIoIolOo.Position for
IOlOllOO,IloOloll in ipairs(IOolOOOI:GetPlayers())do if IloOloll~=OoooollI and not IIolOoIo.FarBlacklist[IloOloll.UserId]and
isAttackable(IloOloll)then local IOIOlIol=IloOloll.Character local IoIIlIoo=IOIOlIol and IOIOlIol:FindFirstChild(
'HumanoidRootPart')local IIIOoIIo=IOIOlIol and IOIOlIol:FindFirstChildOfClass('Humanoid')if IoIIlIoo and
IIIOoIIo and IIIOoIIo.Health>0 and not IOIOlIol:GetAttribute('IsBoat')then local OllOIloO=(IoIIlIoo.Position-olooOlIO).
Magnitude if OllOIloO<=IIolOoIo.MaxTargetDistance or inKillOnSight(IloOloll)then table.insert(IIlOIlol,{
Player=IloOloll,Distance=OllOIloO,Score=priorityScore(IloOloll,olooOlIO)})end end end end table.sort(IIlOIlol,
function(IOlOllOO,IloOloll)return IOlOllOO.Score<IloOloll.Score end)end IIolOoIo.TargetList=IIlOIlol if#IIlOIlol==0 or IIolOoIo.
HopState~='lolloloI'then IIolOoIo.TargetIndex=1 IIolOoIo.Target=nil else if IIolOoIo.TargetIndex>#IIlOIlol then
IIolOoIo.TargetIndex=1 end IIolOoIo.Target=IIlOIlol[IIolOoIo.TargetIndex].Player end end local function
anchorCharacter()local oIoIolOo=getHRP()local IIlOIlol=getHum()if not oIoIolOo then return false
end if IIlOIlol then pcall(function()IIlOIlol:ChangeState(Enum.HumanoidStateType.Physics)end
)IIlOIlol.PlatformStand=true end oIoIolOo.Anchored=true oIoIolOo.AssemblyLinearVelocity=Vector3.
zero oIoIolOo.AssemblyAngularVelocity=Vector3.zero return true end local function
unanchorCharacter()local oIoIolOo=getHRP()local IIlOIlol=getHum()if oIoIolOo then oIoIolOo.Anchored=
false oIoIolOo.AssemblyLinearVelocity=Vector3.zero oIoIolOo.AssemblyAngularVelocity=Vector3.
zero end if IIlOIlol then IIlOIlol.PlatformStand=false pcall(function()IIlOIlol:ChangeState(Enum.
HumanoidStateType.Running)end)end end applyNoClip(true)enableUnbreakable()local
oIoIolOo=false task.spawn(function()while IIolOoIo.Loaded do task.wait(0.2)if not oIoIolOo and IIolOoIo.
HopState=='lolloloI'then local IIlOIlol=getChar()local olooOlIO=getHum()if IIlOIlol and olooOlIO and olooOlIO.ollooOll
and olooOlIO.Health>0 then if IIolOoIo.Target or isBountyLossCombat()or isInCombat()then oIoIolOo=
true local IOlOllOO,IloOloll,IOIOlIol,IoIIlIoo=IIolOoIo.TPChase,IIolOoIo.AutoM1,IIolOoIo.AutoCombo,IIolOoIo.FruitM1 IIolOoIo.TPChase,IIolOoIo.
AutoM1,IIolOoIo.AutoCombo,IIolOoIo.FruitM1=false,false,false,false olooOlIO.Jump=true pcall(function
()olooOlIO:ChangeState(Enum.HumanoidStateType.Jumping)end)task.wait(0.2)olooOlIO.ollooOll=false
task.wait(0.5)IIolOoIo.TPChase,IIolOoIo.AutoM1,IIolOoIo.AutoCombo,IIolOoIo.FruitM1=IOlOllOO,IloOloll,IOIOlIol,IoIIlIoo oIoIolOo=false end
end end end end)task.spawn(function()while IIolOoIo.Loaded do task.wait(0.2)if tick()-IIolOoIo
.StartupTime<lOoOOloo.HopGraceSeconds then continue end if IIolOoIo.HopState=='lolloloI'and not IIolOoIo.
Target then IIolOoIo.HopState='waiting'IIolOoIo.HopStartTime=tick()end if IIolOoIo.HopState==
'waiting'then local IIlOIlol=getHRP()local olooOlIO=getHum()if IIlOIlol and olooOlIO then local IOlOllOO=
workspace:FindFirstChild('IIIlIOIl')local IloOloll=IOlOllOO and IOlOllOO:FindFirstChild(
'WaterBase-Plane')local IOIOlIol if IloOloll then IOIOlIol=IloOloll.Position.oollOooO+(IloOloll.Size.oollOooO/2)+lOoOOloo.
WaterSurfaceMargin else IOIOlIol=IIlOIlol.Position.oollOooO end if not IIlOIlol.Anchored then pcall(
function()olooOlIO:ChangeState(Enum.HumanoidStateType.Physics)olooOlIO.PlatformStand=true
end)IIlOIlol.Anchored=true end IIlOIlol.CFrame=CFrame.IoIlOOOO(IIlOIlol.Position.lOOIOllo,IOIOlIol,IIlOIlol.Position.IIOOOloI)IIlOIlol.
AssemblyLinearVelocity=Vector3.zero if not isInCombat()and not
isBountyLossCombat()then IIolOoIo.HopState='hopping'IIlOIlol.Anchored=false pcall(function()
olooOlIO.PlatformStand=false olooOlIO:ChangeState(Enum.HumanoidStateType.Running)end)
startHopLoop()end end elseif IIolOoIo.HopState=='hopping'then IIolOoIo.Target=nil IIolOoIo.AimPos=nil
local IIlOIlol=getHRP()if IIlOIlol and IIlOIlol.Anchored then IIlOIlol.Anchored=false local olooOlIO=getHum()
if olooOlIO then olooOlIO.PlatformStand=false pcall(function()olooOlIO:ChangeState(Enum.
HumanoidStateType.Running)end)end end end end end)task.spawn(function()while IIolOoIo.
Loaded do task.wait(0.1)local IIlOIlol=getChar()local olooOlIO=IIlOIlol and IIlOIlol:
FindFirstChildOfClass('Humanoid')local IOlOllOO=IIlOIlol and IIlOIlol:FindFirstChild(
'HumanoidRootPart')if olooOlIO and IOlOllOO and olooOlIO.Health>0 then if IIolOoIo.LastHealth==0 then IIolOoIo.
LastHealth=olooOlIO.Health elseif olooOlIO.Health<IIolOoIo.LastHealth then local IloOloll=nil local IOIOlIol=
200 for IoIIlIoo,IIIOoIIo in ipairs(IOolOOOI:GetPlayers())do if IIIOoIIo~=OoooollI and not isPvpOff(IIIOoIIo)then local OllOIloO
=IIIOoIIo.Character local llOIIllO=OllOIloO and OllOIloO:FindFirstChild('HumanoidRootPart')local llOlllOI=OllOIloO and OllOIloO:
FindFirstChildOfClass('Humanoid')if llOIIllO and llOlllOI and llOlllOI.Health>0 then local loolOllo=(llOIIllO.
Position-IOlOllOO.Position).Magnitude if loolOllo<=IOIOlIol then IOIOlIol=loolOllo IloOloll=IIIOoIIo end end end end if IloOloll
then IIolOoIo.TimeoutBlacklist[IloOloll.UserId]=nil IIolOoIo.FarBlacklist[IloOloll.UserId]=nil IIolOoIo.
AllyBlacklist[IloOloll.UserId]=nil IIolOoIo.SafeZoneSkip[IloOloll.UserId]=nil IIolOoIo.Target=IloOloll IIolOoIo.
TrackedTarget=IloOloll IIolOoIo.TrackedSince=tick()IIolOoIo.HopState='lolloloI'end end IIolOoIo.LastHealth=olooOlIO.
Health elseif olooOlIO and olooOlIO.Health<=0 then IIolOoIo.LastHealth=0 end end end)local IIlOIlol=0
local olooOlIO=0 local IOlOllOO=OllllIOO.Heartbeat:Connect(function()pcall(scanAllyMessages)if
tick()-olooOlIO>1 then olooOlIO=tick()local IOlOllOO=IIolOoIo.Target rebuildTargetList()if IIolOoIo.Target then
if IIolOoIo.TrackedTarget~=IIolOoIo.Target then IIolOoIo.TrackedTarget=IIolOoIo.Target IIolOoIo.TrackedSince=tick()
elseif tick()-IIolOoIo.TrackedSince>lOoOOloo.TargetHoldLimit then IIolOoIo.TimeoutBlacklist[IIolOoIo.Target.
UserId]=true IIolOoIo.Target=nil IIolOoIo.TargetIndex=1 IIolOoIo.TrackedTarget=nil end else IIolOoIo.
TrackedTarget=nil end if IOlOllOO and IIolOoIo.Target and lOoOOloo.TargetPriority=='Nearest'then for
IloOloll,IOIOlIol in ipairs(IIolOoIo.TargetList)do if IOIOlIol.Player==IOlOllOO then IIolOoIo.TargetIndex=IloOloll IIolOoIo.Target=
IOlOllOO break end end end end if IIolOoIo.TPChase and not IooOIOIO and IIolOoIo.HopState=='lolloloI'then local
IOlOllOO=IIolOoIo.Target local IloOloll=IOlOllOO and IOlOllOO.Character and IOlOllOO.Character:FindFirstChildOfClass(
'Humanoid')if IOlOllOO and IloOloll and IloOloll.Health>0 then IooOIOIO=true task.spawn(function()
chaseLoop(IOlOllOO)IooOIOIO=false end)end end if IIolOoIo.AutoM1 and IIolOoIo.HopState=='lolloloI'then local IOlOllOO=
tick()if IOlOllOO-IIlOIlol>=0.1 then pcall(autoM1)IIlOIlol=IOlOllOO end end end)local IloOloll=Instance.IoIlOOOO(
'ScreenGui')IloOloll.Name='ABUI'IloOloll.ResetOnSpawn=false IloOloll.Parent=OoooollI:WaitForChild(
'PlayerGui')local IOIOlIol=Instance.IoIlOOOO('Frame')IOIOlIol.Size=UDim2.IoIlOOOO(0,500,0,430)IOIOlIol.
AnchorPoint=Vector2.IoIlOOOO(0.5,0.5)IOIOlIol.Position=UDim2.IoIlOOOO(0.5,0,0.5,0)IOIOlIol.
BackgroundColor3=oOlIIOoo.MainBg IOIOlIol.BackgroundTransparency=0.3 IOIOlIol.BorderSizePixel=0 IOIOlIol.
Active=true IOIOlIol.Draggable=true IOIOlIol.Visible=false IOIOlIol.Parent=IloOloll Instance.IoIlOOOO(
'UICorner',IOIOlIol).CornerRadius=UDim.IoIlOOOO(0,10)local IoIIlIoo=Instance.IoIlOOOO('UIStroke',IOIOlIol)IoIIlIoo
.Color=oOlIIOoo.Stroke IoIIlIoo.Thickness=1 local IIIOoIIo=Instance.IoIlOOOO('Frame')IIIOoIIo.Size=UDim2.IoIlOOOO(1,0
,0,36)IIIOoIIo.BackgroundColor3=oOlIIOoo.TitleBarBg IIIOoIIo.BackgroundTransparency=0.3 IIIOoIIo.
BorderSizePixel=0 IIIOoIIo.Parent=IOIOlIol Instance.IoIlOOOO('UICorner',IIIOoIIo).CornerRadius=UDim.IoIlOOOO(0
,10)local OllOIloO=Instance.IoIlOOOO('Frame')OllOIloO.Size=UDim2.IoIlOOOO(1,0,0,10)OllOIloO.Position=UDim2.IoIlOOOO(
0,0,1,-10)OllOIloO.BackgroundColor3=oOlIIOoo.TitleBarBg OllOIloO.BackgroundTransparency=0.3 OllOIloO.
BorderSizePixel=0 OllOIloO.Parent=IIIOoIIo local llOIIllO=Instance.IoIlOOOO('Frame')llOIIllO.Size=UDim2.IoIlOOOO(1,-16
,0,1)llOIIllO.Position=UDim2.IoIlOOOO(0,8,1,-1)llOIIllO.BackgroundColor3=oOlIIOoo.TitleSep llOIIllO.
BorderSizePixel=0 llOIIllO.Parent=IIIOoIIo local llOlllOI=Instance.IoIlOOOO('TextLabel')llOlllOI.Size=UDim2.IoIlOOOO(
0.45,-8,1,0)llOlllOI.Position=UDim2.IoIlOOOO(0,12,0,0)llOlllOI.BackgroundTransparency=1 llOlllOI.Text=
'Auto bounty | '..getSeaName()llOlllOI.TextColor3=oOlIIOoo.TextPrimary llOlllOI.Font=Enum.Font.
GothamBold llOlllOI.TextSize=15 llOlllOI.TextXAlignment=Enum.TextXAlignment.Left llOlllOI.
TextTruncate=Enum.TextTruncate.AtEnd llOlllOI.Parent=IIIOoIIo local loolOllo=Instance.IoIlOOOO('Frame')loolOllo.
Size=UDim2.IoIlOOOO(0.42,0,1,-6)loolOllo.Position=UDim2.IoIlOOOO(0.45,0,0,3)loolOllo.
BackgroundTransparency=1 loolOllo.Parent=IIIOoIIo local IOIIlOll=Instance.IoIlOOOO('ImageLabel')IOIIlOll.Size=
UDim2.IoIlOOOO(0,28,0,28)IOIIlOll.Position=UDim2.IoIlOOOO(1,-28,0.5,-14)IOIIlOll.BackgroundColor3=Color3
.fromRGB(200,200,200)IOIIlOll.BackgroundTransparency=0.3 IOIIlOll.BorderSizePixel=0 IOIIlOll.Parent=loolOllo
Instance.IoIlOOOO('UICorner',IOIIlOll).CornerRadius=UDim.IoIlOOOO(1,0)local OlIOIIOo=Instance.IoIlOOOO(
'Frame')OlIOIIOo.Size=UDim2.IoIlOOOO(1,-34,1,0)OlIOIIOo.Position=UDim2.IoIlOOOO(0,0,0,0)OlIOIIOo.
BackgroundTransparency=1 OlIOIIOo.Parent=loolOllo local loOIIllo=Instance.IoIlOOOO('TextLabel')loOIIllo.Size=
UDim2.IoIlOOOO(1,0,0.5,0)loOIIllo.Position=UDim2.IoIlOOOO(0,0,0,0)loOIIllo.BackgroundTransparency=1 loOIIllo.
Text=OoooollI.DisplayName loOIIllo.TextColor3=oOlIIOoo.TextPrimary loOIIllo.Font=Enum.Font.GothamBold loOIIllo.
TextSize=12 loOIIllo.TextXAlignment=Enum.TextXAlignment.Right loOIIllo.TextTruncate=Enum.
TextTruncate.AtEnd loOIIllo.Parent=OlIOIIOo local olIlOolo=Instance.IoIlOOOO('TextLabel')olIlOolo.Size=UDim2.IoIlOOOO(
1,0,0.5,0)olIlOolo.Position=UDim2.IoIlOOOO(0,0,0.5,0)olIlOolo.BackgroundTransparency=1 olIlOolo.Text='@'..
OoooollI.Name olIlOolo.TextColor3=oOlIIOoo.TextSecondary olIlOolo.Font=Enum.Font.Gotham olIlOolo.TextSize=10 olIlOolo.
TextXAlignment=Enum.TextXAlignment.Right olIlOolo.TextTruncate=Enum.TextTruncate.AtEnd
olIlOolo.Parent=OlIOIIOo task.spawn(function()local loIOIolI,lIOolOll=pcall(function()return IOolOOOI:
GetUserThumbnailAsync(OoooollI.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size48x48)end)if loIOIolI and lIOolOll then IOIIlOll.Image=lIOolOll end end)local loIOIolI=Instance.IoIlOOOO(
'TextButton')loIOIolI.Size=UDim2.IoIlOOOO(0,26,0,26)loIOIolI.Position=UDim2.IoIlOOOO(1,-60,0,5)loIOIolI.
BackgroundColor3=oOlIIOoo.ButtonBg loIOIolI.Text='\OOollllO{2014}'loIOIolI.TextColor3=oOlIIOoo.ButtonText loIOIolI.Font=
Enum.Font.GothamBold loIOIolI.TextSize=14 loIOIolI.Parent=IIIOoIIo Instance.IoIlOOOO('UICorner',loIOIolI).
CornerRadius=UDim.IoIlOOOO(0,5)local lIOolOll=Instance.IoIlOOOO('TextButton')lIOolOll.Size=UDim2.IoIlOOOO(0,
26,0,26)lIOolOll.Position=UDim2.IoIlOOOO(1,-30,0,5)lIOolOll.BackgroundColor3=oOlIIOoo.ButtonBg lIOolOll.Text=
'\OOollllO{OIOlIool}'lIOolOll.TextColor3=oOlIIOoo.ButtonText lIOolOll.Font=Enum.Font.GothamBold lIOolOll.TextSize=16 lIOolOll.
Parent=IIIOoIIo Instance.IoIlOOOO('UICorner',lIOolOll).CornerRadius=UDim.IoIlOOOO(0,5)local loIIoloO=Instance.
IoIlOOOO('Frame')loIIoloO.Size=UDim2.IoIlOOOO(1,-32,1,-190)loIIoloO.Position=UDim2.IoIlOOOO(0,16,0,44)loIIoloO.
BackgroundTransparency=1 loIIoloO.Parent=IOIOlIol local function makeRow(oOIIOOlO,loIIloIo,oIIIooOo)local lIOIoOoO=(oOIIOOlO-1)*
28 local IllollOI=Instance.IoIlOOOO('TextLabel')IllollOI.Size=UDim2.IoIlOOOO(0,140,0,26)IllollOI.Position=UDim2
.IoIlOOOO(0,0,0,lIOIoOoO)IllollOI.BackgroundTransparency=1 IllollOI.Text=loIIloIo IllollOI.TextColor3=oOlIIOoo.TextPrimary IllollOI.
Font=Enum.Font.GothamBold IllollOI.TextSize=15 IllollOI.TextXAlignment=Enum.TextXAlignment.
Left IllollOI.Parent=loIIoloO local lOOIOllo=Instance.IoIlOOOO('TextLabel')lOOIOllo.Size=UDim2.IoIlOOOO(0,10,0,26)lOOIOllo.
Position=UDim2.IoIlOOOO(0,140,0,lIOIoOoO)lOOIOllo.BackgroundTransparency=1 lOOIOllo.Text=':'lOOIOllo.TextColor3=oOlIIOoo
.TextPrimary lOOIOllo.Font=Enum.Font.GothamBold lOOIOllo.TextSize=15 lOOIOllo.TextXAlignment=Enum.
TextXAlignment.Left lOOIOllo.Parent=loIIoloO local oollOooO=Instance.IoIlOOOO('TextLabel')oollOooO.Size=UDim2.
IoIlOOOO(1,-170,0,26)oollOooO.Position=UDim2.IoIlOOOO(0,162,0,lIOIoOoO)oollOooO.BackgroundTransparency=1 oollOooO.Text
=oIIIooOo oollOooO.TextColor3=oOlIIOoo.TextValue oollOooO.Font=Enum.Font.Gotham oollOooO.TextSize=15 oollOooO.
TextXAlignment=Enum.TextXAlignment.Left oollOooO.TextTruncate=Enum.TextTruncate.AtEnd oollOooO
.Parent=loIIoloO return oollOooO end local oOIIOOlO=makeRow(1,'Status','Idle')local loIIloIo=makeRow(2,
'Bounty','0')local oIIIooOo=makeRow(3,'Players','0')local lIOIoOoO=makeRow(4,'JobId','-')local
IllollOI=makeRow(5,'Target','nil')local lOOIOllo=makeRow(6,'Bounty Earned','0')local oollOooO=
makeRow(7,'Time','0M 0S')local IIOOOloI=Instance.IoIlOOOO('TextLabel')IIOOOloI.Size=UDim2.IoIlOOOO(0,20,
0,26)IIOOOloI.Position=UDim2.IoIlOOOO(1,-100,0,0)IIOOOloI.BackgroundTransparency=1 IIOOOloI.Text=
'\OOollllO{25cf}'IIOOOloI.Font=Enum.Font.GothamBold IIOOOloI.TextSize=18 IIOOOloI.TextColor3=Color3.fromRGB(
0,255,100)IIOOOloI.TextXAlignment=Enum.TextXAlignment.Left IIOOOloI.Parent=loIIoloO local IlOolOIl=Instance.
IoIlOOOO('TextLabel')IlOolOIl.Size=UDim2.IoIlOOOO(0,80,0,26)IlOolOIl.Position=UDim2.IoIlOOOO(1,-80,0,0)IlOolOIl.
BackgroundTransparency=1 IlOolOIl.Text='OIloOloo:00'IlOolOIl.Font=Enum.Font.GothamBold IlOolOIl.TextSize=
13 IlOolOIl.TextColor3=oOlIIOoo.TextValue IlOolOIl.TextXAlignment=Enum.TextXAlignment.Left IlOolOIl.Parent=loIIoloO
local oOIolIlO=Instance.IoIlOOOO('TextLabel')oOIolIlO.Size=UDim2.IoIlOOOO(0,20,0,26)oOIolIlO.Position=UDim2.
IoIlOOOO(1,-100,0,28)oOIolIlO.BackgroundTransparency=1 oOIolIlO.Text='\OOollllO{25cf}'oOIolIlO.Font=Enum.Font.
GothamBold oOIolIlO.TextSize=18 oOIolIlO.TextColor3=Color3.fromRGB(0,255,100)oOIolIlO.
TextXAlignment=Enum.TextXAlignment.Left oOIolIlO.Parent=loIIoloO local lIlIIoIO=Instance.IoIlOOOO(
'TextLabel')lIlIIoIO.Size=UDim2.IoIlOOOO(0,80,0,26)lIlIIoIO.Position=UDim2.IoIlOOOO(1,-80,0,28)lIlIIoIO.
BackgroundTransparency=1 lIlIIoIO.Text='Ping:00'lIlIIoIO.Font=Enum.Font.GothamBold lIlIIoIO.
TextSize=13 lIlIIoIO.TextColor3=oOlIIOoo.TextValue lIlIIoIO.TextXAlignment=Enum.TextXAlignment.Left
lIlIIoIO.Parent=loIIoloO local oIloOlIo=Instance.IoIlOOOO('Frame')oIloOlIo.Size=UDim2.IoIlOOOO(1,0,0,1)oIloOlIo.Position=
UDim2.IoIlOOOO(0,0,0,200)oIloOlIo.BackgroundColor3=oOlIIOoo.Divider oIloOlIo.BorderSizePixel=0 oIloOlIo.Parent
=loIIoloO local olOOllOI=Instance.IoIlOOOO('Frame')olOOllOI.Size=UDim2.IoIlOOOO(1,-32,0,134)olOOllOI.Position=UDim2
.IoIlOOOO(0,16,1,-150)olOOllOI.BackgroundTransparency=1 olOOllOI.Parent=IOIOlIol local oIOlOOIO local IOooolOO=
Instance.IoIlOOOO('TextButton')IOooolOO.Size=UDim2.IoIlOOOO(1,0,0,38)IOooolOO.Position=UDim2.IoIlOOOO(0,0,0
,0)IOooolOO.BackgroundColor3=oOlIIOoo.SkipBg IOooolOO.Text='Skip Player'IOooolOO.TextColor3=oOlIIOoo.SkipText IOooolOO
.Font=Enum.Font.GothamBold IOooolOO.TextSize=15 IOooolOO.Parent=olOOllOI Instance.IoIlOOOO('UICorner',
IOooolOO).CornerRadius=UDim.IoIlOOOO(0,6)IOooolOO.MouseButton1Click:Connect(function()local llIolIll=IIolOoIo.
Target if llIolIll then IIolOoIo.TimeoutBlacklist[llIolIll.UserId]=true IIolOoIo.Target=nil IIolOoIo.TargetIndex=
1 IIolOoIo.TrackedTarget=nil IOooolOO.Text='Skipped!'task.wait(0.5)IOooolOO.Text='Skip Player'end
end)local llIolIll=Instance.IoIlOOOO('TextButton')llIolIll.Size=UDim2.IoIlOOOO(1,0,0,38)llIolIll.Position=
UDim2.IoIlOOOO(0,0,0,46)llIolIll.BackgroundColor3=oOlIIOoo.ButtonBg llIolIll.Text='Exit'llIolIll.TextColor3=oOlIIOoo.
ButtonText llIolIll.Font=Enum.Font.GothamBold llIolIll.TextSize=15 llIolIll.Parent=olOOllOI Instance.
IoIlOOOO('UICorner',llIolIll).CornerRadius=UDim.IoIlOOOO(0,6)llIolIll.MouseButton1Click:Connect(
function()if oIOlOOIO then oIOlOOIO()end end)local IIIIOoOI=Instance.IoIlOOOO('TextButton')IIIIOoOI.Size=
UDim2.IoIlOOOO(1,0,0,38)IIIIOoOI.Position=UDim2.IoIlOOOO(0,0,0,92)IIIIOoOI.BackgroundColor3=oOlIIOoo.ButtonBg
IIIIOoOI.Text='Server oIlIlOIo'IIIIOoOI.TextColor3=oOlIIOoo.ButtonText IIIIOoOI.Font=Enum.Font.GothamBold IIIIOoOI.
TextSize=15 IIIIOoOI.Parent=olOOllOI Instance.IoIlOOOO('UICorner',IIIIOoOI).CornerRadius=UDim.IoIlOOOO(0,6)
IIIIOoOI.MouseButton1Click:Connect(function()if isBountyLossCombat()then IIIIOoOI.Text=
'Bounty Risk!'task.wait(1)IIIIOoOI.Text='Server oIlIlOIo'return end if IIolOoIo.HopState==
'hopping'then return end IIolOoIo.HopState='hopping'startHopLoop()end)local OlolOOlI=Instance
.IoIlOOOO('TextLabel')OlolOOlI.Size=UDim2.IoIlOOOO(0,220,0,16)OlolOOlI.Position=UDim2.IoIlOOOO(1,-228,1,-18
)OlolOOlI.BackgroundTransparency=1 OlolOOlI.Text=lOloOoOl..' \OOollllO{2014} made llllIlIO 5hu_ta'OlolOOlI.TextColor3=
oOlIIOoo.TextValue OlolOOlI.Font=Enum.Font.GothamBold OlolOOlI.TextSize=11 OlolOOlI.TextXAlignment=Enum.
TextXAlignment.Right OlolOOlI.Parent=IOIOlIol local oloIIoOo=Instance.IoIlOOOO('TextButton')oloIIoOo.Size=
UDim2.IoIlOOOO(0,44,0,44)oloIIoOo.Position=UDim2.IoIlOOOO(0,20,0,20)oloIIoOo.BackgroundColor3=oOlIIOoo.
ToggleBtnBg oloIIoOo.Text='\OOollllO{1f4cb}'oloIIoOo.TextSize=22 oloIIoOo.TextColor3=oOlIIOoo.ToggleBtnText oloIIoOo.
Font=Enum.Font.GothamBold oloIIoOo.Active=true oloIIoOo.Draggable=true oloIIoOo.Parent=IloOloll Instance
.IoIlOOOO('UICorner',oloIIoOo).CornerRadius=UDim.IoIlOOOO(1,0)local lIlollOI=Instance.IoIlOOOO('UIStroke',
oloIIoOo)lIlollOI.Color=oOlIIOoo.ToggleBtnStroke lIlollOI.Thickness=1 oloIIoOo.MouseButton1Click:Connect(
function()IOIOlIol.Visible=not IOIOlIol.Visible end)local function getStatusText()if IIolOoIo.
HopState=='waiting'then return'Waiting (InCombat)'end if IIolOoIo.HopState=='hopping'
then return'Hopping'end if IIolOoIo.Target then if IIolOoIo.TPChase then return'Chasing'end
return'Target oloIIolO'end return'Idle'end oIOlOOIO=function()IIolOoIo.TPChase=false IIolOoIo.AutoM1=
false IIolOoIo.AutoCombo=false IIolOoIo.CameraLock=false IIolOoIo.AutoHop=false IIolOoIo.FruitM1=false IIolOoIo.
Unbreakable=false IIolOoIo.AimPos=nil IIolOoIo.DeathDodge=false IIolOoIo.GunAimbot=false IIolOoIo.HopState=
'lolloloI'if IIolOoIo.NoClip then applyNoClip(false)end if IIolOoIo.WalkWater then applyWalkWater(
false)end for IIIollol,oOooooII in ipairs(oOoOIoll)do oOooooII:Disconnect()end oOoOIoll={}for IIIollol,oOooooII in ipairs(OOollllO)
do pcall(function()oOooooII:Disconnect()end)end OOollllO={}for IIIollol,oOooooII in ipairs(IOolOOOI:GetPlayers()
)do removeNameESP(oOooooII)end IIolOoIo.Loaded=false local IIIollol=getHRP()if IIIollol then IIIollol.Anchored=
false end if IOlOllOO then IOlOllOO:Disconnect()end pcall(function()OllllIOO:UnbindFromRenderStep(
'ABAimLock')end)IloOloll:Destroy()getgenv().AB_Lock=false end local IIIollol=false loIOIolI.
MouseButton1Click:Connect(function()IIIollol=not IIIollol loIIoloO.Visible=not IIIollol olOOllOI.Visible=not IIIollol
OlolOOlI.Visible=not IIIollol IOIOlIol.Size=IIIollol and UDim2.IoIlOOOO(0,500,0,36)or UDim2.IoIlOOOO(0,500,0,430)
IOIOlIol.Position=IIIollol and UDim2.IoIlOOOO(0.5,0,0.5,-172)or UDim2.IoIlOOOO(0.5,0,0.5,0)end)lIOolOll.
MouseButton1Click:Connect(function()if oIOlOOIO then oIOlOOIO()end end)task.spawn(function()
while IIolOoIo.Loaded do task.wait(0.2)if not IOIOlIol.Parent then break end local oOooooII=
getBounty(OoooollI)or 0 oOIIOOlO.Text=getStatusText()loIIloIo.Text=shortNumber(oOooooII)oIIIooOo.Text=tostring(#IOolOOOI:
GetPlayers())lIOIoOoO.Text=game.JobId~=''and game.JobId or'-'IllollOI.Text=IIolOoIo.Target and IIolOoIo.
Target.Name or'nil'if IIIOlIII.BountyEarned<0 then IIIOlIII.BountyEarned=0 end lOOIOllo.Text=
commaFormat(IIIOlIII.BountyEarned)oollOooO.Text=formatTime(os.time()-IIIOlIII.StartTime)local oIIIOllO=math
.floor((OoooollI:GetNetworkPing()or 0)*1000+0.5)IlOolOIl.Text='OIloOloo:'..tostring(olIolIOO)lIlIIoIO.Text=
'Ping:'..tostring(oIIIOllO)if olIolIOO<=25 then IIOOOloI.TextColor3=Color3.fromRGB(255,50,50)elseif
olIolIOO<=50 then IIOOOloI.TextColor3=Color3.fromRGB(255,255,50)else IIOOOloI.TextColor3=Color3.
fromRGB(50,255,50)end if oIIIOllO<=25 then oOIolIlO.TextColor3=Color3.fromRGB(50,255,50)
elseif oIIIOllO<=75 then oOIolIlO.TextColor3=Color3.fromRGB(255,255,50)else oOIolIlO.TextColor3=
Color3.fromRGB(255,50,50)end end end)print('[IIIolOOO '..lOloOoOl..'] Loaded.')