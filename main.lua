local success, err = pcall(function()
local _j1 = (1+1==2) and true; if not _j1 then local _dummy = function() return end _dummy() end
local a='v1.3(Beta release)'local b=getgenv().AB_Config or{}local c={
AutoJoinTeam=b.AutoJoinTeam or'Pirates',LevelTolerance=0.25,ComboOrder={
(function() local t={ 75, 110, 108, 109, 121, 110, 115, 108 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),'Fruit','Gun','Sword'},SkillKeys=b.SkillKeys or{Fighting={'Z','X','C'
},Fruit={'Z','X','C','V','F'},Gun={'Z','X'},Sword={'Z','X'}},Theme=b.Theme or
'dark',ChaseSpeed=250,SkillInterval=0.22,EquipWait=0.3,SkillMaxRange=300,
AimPosUpdateRate=0.03,TargetPriority='Nearest',KillOnSightList={},AntiAFK=true,
AutoRejoin=true,DebugLog=false,SkillCooldowns={Fighting={0.5,1.2,1.8},Fruit={1,2
,3,5,6},Gun={1.5,3},Sword={0.5,1.5}},AutoTPThreshold=1000,AutoTPCooldown=5,
TargetHoldLimit=120,HopCountdown=5,RiseHeight=10000,RiseSpeed=250,
HopTeleportWait=2,UnderwaterYThreshold=-100,BuddhaFastRange=50000,
FruitM1Interval=0.1,V3ActivationRange=100,HopGraceSeconds=5,WaterSurfaceMargin=
10,OrbitSpeedPercent=50,CloseChaseRange=300,CloseChaseMultiplier=1.25}local d={}
for e,f in pairs(c)do d[e]=f end local e={dark={MainBg=Color3.fromRGB(30,30,35),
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
180,190),ToggleBtnText=Color3.fromRGB(20,20,30)}}local f=e[d.Theme]or e.dark
local function getSeaName()local g=game.PlaceId if g==2753915549 or g==
85211729168715 then return(function() local t={ 75, 110, 119, 120, 121, 37, 88, 106, 102 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end if g==4442272183 or g==79091703265657
then return(function() local t={ 88, 106, 104, 116, 115, 105, 37, 88, 106, 102 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end if g==7449423635 or g==100117331123089 then return
(function() local t={ 89, 109, 110, 119, 105, 37, 88, 106, 102 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end return(function() local t={ 90, 115, 112, 115, 116, 124, 115, 37, 88, 106, 102 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end local g=game[(("Get".."Service"))](game, ("Pla".."yers"))local h=
game[(("Get".."Service"))](game, ((function() local t={ 87, 106, 117, 113, 110, 104, 102, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()..(function() local t={ 106, 105, 88, 121, 116, 119, 102, 108, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()))local i=game[(("Get".."Service"))](game, ("TweenS".."ervice"))local
j=game[(("Get".."Service"))](game, ("RunSe".."rvice"))local k=game[(("Get".."Service"))](game, ((function() local t={ 91, 110, 119, 121, 122, 102, 113, 78, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()..(function() local t={ 117, 122, 121, 82, 102, 115, 102, 108, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()))
local l=game[(("Get".."Service"))](game, ("Telepor"..(function() local t={ 121, 88, 106, 119, 123, 110, 104, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()))local m=game[(("Get".."Service"))](game, ("Virtu".."alUser"))
local n=g.LocalPlayer local o=unpack or table.unpack if getgenv().AB_Lock then
local p=n:FindFirstChild((function() local t={ 85, 113, 102, 126, 106, 119, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if p and p:FindFirstChild('ABUI')then warn(
'[AB '..a..'] Already running.')return end getgenv().AB_Lock=false end getgenv()
.AB_Lock=true do local p=n:FindFirstChild((function() local t={ 85, 113, 102, 126, 106, 119, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if p then for q,r in
ipairs(p:GetChildren())do if r.Name:match('^AB')then pcall(function()r:Destroy()
end)end end end end local p={Loaded=true,StartupTime=tick(),TPChase=true,AutoM1=
true,CameraLock=true,AutoCombo=true,AutoHop=false,FruitM1=true,Unbreakable=true,
NoClip=false,WalkWater=true,Target=nil,TargetIndex=1,TargetList={},FarBlacklist=
{},AllyBlacklist={},SafeZoneSkip={},TimeoutBlacklist={},ChaseSpeed=d.ChaseSpeed,
OrbitRadius=46.875,OrbitHeight=16,AttackRange=187.5,BuddhaRange=1000,
MaxTargetDistance=75000,MinFlyHeight=40,RequireOutsideSafeZone=true,RequirePvpOn
=true,RequireLevelRange=true,ComboIndex=1,CurrentComboWeapon=nil,AimPos=nil,
HopMinBounty=30000000,HopScanDepth=100,HopState='off',HopStartTime=0,
LastAutoTeleport=0,TrackedTarget=nil,TrackedSince=0,DeathDodge=true,GunAimbot=
true,LastHealth=0}local q={StartTime=os.time(),StartBounty=0,LastBounty=0,
BountyEarned=0,TotalKills=0}local r={Fighting={},Fruit={},Gun={},Sword={}}local
s local t={}local u={}local v={}local function log(...)if d.DebugLog then print(
'[AB '..a..']',...)end end local function getChar()return n.Character end
local function getHRP()return getChar()and getChar():FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())end local function getHum()return getChar()and getChar():
FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())end local function safeSetCFrame(w,x)w.CFrame=x
w.AssemblyLinearVelocity=Vector3.zero w.AssemblyAngularVelocity=Vector3.zero end
local function getRemotes()local w=h:FindFirstChild('Remotes')if not w then
return nil,nil end return w:FindFirstChild('CommF_'),w:FindFirstChild('CommE')
end local function commaFormat(w)w=math.floor(tonumber(w)or 0)local x=tostring(w
)local y repeat x,y=x:gsub('^(-?%d+)(%d%d%d)','%1,%2')until y==0 return x end
local function shortNumber(w)w=tonumber(w)or 0 if w>=1e9 then return string.
format('%.1fB',w/1e9)end if w>=1e6 then return string.format('%.1fM',w/1e6)end
if w>=1e3 then return string.format('%.1fK',w/1e3)end return tostring(math.
floor(w))end local function formatTime(w)local x=math.floor(w/3600)local y=math.
floor((w%3600)/60)local z=w%60 if x>0 then return string.format((function() local t={ 42, 105, 77, 37, 42, 105, 82, 37, 42, 105, 88 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),x,
y,z)end return string.format('%dM %dS',y,z)end local function getBounty(w)local
x=w:FindFirstChild((function() local t={ 113, 106, 102, 105, 106, 119, 120, 121, 102, 121, 120 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if x then local y=x:FindFirstChild(
(function() local t={ 71, 116, 122, 115, 121, 126, 52, 77, 116, 115, 116, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if y and y:IsA((function() local t={ 91, 102, 113, 122, 106, 71, 102, 120, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return y.Value end end local y=w:
FindFirstChild('Data')local z=y and y:FindFirstChild('Bounty')if z and z:IsA(
(function() local t={ 91, 102, 113, 122, 106, 71, 102, 120, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return z.Value end return 0 end local function getLevel(w)local
x=w:FindFirstChild('Data')local y=x and x:FindFirstChild('Level')if y then
return y.Value end return w:GetAttribute('Level')end local function getBeli(w)
local x=w:FindFirstChild('Data')local y=x and x:FindFirstChild('Beli')if y then
return y.Value end return 0 end task.spawn(function()local w=n:WaitForChild(
(function() local t={ 70, 113, 113, 110, 102, 115, 104, 106, 90, 121, 110, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),5)if not w then return end local function hookRemote(x,y)if not x
then return end if x:IsA((function() local t={ 87, 106, 114, 116, 121, 106, 74, 123, 106, 115, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then x.OnClientEvent:Connect(y)else x.
Event:Connect(y)end end local x=w:FindFirstChild((function() local t={ 70, 113, 113, 110, 102, 115, 104, 106, 120 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if x then for y,z
in ipairs(x:GetChildren())do v[tonumber(z.Name)]=true end end hookRemote(w:
FindFirstChild((function() local t={ 84, 115, 70, 113, 113, 110, 102, 115, 104, 106, 88, 121, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()),function(y,z)if y==n then v[z.UserId]=true end
if z==n then v[y.UserId]=true end end)hookRemote(w:FindFirstChild(
(function() local t={ 84, 115, 70, 113, 113, 110, 102, 115, 104, 106, 74, 115, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()),function(y,z)if y==n then v[z.UserId]=nil end if z==n then v[y.
UserId]=nil end end)end)local function dodgeDeath(w)local x=getHRP()local y=
getHum()if not(x and y and y.Health>0)then return end local z=x.CFrame local A=
tick()local B=j.Heartbeat:Connect(function()if tick()-A>w or y.Health<=0 then
conn:Disconnect()if y.Health>0 then x.CFrame=z x.AssemblyLinearVelocity=Vector3.
zero end return end x.CFrame=CFrame.new(z.Position.X,-199996.48,z.Position.Z)x.
AssemblyLinearVelocity=Vector3.zero end)end local function setupDeathDodge(w)if
not w then return end local x=w.ChildAdded:Connect(function(x)if not p.
DeathDodge then return end if x.Name==(function() local t={ 89, 119, 110, 105, 106, 115, 121, 76, 119, 102, 103, 95 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then task.spawn(function()
dodgeDeath(1.3)end)end end)table.insert(u,x)local y=w:FindFirstChildOfClass(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if y then local z=y.AnimationPlayed:Connect(function(z)if not p.
DeathDodge then return end local A=z.Animation if A and(z.Name==(function() local t={ 88, 102, 105, 105, 110, 100, 95, 100, 70, 121, 121, 102, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()
or(A.AnimationId and A.AnimationId:find('Saddi_Z')))then task.spawn(function()
dodgeDeath(1)end)end end)table.insert(u,z)end end n.CharacterAdded:Connect(
function(w)task.wait(1)if p.DeathDodge then setupDeathDodge(w)end end)if n.
Character then task.spawn(function()task.wait(1)if p.DeathDodge then
setupDeathDodge(n.Character)end end)end local function applyNoClip(w)if s then s
:Disconnect()s=nil end p.NoClip=w if not w then local x=getChar()if x then for y
,z in ipairs(x:GetDescendants())do if z:IsA((function() local t={ 71, 102, 120, 106, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then pcall(function()z.
CanCollide=true end)end end end return end s=j.Stepped:Connect(function()local x
=getChar()if not x then return end for y,z in ipairs(x:GetDescendants())do if z:
IsA((function() local t={ 71, 102, 120, 106, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then pcall(function()z.CanCollide=false end)end end end)end
local function applyWalkWater(w)p.WalkWater=w local x=workspace:FindFirstChild(
'Map')local y=x and x:FindFirstChild((function() local t={ 92, 102, 121, 106, 119, 71, 102, 120, 106, 50, 85, 113, 102, 115, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not y then return end
pcall(function()y.Size=w and Vector3.new(1000,112,1000)or Vector3.new(1000,80,
1000)end)end local function applyUnbreakable(w)if not w then return end pcall(
function()if w:GetAttribute((function() local t={ 90, 115, 103, 119, 106, 102, 112, 102, 103, 113, 106, 70, 113, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())~=true then w:SetAttribute(
(function() local t={ 90, 115, 103, 119, 106, 102, 112, 102, 103, 113, 106, 70, 113, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),true)end end)end local function enableUnbreakable()for w,x in
ipairs(t)do x:Disconnect()end t={}if not p.Unbreakable then return end
local function hook(w)if not w then return end applyUnbreakable(w)table.insert(t
,w:GetAttributeChangedSignal((function() local t={ 90, 115, 103, 119, 106, 102, 112, 102, 103, 113, 106, 70, 113, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()):Connect(function()if p.
Unbreakable then applyUnbreakable(w)end end))end if n.Character then hook(n.
Character)end table.insert(t,n.CharacterAdded:Connect(function(w)task.wait(0.3)
if p.Unbreakable then hook(w)end end))table.insert(t,workspace.ChildAdded:
Connect(function(w)if w.Name==n.Name and p.Unbreakable then hook(w)end end))
local w=workspace:FindFirstChild(n.Name)if w and p.Unbreakable then hook(w)end
end task.spawn(function()n.Idled:Connect(function()pcall(function()m:
CaptureController()m:ClickButton2(Vector2.new())end)end)while p.Loaded and d.
AntiAFK do task.wait(60)pcall(function()m:CaptureController()m:ClickButton2(
Vector2.new())end)pcall(function()k:SendKeyEvent(true,Enum.KeyCode.Space,false,
game)task.wait(0.05)k:SendKeyEvent(false,Enum.KeyCode.Space,false,game)end)end
end)g.PlayerRemoving:Connect(function(w)if w==n and d.AutoRejoin and p.Loaded
then pcall(function()l:Teleport(game.PlaceId,n,game.JobId)end)end end)local w={
Labels={},RiskLabels={},LastScan=0,ScanInterval=2}local function isVisibleChain(
x)local y=x while y and y~=game do if y:IsA((function() local t={ 76, 122, 110, 84, 103, 111, 106, 104, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())and not y.Visible then
return false end if y:IsA((function() local t={ 81, 102, 126, 106, 119, 72, 116, 113, 113, 106, 104, 121, 116, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())and not y.Enabled then return false
end y=y.Parent end return true end local function textMatchesInCombat(x)if type(
x)~='string'or#x==0 then return false end local y=x:lower()return y:find(
(function() local t={ 110, 115, 37, 104, 116, 114, 103, 102, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),1,true)~=nil or(y:find('combat',1,true)~=nil and#y<40)or x:find(
'\u{6226}\u{95d8}\u{4e2d}',1,true)~=nil or x:find('\u{4ea4}\u{6226}\u{4e2d}',1,
true)~=nil end local function textMatchesBountyRisk(x)if type(x)~='string'or#x==
0 then return false end local y=x:lower()return y:find('at risk',1,true)~=nil or
y:find((function() local t={ 103, 116, 122, 115, 121, 126, 37, 102, 121, 37, 119, 110, 120, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),1,true)~=nil or y:find((function() local t={ 109, 116, 115, 116, 119, 37, 102, 121, 37, 119, 110, 120, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),1,true)~=nil or(x
:find('\u{8cde}\u{91d1}',1,true)~=nil and(x:find('\u{5371}\u{967a}',1,true)~=nil
or x:find('\u{30ea}\u{30b9}\u{30af}',1,true)~=nil))end local function
scanInCombatLabels()local x=n:FindFirstChild((function() local t={ 85, 113, 102, 126, 106, 119, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not x then return
end w.Labels={}w.RiskLabels={}for y,z in ipairs(x:GetDescendants())do if(z:IsA(
(function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or z:IsA((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()))then local A=z.Text if textMatchesInCombat(A)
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
return end local A=n:FindFirstChild((function() local t={ 85, 113, 102, 126, 106, 119, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not A then return end for B,C
in ipairs(A:GetDescendants())do if(C:IsA((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or C:IsA((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()))and
isVisibleChain(C)and not x.Seen[C]then local D=C.Text:lower()if D:find(
(function() local t={ 104, 102, 115, 115, 116, 121, 37, 102, 121, 121, 102, 104, 112, 37, 117, 113, 102, 126, 106, 119, 120, 37, 110, 115, 37, 102, 37, 120, 102, 107, 106, 37, 127, 116, 115, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),1,true)or D:find(
'\u{30bb}\u{30fc}\u{30d5}\u{30be}\u{30fc}\u{30f3}\u{5185}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}'
,1,true)then x.Seen[C]=true p.SafeZoneSkip[z.UserId]=true p.Target=nil p.
TargetIndex=1 return end if D:find((function() local t={ 104, 102, 115, 115, 116, 121, 37, 102, 121, 121, 102, 104, 112, 37, 117, 113, 102, 126, 106, 119, 120, 37, 116, 115, 37, 121, 109, 106, 37, 120, 102, 114, 106, 37, 121, 106, 102, 114 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),1,
true)or D:find((function() local t={ 104, 102, 115, 115, 116, 121, 37, 102, 121, 121, 102, 104, 112, 37, 102, 113, 113, 110, 106, 105, 37, 117, 113, 102, 126, 106, 119, 120 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),1,true)or D:find(
'\u{540c}\u{3058}\u{30c1}\u{30fc}\u{30e0}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}'
,1,true)or D:find(
'\u{5473}\u{65b9}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}',1,true)then x
.Seen[C]=true if n.Team and z.Team and z.Team==n.Team then p.AllyBlacklist[z.
UserId]=true end p.Target=nil p.TargetIndex=1 return end end end end local y={}
local function removeNameESP(z)if z.Character and z.Character:FindFirstChild(
'Head')then local A=z.Character.Head:FindFirstChild((function() local t={ 70, 71, 83, 102, 114, 106, 74, 88, 85 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if A then A:
Destroy()end end if y[z]then for A,B in ipairs(y[z])do pcall(function()B:
Disconnect()end)end y[z]=nil end end local function addNameESP(z)if z==n then
return end removeNameESP(z)local function setup(A)local B=A:WaitForChild('Head',
5)local C=A:WaitForChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),5)local D=A:WaitForChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),
5)if not(B and C and D)then return end local E=B:FindFirstChild((function() local t={ 70, 71, 83, 102, 114, 106, 74, 88, 85 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if E
then E:Destroy()end local F=Instance.new((function() local t={ 71, 110, 113, 113, 103, 116, 102, 119, 105, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())F.Name=(function() local t={ 70, 71, 83, 102, 114, 106, 74, 88, 85 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()F.Size
=UDim2.new(0,200,0,30)F.StudsOffset=Vector3.new(0,3,0)F.AlwaysOnTop=true F.
Adornee=B F.Parent=B local G=Instance.new('Frame')G.Size=UDim2.new(0,24,0,24)G.
Position=UDim2.new(0,0,0.5,-12)G.BackgroundTransparency=1 G.Parent=F local H=
Instance.new((function() local t={ 78, 114, 102, 108, 106, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())H.Size=UDim2.new(1,0,1,0)H.BackgroundTransparency=1 H.
BorderSizePixel=0 H.Parent=G Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),H).CornerRadius=UDim.new(1,
0)local I=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())I.AnchorPoint=Vector2.new(0,0.5)I.Position=
UDim2.new(0,30,0.5,0)I.Size=UDim2.new(1,-30,1,0)I.BackgroundTransparency=1 I.
TextColor3=Color3.new(1,1,1)I.TextStrokeTransparency=0.5 I.Font=Enum.Font.
GothamBold I.TextScaled=true I.RichText=true I.TextXAlignment=Enum.
TextXAlignment.Left I.Parent=F task.spawn(function()local J,K=pcall(function()
return g:GetUserThumbnailAsync(z.UserId,Enum.ThumbnailType.HeadShot,Enum.
ThumbnailSize.Size48x48)end)if J and K and H and H.Parent then H.Image=K end end
)local function update()if not(D and n.Character and n.Character:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()))then return end local J=n.Character.HumanoidRootPart local K
=(J.Position-D.Position).Magnitude I.Text=string.format(
[[<font color='rgb(255,255,255)'>%s</font> <font color='rgb(0,255,0)'>%.0fm</font>
<font color='rgb(0,255,255)'>[%d/%d]</font>]]
,z.Name,K,math.floor(C.Health),math.max(1,math.floor(C.MaxHealth)))end update()
local J=y[z]or{}table.insert(J,C.HealthChanged:Connect(update))table.insert(J,j.
RenderStepped:Connect(update))y[z]=J end local A=y[z]or{}table.insert(A,z.
CharacterAdded:Connect(setup))y[z]=A if z.Character then setup(z.Character)end
end for z,A in ipairs(g:GetPlayers())do addNameESP(A)end g.PlayerAdded:Connect(
function(z)addNameESP(z)end)g.PlayerRemoving:Connect(function(z)removeNameESP(z)
end)local z={}local A=0.3 local function isInSafeZone(B)local C=tick()local D=z[
B.UserId]if D and D.expires>C then return D.inSafe end local E=false local F=B.
Character local G=F and F:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local H=workspace:
FindFirstChild((function() local t={ 100, 92, 116, 119, 113, 105, 84, 119, 110, 108, 110, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if G and H then local I=H:FindFirstChild(
(function() local t={ 88, 102, 107, 106, 95, 116, 115, 106, 120 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or H for J,K in ipairs(I:GetChildren())do local L=K:FindFirstChild(
'Mesh')if L and K:IsA((function() local t={ 71, 102, 120, 106, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then if(G.Position-K.Position).Magnitude<=K.
Size.X*L.Scale.X/2 then E=true break end end end end z[B.UserId]={inSafe=E,
expires=C+A}return E end local function isPvpOff(B)return B:GetAttribute(
(function() local t={ 85, 123, 117, 73, 110, 120, 102, 103, 113, 106, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())==true end local function isLevelEligible(B)if B==n then return
false end local C=getLevel(n)if not C or C<=0 then return true end local D=
getLevel(B)if not D or D<=0 then return false end return D>=C*(1-d.
LevelTolerance)and D<=C*(1+d.LevelTolerance)end local function inKillOnSight(B)
for C,D in ipairs(d.KillOnSightList)do if D==B.Name then return true end end
return false end local function isUnderwater(B)local C=B.Character local D=C and
C:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not D then return false end return D.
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
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local H=F and F:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if G and H
and H.Health>0 then if(G.Position-C.Position).Magnitude<=B then return true end
end end end return false end local function hookPlayer(B)if B==n then return end
local C={}local function hookChar(D)for E,F in ipairs(C)do F:Disconnect()end C={
}local E=D:WaitForChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),5)if not E then return end table.insert(C,E.
Died:Connect(function()local F=getHRP()local G=D:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if F and G and(F.Position-G.Position).Magnitude<=2000 then q.
TotalKills=q.TotalKills+1 end end))end B.CharacterAdded:Connect(hookChar)if B.
Character then hookChar(B.Character)end end for B,C in ipairs(g:GetPlayers())do
hookPlayer(C)end g.PlayerAdded:Connect(hookPlayer)local B=false local function
doHopOnce()local C=h local D=C:FindFirstChild((function() local t={ 100, 100, 88, 106, 119, 123, 106, 119, 71, 119, 116, 124, 120, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not D then
return false end local E=false for F=1,100 do if E then break end if not p.
Loaded or p.HopState~='hopping'then break end local G,H=pcall(function()return D
:InvokeServer(F)end)if G and type(H)=='table'then for I,J in pairs(H)do if type(
J)=='table'and type(J.Bounty)=='number'and J.Bounty>=p.HopMinBounty then local K
=pcall(function()D:InvokeServer((function() local t={ 121, 106, 113, 106, 117, 116, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),I)end)if K then E=true break end end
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
FindFirstChild('Map')if E then for F,G in ipairs({(function() local t={ 72, 110, 119, 104, 113, 106, 78, 120, 113, 102, 115, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),
(function() local t={ 76, 109, 116, 120, 121, 88, 109, 110, 117, 78, 115, 121, 106, 119, 110, 116, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()})do local H=E:FindFirstChild(G)if H then for I,J in ipairs(H
:GetDescendants())do if J.Name==(function() local t={ 81, 102, 123, 102, 85, 102, 119, 121, 120 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then J:Destroy()D=true end end end
end end if D then return end task.wait(2)end end)task.spawn(function()if not d.
AutoJoinTeam then return end task.wait(2)for C=1,15 do if not p.Loaded or n.Team
then return end local D=getRemotes()if D then pcall(function()D:InvokeServer(
'SetTeam',d.AutoJoinTeam)end)task.wait(0.3)if n.Team then return end end task.
wait(2)end end)local function forceFPSBoost()local C=game[(("Get".."Service"))](game, ("Ligh".."ting"))
local D=workspace:FindFirstChildOfClass('Terrain')if D then D.WaterWaveSize=0 D.
WaterWaveSpeed=0 D.WaterReflectance=0 D.WaterTransparency=0 end C.GlobalShadows=
false C.FogEnd=9e9 pcall(function()settings().Rendering.QualityLevel=1 end)for E
,F in pairs(game:GetDescendants())do if F:IsA('Part')or F:IsA((function() local t={ 90, 115, 110, 116, 115, 84, 117, 106, 119, 102, 121, 110, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())
or F:IsA((function() local t={ 82, 106, 120, 109, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA((function() local t={ 72, 116, 119, 115, 106, 119, 92, 106, 105, 108, 106, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA((function() local t={ 89, 119, 122, 120, 120, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then pcall(
function()F.Material=Enum.Material.Plastic F.Reflectance=0 end)elseif F:IsA(
'Decal')then pcall(function()F.Transparency=1 end)elseif F:IsA((function() local t={ 85, 102, 119, 121, 110, 104, 113, 106, 74, 114, 110, 121, 121, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()
)or F:IsA('Trail')then pcall(function()F.Lifetime=NumberRange.new(0)end)elseif F
:IsA((function() local t={ 74, 125, 117, 113, 116, 120, 110, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then pcall(function()F.BlastPressure=1 F.BlastRadius=1 end)end
end for E,F in pairs(C:GetDescendants())do if F:IsA((function() local t={ 71, 113, 122, 119, 74, 107, 107, 106, 104, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA(
(function() local t={ 88, 122, 115, 87, 102, 126, 120, 74, 107, 107, 106, 104, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA((function() local t={ 72, 116, 113, 116, 119, 72, 116, 119, 119, 106, 104, 121, 110, 116, 115, 74, 107, 107, 106, 104, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA((function() local t={ 71, 113, 116, 116, 114, 74, 107, 107, 106, 104, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:
IsA((function() local t={ 73, 106, 117, 121, 109, 84, 107, 75, 110, 106, 113, 105, 74, 107, 107, 106, 104, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then pcall(function()F.Enabled=false end)end end for E,
F in pairs(workspace:GetDescendants())do if F:IsA((function() local t={ 75, 116, 119, 104, 106, 75, 110, 106, 113, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA(
(function() local t={ 88, 117, 102, 119, 112, 113, 106, 120 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:IsA('Smoke')or F:IsA('Fire')then pcall(function()F:Destroy()end)
end end end task.spawn(function()task.wait(0.5)while p.Loaded do pcall(
forceFPSBoost)task.wait(60)end end)local C,D=0,0 j.RenderStepped:Connect(
function()C=C+1 end)task.spawn(function()while p.Loaded do task.wait(1)D=C C=0
end end)task.spawn(function()task.wait(1)applyWalkWater(true)while p.Loaded do
task.wait(5)if p.WalkWater then local E=workspace:FindFirstChild('Map')local F=E
and E:FindFirstChild((function() local t={ 92, 102, 121, 106, 119, 71, 102, 120, 106, 50, 85, 113, 102, 115, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if F and F.Size.Y<100 then pcall(function
()F.Size=Vector3.new(1000,112,1000)end)end end end end)task.spawn(function()
while p.Loaded do local E=getChar()if E then local F,G=getRemotes()if G then
pcall(function()G:FireServer('Ken',true)end)end if F then pcall(function()if not
E:HasTag('Buso')then F:InvokeServer('BuyHaki','Buso')elseif not E:
FindFirstChild('HasBuso')then F:InvokeServer('Buso')end end)end if G and
isEnemyWithinRange(d.V3ActivationRange)then pcall(function()G:FireServer(
(function() local t={ 70, 104, 121, 110, 123, 102, 121, 106, 70, 103, 110, 113, 110, 121, 126 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())end)end pcall(function()local H=n:FindFirstChild((function() local t={ 71, 102, 104, 112, 117, 102, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())
local I=H and H:FindFirstChild((function() local t={ 70, 124, 102, 112, 106, 115, 110, 115, 108 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local J=E:FindFirstChild((function() local t={ 87, 102, 104, 106, 74, 115, 106, 119, 108, 126 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()
)local K=E:FindFirstChild((function() local t={ 87, 102, 104, 106, 89, 119, 102, 115, 120, 107, 116, 119, 114, 106, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if I and J and K and J.Value>=1 and
not K.Value then I.RemoteFunction:InvokeServer({true})end end)end task.wait(0.5)
end end)local function getNearestAttackableHRPPos()local E=getHRP()if not E then
return nil end local G,F=(math.huge)for H,I in ipairs(g:GetPlayers())do if
isAttackable(I)then local J=I.Character local K=J and J:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local L=J and J:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if K and L
and L.Health>0 then local M=(K.Position-E.Position).Magnitude if M<G then G=M F=
K.Position end end end end return F end task.spawn(function()while p.Loaded do
task.wait(d.AimPosUpdateRate)local E=p.CameraLock or p.AutoCombo or p.AutoM1 or
p.GunAimbot if not E then p.AimPos=nil continue end local F=p.Target local G=F
and F.Character local H=G and G:FindFirstChild('Head')local I=G and G:
FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if H then p.AimPos=H.Position elseif I then p.
AimPos=I.Position else p.AimPos=getNearestAttackableHRPPos()end end end)pcall(
function()local E E=hookmetamethod(game,(function() local t={ 100, 100, 115, 102, 114, 106, 104, 102, 113, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),newcclosure(function(F,...)
local G=p.AimPos local H=getnamecallmethod()local I={...}if p.GunAimbot and G
and H==(function() local t={ 75, 110, 119, 106, 88, 106, 119, 123, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then if tostring(F):find((function() local t={ 88, 109, 116, 116, 121, 76, 122, 115, 74, 123, 106, 115, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then local J=p.
Target if J and J.Character then local K=J.Character:FindFirstChild((function() local t={ 90, 117, 117, 106, 119, 89, 116, 119, 120, 116 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()
)or J.Character:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if K then I[1]=G I[2]={K}
return E(F,o(I))end end end end if not G then return E(F,...)end if H==
(function() local t={ 78, 115, 123, 116, 112, 106, 88, 106, 119, 123, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then local J=I[1]if(J=='X'or J=='C')and typeof(I[2])=='Vector3'
then I[2]=G return E(F,o(I))end return E(F,...)end if H==(function() local t={ 75, 110, 119, 106, 88, 106, 119, 123, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then if
typeof(I[1])=='Vector3'then I[1]=G elseif typeof(I[2])=='Vector3'then I[2]=G
elseif typeof(I[2])=='CFrame'then I[2]=CFrame.new(G)end return E(F,o(I))end
return E(F,...)end))end)j:BindToRenderStep((function() local t={ 70, 71, 70, 110, 114, 81, 116, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),Enum.RenderPriority.
Camera.Value+1,function()if not p.CameraLock then return end local E=p.Target if
not E or not E.Character then return end local F=E.Character:FindFirstChild(
'Head')if not F then return end local G=workspace.CurrentCamera if not G then
return end G.CFrame=CFrame.lookAt(G.CFrame.Position,F.Position)end)local E={[
'Combat']=true,[(function() local t={ 73, 102, 119, 112, 37, 88, 121, 106, 117 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true,[(function() local t={ 74, 113, 106, 104, 121, 119, 110, 104, 37, 72, 113, 102, 124 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true,[(function() local t={ 73, 119, 102, 108, 116, 115, 37, 89, 102, 113, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true,[
(function() local t={ 88, 122, 117, 106, 119, 109, 122, 114, 102, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true,[(function() local t={ 73, 106, 102, 121, 109, 37, 88, 121, 106, 117 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true,[(function() local t={ 88, 109, 102, 119, 112, 114, 102, 115, 37, 80, 102, 119, 102, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true,[(function() local t={ 76, 116, 105, 109, 122, 114, 102, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=
true,[(function() local t={ 88, 102, 115, 108, 122, 110, 115, 106, 37, 70, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()]=true}local function getToolType(F)local G=F:GetAttribute(
(function() local t={ 92, 106, 102, 117, 116, 115, 89, 126, 117, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())or F:GetAttribute((function() local t={ 78, 121, 106, 114, 89, 126, 117, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if type(G)=='string'then local H=G:
lower()if H:find('sword')then return'Sword'end if H:find('gun')then return'Gun'
end if H:find('melee')or H:find((function() local t={ 107, 110, 108, 109, 121, 110, 115, 108 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return(function() local t={ 75, 110, 108, 109, 121, 110, 115, 108 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end if H:find(
'fruit')then return'Fruit'end end if F:GetAttribute((function() local t={ 88, 124, 116, 119, 105, 89, 126, 117, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return
'Sword'end if F:GetAttribute('GunType')then return'Gun'end if F:GetAttribute(
(function() local t={ 75, 119, 122, 110, 121, 89, 126, 117, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return'Fruit'end if E[F.Name]then return(function() local t={ 75, 110, 108, 109, 121, 110, 115, 108 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end if F:
FindFirstChild((function() local t={ 88, 124, 116, 119, 105, 87, 106, 114, 116, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return'Sword'end if F:FindFirstChild(
(function() local t={ 76, 122, 115, 87, 106, 114, 116, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return'Gun'end if F:FindFirstChild((function() local t={ 75, 119, 122, 110, 121, 87, 106, 114, 116, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())then return
'Fruit'end return nil end local function findToolByType(F)local G=n.Character if
G then for H,I in ipairs(G:GetChildren())do if I:IsA('Tool')and getToolType(I)==
F then return I,true end end end local H=n:FindFirstChild((function() local t={ 71, 102, 104, 112, 117, 102, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not H
then return nil end for I,J in ipairs(H:GetChildren())do if J:IsA('Tool')and
getToolType(J)==F then return J,false end end return nil end local function
equipTool(F)local G=getChar()if not G then return false end local H=G:
FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not H then return false end return pcall(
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
local G=F.Character:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local H=F.Character:
FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local I=getHRP()if not(G and G.Health>0 and H
and I)then continue end if not isAttackable(F)then continue end if(H.Position-I.
Position).Magnitude>d.SkillMaxRange then continue end local J=d.ComboOrder local
K=#J if K==0 then continue end local L=J[p.ComboIndex]local M,N=findToolByType(L
)if not M then p.ComboIndex=(p.ComboIndex%K)+1 continue end p.ComboIndex=(p.
ComboIndex%K)+1 p.CurrentComboWeapon=L if L==(function() local t={ 75, 110, 108, 109, 121, 110, 115, 108 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()and(H.Position-I.Position
).Magnitude>80 then continue end if not N then if not equipTool(M)then continue
end task.wait(d.EquipWait)end local O=p.Target if not O or not O.Character then
continue end local P=d.SkillKeys[L]or{'Z','X','C','V','F'}local Q=d.
SkillCooldowns[L]or{}for R,S in ipairs(P)do local T=r[L]local U=Q[R]or 0.5 local
V=tick()if T and(T[S]or 0)>V then continue end snapFaceToTarget()
moveMouseToTarget()fireKey(S)if T then T[S]=tick()+U end task.wait(d.
SkillInterval)end end end)local F=false local function chaseLoop(G)local H=
getHum()if H then H:ChangeState(Enum.HumanoidStateType.Physics)end do local I=
getHRP()if I and I.Position.Y<5 then safeSetCFrame(I,CFrame.new(I.Position.X,p.
MinFlyHeight+20,I.Position.Z))end end local I,J,K=0,false local M,L=0 local N=d.
OrbitSpeedPercent/10 local O=N local P=(math.random()>0.5)and 1 or-1 local Q=
tick()+math.random(2,5)local R,S=false,0 while p.TPChase and p.Target==G and p.
Loaded do local T=getHRP()local U=G.Character local V=U and U:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local W=U and U:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not(T and
V and W)or W.Health<=0 then break end local X=V.Position local Y=T.Position
local Z=(X-Y).Magnitude local _=p.ChaseSpeed if Z<=d.CloseChaseRange then _=p.
ChaseSpeed*d.CloseChaseMultiplier end if not R and Z>p.MaxTargetDistance then
local aa=false for ab,ac in ipairs(g:GetPlayers())do if ac~=n and ac~=G then
local ad=ac.Character and ac.Character:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local
ae=ac.Character and ac.Character:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if ad and ae
and ae.Health>0 and(ad.Position-Y).Magnitude<=1500 then aa=true break end end
end if not aa then R=true S=tick()+3 T.Anchored=true else p.Target=nil break end
end if R then if Z<=p.MaxTargetDistance then R=false T.Anchored=false
safeSetCFrame(T,CFrame.new(T.Position.X,math.max(T.Position.Y,p.MinFlyHeight),T.
Position.Z))J=false K=nil elseif tick()>=S then R=false T.Anchored=false p.
FarBlacklist[G.UserId]=tick()+10 p.Target=nil break else task.wait(0.05)end end
if not R then local aa=X+Vector3.new(0,p.OrbitHeight,0)if aa.Y<p.MinFlyHeight
then aa=Vector3.new(aa.X,p.MinFlyHeight,aa.Z)end local ab=(Vector3.new(X.X,Y.Y,X
.Z)-Y).Magnitude if not J and ab<p.OrbitRadius+10 then J=true local ac=Y-aa I=
math.atan2(ac.Z,ac.X)K=aa end if J then local ac=math.min(task.wait(),0.05)if K
and(K-aa).Magnitude>60 then K=aa end if not K then K=aa end K=K:Lerp(aa,math.
min(1,15*ac))if K.Y<p.MinFlyHeight then K=Vector3.new(K.X,p.MinFlyHeight,K.Z)end
if tick()>=Q then P=P*-1 Q=tick()+math.random(2,5)end I=I+O*P*ac local ad=
Vector3.new(math.cos(I)*p.OrbitRadius,0,math.sin(I)*p.OrbitRadius)local ae=K+ad
if ae.Y<p.MinFlyHeight then ae=Vector3.new(ae.X,p.MinFlyHeight,ae.Z)end local af
=(ae-T.Position).Magnitude if af>8 then ae=T.Position+(ae-T.Position).Unit*8 end
safeSetCFrame(T,CFrame.lookAt(ae,Vector3.new(X.X,ae.Y,X.Z)))if L then local ag=(
T.Position-L).Magnitude if ag>8 then M=M+1 if M>=3 then O=math.max(3,O*0.7)M=0
end else M=math.max(0,M-1)O=math.min(N,O+0.2)end end L=ae else local ac=(aa-Y).
Magnitude if ac<5 then J=true K=aa local ad=Y-aa I=math.atan2(ad.Z,ad.X)else
local ad=math.min(task.wait(),0.05)local ae=math.min(ac,_*ad)local af=(aa-Y).
Unit local ag=Y+af*ae if ag.Y<p.MinFlyHeight then ag=Vector3.new(ag.X,p.
MinFlyHeight,ag.Z)end safeSetCFrame(T,CFrame.lookAt(ag,Vector3.new(X.X,ag.Y,X.Z)
))end end end end local aa=getHRP()if aa then aa.Anchored=false end if H then H:
ChangeState(Enum.HumanoidStateType.Running)end end local function
getEquippedTool()local aa=getChar()if not aa then return nil end for ab,ac in
ipairs(aa:GetChildren())do if ac:IsA('Tool')then return ac end end for ab,ac in
ipairs(aa:GetDescendants())do if ac:IsA('Tool')then return ac end end return nil
end local function getRange()local aa=getChar()if aa and(aa:FindFirstChild(
'Buddha')or(getHRP()and getHRP():FindFirstChild('Buddha')))then return d.
BuddhaFastRange end return p.AttackRange end local function autoM1()local aa=
getChar()local ab=getHRP()if not(aa and ab)then return end local ac=
getEquippedTool()if not ac then return end local ad=getRange()local ae={}local
af for ag,G in ipairs(g:GetPlayers())do if G~=n and isAttackable(G)then local H=
G.Character local I=H and H:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local J=H and H:
FindFirstChild('Head')local K=H and H:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if H and
I and J and K and K.Health>0 and not H:GetAttribute('IsBoat')then if(I.Position-
ab.Position).Magnitude<=ad then table.insert(ae,{H,J})if not af then af=J end
end end end end if not af then return end if ac:FindFirstChild((function() local t={ 81, 106, 107, 121, 72, 113, 110, 104, 112, 87, 106, 114, 116, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()
)then local ag=1 for G,H in ipairs(ae)do local I=H[1]:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if I then local J=(I.Position-ab.Position).Unit pcall(
function()ac.LeftClickRemote:FireServer(J,ag)end)ag=ag+1 end end return end
local ag=h:FindFirstChild('Modules')local G=ag and ag:FindFirstChild('Net')if
not G then return end local H=G:FindFirstChild((function() local t={ 87, 74, 52, 87, 106, 108, 110, 120, 121, 106, 119, 70, 121, 121, 102, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local I=G:
FindFirstChild((function() local t={ 87, 74, 52, 87, 106, 108, 110, 120, 121, 106, 119, 77, 110, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not(H and I)then return end pcall(function()H
:FireServer(0.1)I:FireServer(af,ae)end)end local function
collectLeftClickRemotes()local aa={}local ab=getChar()if ab then for ac,ad in
ipairs(ab:GetDescendants())do if ad:IsA((function() local t={ 87, 106, 114, 116, 121, 106, 74, 123, 106, 115, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())and ad.Name==
(function() local t={ 81, 106, 107, 121, 72, 113, 110, 104, 112, 87, 106, 114, 116, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then aa[ad]=true end end end local ac=n:FindFirstChild(
(function() local t={ 71, 102, 104, 112, 117, 102, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if ac then for ad,ae in ipairs(ac:GetDescendants())do if ae:IsA(
(function() local t={ 87, 106, 114, 116, 121, 106, 74, 123, 106, 115, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())and ae.Name==(function() local t={ 81, 106, 107, 121, 72, 113, 110, 104, 112, 87, 106, 114, 116, 121, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then aa[ae]=true end end end return
aa end local function getNearestEnemyHRP()local aa=getHRP()if not aa then return
nil end local ac,ab=(math.huge)for ad,ae in ipairs(g:GetPlayers())do if ae~=n
and isAttackable(ae)then local af=ae.Character local ag=af and af:
FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local G=af and af:FindFirstChildOfClass(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if ag and G and G.Health>0 and not af:GetAttribute('IsBoat')then
local H=(ag.Position-aa.Position).Magnitude if H<ac then ac=H ab=ag end end end
end return ab end local function fruitM1Tick()local aa=getChar()local ab=getHRP(
)if not(aa and ab)then return end local ac=collectLeftClickRemotes()local ad=
getNearestEnemyHRP()local ae=ad and(ad.Position-ab.Position).Unit or ab.CFrame.
LookVector for af in pairs(ac)do if not af.Parent then ac[af]=nil else pcall(
function()af:FireServer(ae,1)end)end end end task.spawn(function()while p.Loaded
do task.wait(d.FruitM1Interval)if not p.FruitM1 then continue end if p.HopState
~='off'then continue end pcall(fruitM1Tick)end end)local function priorityScore(
aa,ab)local ac=aa.Character local ad=ac and ac:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()
)local ae=ac and ac:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if not(ad and ae)then
return math.huge end if inKillOnSight(aa)then return-1E9 end local af=ab and(ad.
Position-ab).Magnitude or math.huge local ag=d.TargetPriority if ag=='Weakest'
then return ae.Health end if ag==(function() local t={ 77, 110, 108, 109, 106, 120, 121, 81, 106, 123, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then return-(getLevel(aa)or 0)end
if ag==(function() local t={ 77, 110, 108, 109, 106, 120, 121, 71, 116, 122, 115, 121, 126 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()then return-(getBounty(aa)or 0)end return af end
local function rebuildTargetList()local aa=getHRP()local ab={}if aa then for ac,
ad in pairs(p.FarBlacklist)do if tick()>=ad then p.FarBlacklist[ac]=nil end end
for ac in pairs(p.SafeZoneSkip)do local ad=g:GetPlayerByUserId(ac)if not ad or
not isInSafeZone(ad)then p.SafeZoneSkip[ac]=nil end end local ac=aa.Position for
ad,ae in ipairs(g:GetPlayers())do if ae~=n and not p.FarBlacklist[ae.UserId]and
isAttackable(ae)then local af=ae.Character local ag=af and af:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local G=af and af:FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if ag and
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
(function() local t={ 92, 102, 121, 106, 119, 71, 102, 120, 106, 50, 85, 113, 102, 115, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local af if ae then af=ae.Position.Y+(ae.Size.Y/2)+d.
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
FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local ad=ab and ab:FindFirstChild(
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if ac and ad and ac.Health>0 then if p.LastHealth==0 then p.
LastHealth=ac.Health elseif ac.Health<p.LastHealth then local ae local af=200
for ag,G in ipairs(g:GetPlayers())do if G~=n and not isPvpOff(G)then local H=G.
Character local I=H and H:FindFirstChild((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105, 87, 116, 116, 121, 85, 102, 119, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local J=H and H:
FindFirstChildOfClass((function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if I and J and J.Health>0 then local K=(I.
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
(function() local t={ 77, 122, 114, 102, 115, 116, 110, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())if ad and ae and ae.Health>0 then F=true task.spawn(function()
chaseLoop(ad)F=false end)end end if p.AutoM1 and p.HopState=='off'then local ad=
tick()if ad-ab>=0.1 then pcall(autoM1)ab=ad end end end)local ae=Instance.new(
(function() local t={ 88, 104, 119, 106, 106, 115, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())ae.Name='ABUI'ae.ResetOnSpawn=false ae.Parent=n:WaitForChild(
(function() local t={ 85, 113, 102, 126, 106, 119, 76, 122, 110 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())local af=Instance.new('Frame')af.Size=UDim2.new(0,500,0,430)af.
AnchorPoint=Vector2.new(0.5,0.5)af.Position=UDim2.new(0.5,0,0.5,0)af.
BackgroundColor3=f.MainBg af.BackgroundTransparency=0.3 af.BorderSizePixel=0 af.
Active=true af.Draggable=true af.Visible=false af.Parent=ae Instance.new(
(function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),af).CornerRadius=UDim.new(0,10)local ag=Instance.new((function() local t={ 90, 78, 88, 121, 119, 116, 112, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),af)ag
.Color=f.Stroke ag.Thickness=1 local G=Instance.new('Frame')G.Size=UDim2.new(1,0
,0,36)G.BackgroundColor3=f.TitleBarBg G.BackgroundTransparency=0.3 G.
BorderSizePixel=0 G.Parent=af Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),G).CornerRadius=UDim.new(0
,10)local H=Instance.new('Frame')H.Size=UDim2.new(1,0,0,10)H.Position=UDim2.new(
0,0,1,-10)H.BackgroundColor3=f.TitleBarBg H.BackgroundTransparency=0.3 H.
BorderSizePixel=0 H.Parent=G local I=Instance.new('Frame')I.Size=UDim2.new(1,-16
,0,1)I.Position=UDim2.new(0,8,1,-1)I.BackgroundColor3=f.TitleSep I.
BorderSizePixel=0 I.Parent=G local J=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())J.Size=UDim2.new(
0.45,-8,1,0)J.Position=UDim2.new(0,12,0,0)J.BackgroundTransparency=1 J.Text=
(function() local t={ 70, 122, 121, 116, 37, 103, 116, 122, 115, 121, 126, 37, 129, 37 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()..getSeaName()J.TextColor3=f.TextPrimary J.Font=Enum.Font.
GothamBold J.TextSize=15 J.TextXAlignment=Enum.TextXAlignment.Left J.
TextTruncate=Enum.TextTruncate.AtEnd J.Parent=G local K=Instance.new('Frame')K.
Size=UDim2.new(0.42,0,1,-6)K.Position=UDim2.new(0.45,0,0,3)K.
BackgroundTransparency=1 K.Parent=G local L=Instance.new((function() local t={ 78, 114, 102, 108, 106, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())L.Size=
UDim2.new(0,28,0,28)L.Position=UDim2.new(1,-28,0.5,-14)L.BackgroundColor3=Color3
.fromRGB(200,200,200)L.BackgroundTransparency=0.3 L.BorderSizePixel=0 L.Parent=K
Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),L).CornerRadius=UDim.new(1,0)local M=Instance.new(
'Frame')M.Size=UDim2.new(1,-34,1,0)M.Position=UDim2.new(0,0,0,0)M.
BackgroundTransparency=1 M.Parent=K local N=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())N.Size=
UDim2.new(1,0,0.5,0)N.Position=UDim2.new(0,0,0,0)N.BackgroundTransparency=1 N.
Text=n.DisplayName N.TextColor3=f.TextPrimary N.Font=Enum.Font.GothamBold N.
TextSize=12 N.TextXAlignment=Enum.TextXAlignment.Right N.TextTruncate=Enum.
TextTruncate.AtEnd N.Parent=M local O=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())O.Size=UDim2.new(
1,0,0.5,0)O.Position=UDim2.new(0,0,0.5,0)O.BackgroundTransparency=1 O.Text='@'..
n.Name O.TextColor3=f.TextSecondary O.Font=Enum.Font.Gotham O.TextSize=10 O.
TextXAlignment=Enum.TextXAlignment.Right O.TextTruncate=Enum.TextTruncate.AtEnd
O.Parent=M task.spawn(function()local P,Q=pcall(function()return g:
GetUserThumbnailAsync(n.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size48x48)end)if P and Q then L.Image=Q end end)local P=Instance.new(
(function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())P.Size=UDim2.new(0,26,0,26)P.Position=UDim2.new(1,-60,0,5)P.
BackgroundColor3=f.ButtonBg P.Text='\u{2014}'P.TextColor3=f.ButtonText P.Font=
Enum.Font.GothamBold P.TextSize=14 P.Parent=G Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),P).
CornerRadius=UDim.new(0,5)local Q=Instance.new((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())Q.Size=UDim2.new(0,
26,0,26)Q.Position=UDim2.new(1,-30,0,5)Q.BackgroundColor3=f.ButtonBg Q.Text=
'\u{d7}'Q.TextColor3=f.ButtonText Q.Font=Enum.Font.GothamBold Q.TextSize=16 Q.
Parent=G Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),Q).CornerRadius=UDim.new(0,5)local R=Instance.
new('Frame')R.Size=UDim2.new(1,-32,1,-190)R.Position=UDim2.new(0,16,0,44)R.
BackgroundTransparency=1 R.Parent=af local function makeRow(S,T,U)local V=(S-1)*
28 local W=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())W.Size=UDim2.new(0,140,0,26)W.Position=UDim2
.new(0,0,0,V)W.BackgroundTransparency=1 W.Text=T W.TextColor3=f.TextPrimary W.
Font=Enum.Font.GothamBold W.TextSize=15 W.TextXAlignment=Enum.TextXAlignment.
Left W.Parent=R local X=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())X.Size=UDim2.new(0,10,0,26)X.
Position=UDim2.new(0,140,0,V)X.BackgroundTransparency=1 X.Text=':'X.TextColor3=f
.TextPrimary X.Font=Enum.Font.GothamBold X.TextSize=15 X.TextXAlignment=Enum.
TextXAlignment.Left X.Parent=R local Y=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())Y.Size=UDim2.
new(1,-170,0,26)Y.Position=UDim2.new(0,162,0,V)Y.BackgroundTransparency=1 Y.Text
=U Y.TextColor3=f.TextValue Y.Font=Enum.Font.Gotham Y.TextSize=15 Y.
TextXAlignment=Enum.TextXAlignment.Left Y.TextTruncate=Enum.TextTruncate.AtEnd Y
.Parent=R return Y end local S=makeRow(1,'Status','Idle')local T=makeRow(2,
'Bounty','0')local U=makeRow(3,'Players','0')local V=makeRow(4,'JobId','-')local
W=makeRow(5,'Target','nil')local X=makeRow(6,(function() local t={ 71, 116, 122, 115, 121, 126, 37, 74, 102, 119, 115, 106, 105 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),'0')local Y=
makeRow(7,'Time','0M 0S')local Z=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())Z.Size=UDim2.new(0,20,
0,26)Z.Position=UDim2.new(1,-100,0,0)Z.BackgroundTransparency=1 Z.Text=
'\u{25cf}'Z.Font=Enum.Font.GothamBold Z.TextSize=18 Z.TextColor3=Color3.fromRGB(
0,255,100)Z.TextXAlignment=Enum.TextXAlignment.Left Z.Parent=R local _=Instance.
new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())_.Size=UDim2.new(0,80,0,26)_.Position=UDim2.new(1,-80,0,0)_.
BackgroundTransparency=1 _.Text='FPS:00'_.Font=Enum.Font.GothamBold _.TextSize=
13 _.TextColor3=f.TextValue _.TextXAlignment=Enum.TextXAlignment.Left _.Parent=R
local ah=Instance.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())ah.Size=UDim2.new(0,20,0,26)ah.Position=UDim2.
new(1,-100,0,28)ah.BackgroundTransparency=1 ah.Text='\u{25cf}'ah.Font=Enum.Font.
GothamBold ah.TextSize=18 ah.TextColor3=Color3.fromRGB(0,255,100)ah.
TextXAlignment=Enum.TextXAlignment.Left ah.Parent=R local ai=Instance.new(
(function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())ai.Size=UDim2.new(0,80,0,26)ai.Position=UDim2.new(1,-80,0,28)ai.
BackgroundTransparency=1 ai.Text='Ping:00'ai.Font=Enum.Font.GothamBold ai.
TextSize=13 ai.TextColor3=f.TextValue ai.TextXAlignment=Enum.TextXAlignment.Left
ai.Parent=R local aj=Instance.new('Frame')aj.Size=UDim2.new(1,0,0,1)aj.Position=
UDim2.new(0,0,0,200)aj.BackgroundColor3=f.Divider aj.BorderSizePixel=0 aj.Parent
=R local ak=Instance.new('Frame')ak.Size=UDim2.new(1,-32,0,134)ak.Position=UDim2
.new(0,16,1,-150)ak.BackgroundTransparency=1 ak.Parent=af local al local am=
Instance.new((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())am.Size=UDim2.new(1,0,0,38)am.Position=UDim2.new(0,0,0
,0)am.BackgroundColor3=f.SkipBg am.Text=(function() local t={ 88, 112, 110, 117, 37, 85, 113, 102, 126, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()am.TextColor3=f.SkipText am
.Font=Enum.Font.GothamBold am.TextSize=15 am.Parent=ak Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),
am).CornerRadius=UDim.new(0,6)am.MouseButton1Click:Connect(function()local an=p.
Target if an then p.TimeoutBlacklist[an.UserId]=true p.Target=nil p.TargetIndex=
1 p.TrackedTarget=nil am.Text=(function() local t={ 88, 112, 110, 117, 117, 106, 105, 38 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()task.wait(0.5)am.Text=(function() local t={ 88, 112, 110, 117, 37, 85, 113, 102, 126, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end
end)local an=Instance.new((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())an.Size=UDim2.new(1,0,0,38)an.Position=
UDim2.new(0,0,0,46)an.BackgroundColor3=f.ButtonBg an.Text='Exit'an.TextColor3=f.
ButtonText an.Font=Enum.Font.GothamBold an.TextSize=15 an.Parent=ak Instance.
new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),an).CornerRadius=UDim.new(0,6)an.MouseButton1Click:Connect(
function()if al then al()end end)local ao=Instance.new((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())ao.Size=
UDim2.new(1,0,0,38)ao.Position=UDim2.new(0,0,0,92)ao.BackgroundColor3=f.ButtonBg
ao.Text=(function() local t={ 88, 106, 119, 123, 106, 119, 37, 77, 116, 117 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()ao.TextColor3=f.ButtonText ao.Font=Enum.Font.GothamBold ao.
TextSize=15 ao.Parent=ak Instance.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),ao).CornerRadius=UDim.new(0,6)
ao.MouseButton1Click:Connect(function()if isBountyLossCombat()then ao.Text=
(function() local t={ 71, 116, 122, 115, 121, 126, 37, 87, 110, 120, 112, 38 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()task.wait(1)ao.Text=(function() local t={ 88, 106, 119, 123, 106, 119, 37, 77, 116, 117 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()return end if p.HopState==
'hopping'then return end p.HopState='hopping'startHopLoop()end)local ap=Instance
.new((function() local t={ 89, 106, 125, 121, 81, 102, 103, 106, 113 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())ap.Size=UDim2.new(0,220,0,16)ap.Position=UDim2.new(1,-228,1,-18
)ap.BackgroundTransparency=1 ap.Text=a..' \u{2014} made by 5hu_ta'ap.TextColor3=
f.TextValue ap.Font=Enum.Font.GothamBold ap.TextSize=11 ap.TextXAlignment=Enum.
TextXAlignment.Right ap.Parent=af local aq=Instance.new((function() local t={ 89, 106, 125, 121, 71, 122, 121, 121, 116, 115 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())aq.Size=
UDim2.new(0,44,0,44)aq.Position=UDim2.new(0,20,0,20)aq.BackgroundColor3=f.
ToggleBtnBg aq.Text='\u{1f4cb}'aq.TextSize=22 aq.TextColor3=f.ToggleBtnText aq.
Font=Enum.Font.GothamBold aq.Active=true aq.Draggable=true aq.Parent=ae Instance
.new((function() local t={ 90, 78, 72, 116, 119, 115, 106, 119 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),aq).CornerRadius=UDim.new(1,0)local ar=Instance.new((function() local t={ 90, 78, 88, 121, 119, 116, 112, 106 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)(),
aq)ar.Color=f.ToggleBtnStroke ar.Thickness=1 aq.MouseButton1Click:Connect(
function()af.Visible=not af.Visible end)local function getStatusText()if p.
HopState=='waiting'then return'Waiting (InCombat)'end if p.HopState=='hopping'
then return'Hopping'end if p.Target then if p.TPChase then return'Chasing'end
return(function() local t={ 89, 102, 119, 108, 106, 121, 37, 120, 106, 121 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)()end return'Idle'end al=function()p.TPChase=false p.AutoM1=
false p.AutoCombo=false p.CameraLock=false p.AutoHop=false p.FruitM1=false p.
Unbreakable=false p.AimPos=nil p.DeathDodge=false p.GunAimbot=false p.HopState=
'off'if p.NoClip then applyNoClip(false)end if p.WalkWater then applyWalkWater(
false)end for as,at in ipairs(t)do at:Disconnect()end t={}for as,at in ipairs(u)
do pcall(function()at:Disconnect()end)end u={}for as,at in ipairs(g:GetPlayers()
)do removeNameESP(at)end p.Loaded=false local as=getHRP()if as then as.Anchored=
false end if ad then ad:Disconnect()end pcall(function()j:UnbindFromRenderStep(
(function() local t={ 70, 71, 70, 110, 114, 81, 116, 104, 112 } local r="" for _,v in ipairs(t) do r=r..string.char(v-5) end return r end)())end)ae:Destroy()getgenv().AB_Lock=false end local as=false P.
MouseButton1Click:Connect(function()as=not as R.Visible=not as ak.Visible=not as
ap.Visible=not as af.Size=as and UDim2.new(0,500,0,36)or UDim2.new(0,500,0,430)
af.Position=as and UDim2.new(0.5,0,0.5,-172)or UDim2.new(0.5,0,0.5,0)end)Q.
MouseButton1Click:Connect(function()if al then al()end end)task.spawn(function()
while p.Loaded do task.wait(0.2)if not af.Parent then break end local at=
getBounty(n)or 0 S.Text=getStatusText()T.Text=shortNumber(at)U.Text=tostring(#g:
GetPlayers())V.Text=game.JobId~=''and game.JobId or'-'W.Text=p.Target and p.
Target.Name or'nil'if q.BountyEarned<0 then q.BountyEarned=0 end X.Text=
commaFormat(q.BountyEarned)Y.Text=formatTime(os.time()-q.StartTime)local au=math
.floor((n:GetNetworkPing()or 0)*1000+0.5)_.Text='FPS:'..tostring(D)ai.Text=
'Ping:'..tostring(au)if D<=25 then Z.TextColor3=Color3.fromRGB(255,50,50)elseif
D<=50 then Z.TextColor3=Color3.fromRGB(255,255,50)else Z.TextColor3=Color3.
fromRGB(50,255,50)end if au<=25 then ah.TextColor3=Color3.fromRGB(50,255,50)
elseif au<=75 then ah.TextColor3=Color3.fromRGB(255,255,50)else ah.TextColor3=
Color3.fromRGB(255,50,50)end end end)print('[AB '..a..'] Loaded.')
end)
if not success then
    warn("[Auto-Bounty SafeExecution Error]:", err)
end