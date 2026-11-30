local a=string.char(118,49,46,51,40,66,101,116,97,32,114,101,108,101,97,115,101,41)local b=getgenv().AB_Config or{}local c={
AutoJoinTeam=b.AutoJoinTeam orstring.char(80,105,114,97,116,101,115),LevelTolerance=0.25,ComboOrder={
string.char(70,105,103,104,116,105,110,103),string.char(70,114,117,105,116),string.char(71,117,110),string.char(83,119,111,114,100)},SkillKeys=b.SkillKeys or{Fighting={string.char(90),string.char(88),string.char(67)
},Fruit={string.char(90),string.char(88),string.char(67),string.char(86),string.char(70)},Gun={string.char(90),string.char(88)},Sword={string.char(90),string.char(88)}},Theme=b.Theme or
string.char(100,97,114,107),ChaseSpeed=250,SkillInterval=0.22,EquipWait=0.3,SkillMaxRange=300,
AimPosUpdateRate=0.03,TargetPriority=string.char(78,101,97,114,101,115,116),KillOnSightList={},AntiAFK=true,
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
85211729168715 then returnstring.char(70,105,114,115,116,32,83,101,97)end if g==4442272183 or g==79091703265657
then returnstring.char(83,101,99,111,110,100,32,83,101,97)end if g==7449423635 or g==100117331123089 then return
string.char(84,104,105,114,100,32,83,101,97)end returnstring.char(85,110,107,110,111,119,110,32,83,101,97)end local g=game:GetService(string.char(80,108,97,121,101,114,115))local h=
game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))local i=game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))local
j=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))local k=game:GetService(string.char(86,105,114,116,117,97,108,73,110,112,117,116,77,97,110,97,103,101,114))
local l=game:GetService(string.char(84,101,108,101,112,111,114,116,83,101,114,118,105,99,101))local m=game:GetService(string.char(86,105,114,116,117,97,108,85,115,101,114))
local n=g.LocalPlayer local o=unpack or table.unpack if getgenv().AB_Lock then
local p=n:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if p and p:FindFirstChild(string.char(65,66,85,73))then warn(
string.char(91,65,66,32)..a..string.char(93,32,65,108,114,101,97,100,121,32,114,117,110,110,105,110,103,46))return end getgenv().AB_Lock=false end getgenv()
.AB_Lock=true do local p=n:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if p then for q,r in
ipairs(p:GetChildren())do if r.Name:match(string.char(94,65,66))then pcall(function()r:Destroy()
end)end end end end local p={Loaded=true,StartupTime=tick(),TPChase=true,AutoM1=
true,CameraLock=true,AutoCombo=true,AutoHop=false,FruitM1=true,Unbreakable=true,
NoClip=false,WalkWater=true,Target=nil,TargetIndex=1,TargetList={},FarBlacklist=
{},AllyBlacklist={},SafeZoneSkip={},TimeoutBlacklist={},ChaseSpeed=d.ChaseSpeed,
OrbitRadius=46.875,OrbitHeight=16,AttackRange=187.5,BuddhaRange=1000,
MaxTargetDistance=75000,MinFlyHeight=40,RequireOutsideSafeZone=true,RequirePvpOn
=true,RequireLevelRange=true,ComboIndex=1,CurrentComboWeapon=nil,AimPos=nil,
HopMinBounty=30000000,HopScanDepth=100,HopState=string.char(111,102,102),HopStartTime=0,
LastAutoTeleport=0,TrackedTarget=nil,TrackedSince=0,DeathDodge=true,GunAimbot=
true,LastHealth=0}local q={StartTime=os.time(),StartBounty=0,LastBounty=0,
BountyEarned=0,TotalKills=0}local r={Fighting={},Fruit={},Gun={},Sword={}}local
s=nil local t={}local u={}local v={}local function log(...)if d.DebugLog then
print(string.char(91,65,66,32)..a..string.char(93),...)end end local function getChar()return n.Character end
local function getHRP()return getChar()and getChar():FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))end local function getHum()return getChar()and getChar():
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))end local function safeSetCFrame(w,x)w.CFrame=x
w.AssemblyLinearVelocity=Vector3.zero w.AssemblyAngularVelocity=Vector3.zero end
local function getRemotes()local w=h:FindFirstChild(string.char(82,101,109,111,116,101,115))if not w then
return nil,nil end return w:FindFirstChild(string.char(67,111,109,109,70,95)),w:FindFirstChild(string.char(67,111,109,109,69))
end local function commaFormat(w)w=math.floor(tonumber(w)or 0)local x=tostring(w
)local y repeat x,y=x:gsub(string.char(94,40,45,63,37,100,43,41,40,37,100,37,100,37,100,41),string.char(37,49,44,37,50))until y==0 return x end
local function shortNumber(w)w=tonumber(w)or 0 if w>=1e9 then return string.
format(string.char(37,46,49,102,66),w/1e9)end if w>=1e6 then return string.format(string.char(37,46,49,102,77),w/1e6)end
if w>=1e3 then return string.format(string.char(37,46,49,102,75),w/1e3)end return tostring(math.
floor(w))end local function formatTime(w)local x=math.floor(w/3600)local y=math.
floor((w%3600)/60)local z=w%60 if x>0 then return string.format(string.char(37,100,72,32,37,100,77,32,37,100,83),x,
y,z)end return string.format(string.char(37,100,77,32,37,100,83),y,z)end local function getBounty(w)local
x=w:FindFirstChild(string.char(108,101,97,100,101,114,115,116,97,116,115))if x then local y=x:FindFirstChild(
string.char(66,111,117,110,116,121,47,72,111,110,111,114))if y and y:IsA(string.char(86,97,108,117,101,66,97,115,101))then return y.Value end end local y=w:
FindFirstChild(string.char(68,97,116,97))local z=y and y:FindFirstChild(string.char(66,111,117,110,116,121))if z and z:IsA(
string.char(86,97,108,117,101,66,97,115,101))then return z.Value end return 0 end local function getLevel(w)local
x=w:FindFirstChild(string.char(68,97,116,97))local y=x and x:FindFirstChild(string.char(76,101,118,101,108))if y then
return y.Value end return w:GetAttribute(string.char(76,101,118,101,108))end local function getBeli(w)
local x=w:FindFirstChild(string.char(68,97,116,97))local y=x and x:FindFirstChild(string.char(66,101,108,105))if y then
return y.Value end return 0 end task.spawn(function()local w=n:WaitForChild(
string.char(65,108,108,105,97,110,99,101,85,116,105,108),5)if not w then return end local function hookRemote(x,y)if not x
then return end if x:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116))then x.OnClientEvent:Connect(y)else x.
Event:Connect(y)end end local x=w:FindFirstChild(string.char(65,108,108,105,97,110,99,101,115))if x then for y,z
in ipairs(x:GetChildren())do v[tonumber(z.Name)]=true end end hookRemote(w:
FindFirstChild(string.char(79,110,65,108,108,105,97,110,99,101,83,116,97,114,116)),function(y,z)if y==n then v[z.UserId]=true end
if z==n then v[y.UserId]=true end end)hookRemote(w:FindFirstChild(
string.char(79,110,65,108,108,105,97,110,99,101,69,110,100)),function(y,z)if y==n then v[z.UserId]=nil end if z==n then v[y.
UserId]=nil end end)end)local function dodgeDeath(w)local x=getHRP()local y=
getHum()if not(x and y and y.Health>0)then return end local z=x.CFrame local A=
tick()local B=j.Heartbeat:Connect(function()if tick()-A>w or y.Health<=0 then
conn:Disconnect()if y.Health>0 then x.CFrame=z x.AssemblyLinearVelocity=Vector3.
zero end return end x.CFrame=CFrame.new(z.Position.X,-199996.48,z.Position.Z)x.
AssemblyLinearVelocity=Vector3.zero end)end local function setupDeathDodge(w)if
not w then return end local x=w.ChildAdded:Connect(function(x)if not p.
DeathDodge then return end if x.Name==string.char(84,114,105,100,101,110,116,71,114,97,98,90)then task.spawn(function()
dodgeDeath(1.3)end)end end)table.insert(u,x)local y=w:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if y then local z=y.AnimationPlayed:Connect(function(z)if not p.
DeathDodge then return end local A=z.Animation if A and(z.Name==string.char(83,97,100,100,105,95,90,95,65,116,116,97,99,107)
or(A.AnimationId and A.AnimationId:find(string.char(83,97,100,100,105,95,90))))then task.spawn(function()
dodgeDeath(1)end)end end)table.insert(u,z)end end n.CharacterAdded:Connect(
function(w)task.wait(1)if p.DeathDodge then setupDeathDodge(w)end end)if n.
Character then task.spawn(function()task.wait(1)if p.DeathDodge then
setupDeathDodge(n.Character)end end)end local function applyNoClip(w)if s then s
:Disconnect()s=nil end p.NoClip=w if not w then local x=getChar()if x then for y
,z in ipairs(x:GetDescendants())do if z:IsA(string.char(66,97,115,101,80,97,114,116))then pcall(function()z.
CanCollide=true end)end end end return end s=j.Stepped:Connect(function()local x
=getChar()if not x then return end for y,z in ipairs(x:GetDescendants())do if z:
IsA(string.char(66,97,115,101,80,97,114,116))then pcall(function()z.CanCollide=false end)end end end)end
local function applyWalkWater(w)p.WalkWater=w local x=workspace:FindFirstChild(
string.char(77,97,112))local y=x and x:FindFirstChild(string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))if not y then return end
pcall(function()y.Size=w and Vector3.new(1000,112,1000)or Vector3.new(1000,80,
1000)end)end local function applyUnbreakable(w)if not w then return end pcall(
function()if w:GetAttribute(string.char(85,110,98,114,101,97,107,97,98,108,101,65,108,108))~=true then w:SetAttribute(
string.char(85,110,98,114,101,97,107,97,98,108,101,65,108,108),true)end end)end local function enableUnbreakable()for w,x in
ipairs(t)do x:Disconnect()end t={}if not p.Unbreakable then return end
local function hook(w)if not w then return end applyUnbreakable(w)table.insert(t
,w:GetAttributeChangedSignal(string.char(85,110,98,114,101,97,107,97,98,108,101,65,108,108)):Connect(function()if p.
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
x)local y=x while y and y~=game do if y:IsA(string.char(71,117,105,79,98,106,101,99,116))and not y.Visible then
return false end if y:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114))and not y.Enabled then return false
end y=y.Parent end return true end local function textMatchesInCombat(x)if type(
x)~=string.char(115,116,114,105,110,103)or#x==0 then return false end local y=x:lower()return y:find(
string.char(105,110,32,99,111,109,98,97,116),1,true)~=nil or(y:find(string.char(99,111,109,98,97,116),1,true)~=nil and#y<40)or x:find(
'\u{6226}\u{95d8}\u{4e2d}',1,true)~=nil or x:find('\u{4ea4}\u{6226}\u{4e2d}',1,
true)~=nil end local function textMatchesBountyRisk(x)if type(x)~=string.char(115,116,114,105,110,103)or#x==
0 then return false end local y=x:lower()return y:find(string.char(97,116,32,114,105,115,107),1,true)~=nil or
y:find(string.char(98,111,117,110,116,121,32,97,116,32,114,105,115,107),1,true)~=nil or y:find(string.char(104,111,110,111,114,32,97,116,32,114,105,115,107),1,true)~=nil or(x
:find('\u{8cde}\u{91d1}',1,true)~=nil and(x:find('\u{5371}\u{967a}',1,true)~=nil
or x:find('\u{30ea}\u{30b9}\u{30af}',1,true)~=nil))end local function
scanInCombatLabels()local x=n:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if not x then return
end w.Labels={}w.RiskLabels={}for y,z in ipairs(x:GetDescendants())do if(z:IsA(
string.char(84,101,120,116,76,97,98,101,108))or z:IsA(string.char(84,101,120,116,66,117,116,116,111,110)))then local A=z.Text if textMatchesInCombat(A)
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
return end local A=n:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))if not A then return end for B,C
in ipairs(A:GetDescendants())do if(C:IsA(string.char(84,101,120,116,76,97,98,101,108))or C:IsA(string.char(84,101,120,116,66,117,116,116,111,110)))and
isVisibleChain(C)and not x.Seen[C]then local D=C.Text:lower()if D:find(
string.char(99,97,110,110,111,116,32,97,116,116,97,99,107,32,112,108,97,121,101,114,115,32,105,110,32,97,32,115,97,102,101,32,122,111,110,101),1,true)or D:find(
'\u{30bb}\u{30fc}\u{30d5}\u{30be}\u{30fc}\u{30f3}\u{5185}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}'
,1,true)then x.Seen[C]=true p.SafeZoneSkip[z.UserId]=true p.Target=nil p.
TargetIndex=1 return end if D:find(string.char(99,97,110,110,111,116,32,97,116,116,97,99,107,32,112,108,97,121,101,114,115,32,111,110,32,116,104,101,32,115,97,109,101,32,116,101,97,109),1,
true)or D:find(string.char(99,97,110,110,111,116,32,97,116,116,97,99,107,32,97,108,108,105,101,100,32,112,108,97,121,101,114,115),1,true)or D:find(
'\u{540c}\u{3058}\u{30c1}\u{30fc}\u{30e0}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}'
,1,true)or D:find(
'\u{5473}\u{65b9}\u{306e}\u{30d7}\u{30ec}\u{30a4}\u{30e4}\u{30fc}',1,true)then x
.Seen[C]=true if n.Team and z.Team and z.Team==n.Team then p.AllyBlacklist[z.
UserId]=true end p.Target=nil p.TargetIndex=1 return end end end end local y={}
local function removeNameESP(z)if z.Character and z.Character:FindFirstChild(
string.char(72,101,97,100))then local A=z.Character.Head:FindFirstChild(string.char(65,66,78,97,109,101,69,83,80))if A then A:
Destroy()end end if y[z]then for A,B in ipairs(y[z])do pcall(function()B:
Disconnect()end)end y[z]=nil end end local function addNameESP(z)if z==n then
return end removeNameESP(z)local function setup(A)local B=A:WaitForChild(string.char(72,101,97,100),
5)local C=A:WaitForChild(string.char(72,117,109,97,110,111,105,100),5)local D=A:WaitForChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116),
5)if not(B and C and D)then return end local E=B:FindFirstChild(string.char(65,66,78,97,109,101,69,83,80))if E
then E:Destroy()end local F=Instance.new(string.char(66,105,108,108,98,111,97,114,100,71,117,105))F.Name=string.char(65,66,78,97,109,101,69,83,80)F.Size
=UDim2.new(0,200,0,30)F.StudsOffset=Vector3.new(0,3,0)F.AlwaysOnTop=true F.
Adornee=B F.Parent=B local G=Instance.new(string.char(70,114,97,109,101))G.Size=UDim2.new(0,24,0,24)G.
Position=UDim2.new(0,0,0.5,-12)G.BackgroundTransparency=1 G.Parent=F local H=
Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))H.Size=UDim2.new(1,0,1,0)H.BackgroundTransparency=1 H.
BorderSizePixel=0 H.Parent=G Instance.new(string.char(85,73,67,111,114,110,101,114),H).CornerRadius=UDim.new(1,
0)local I=Instance.new(string.char(84,101,120,116,76,97,98,101,108))I.AnchorPoint=Vector2.new(0,0.5)I.Position=
UDim2.new(0,30,0.5,0)I.Size=UDim2.new(1,-30,1,0)I.BackgroundTransparency=1 I.
TextColor3=Color3.new(1,1,1)I.TextStrokeTransparency=0.5 I.Font=Enum.Font.
GothamBold I.TextScaled=true I.RichText=true I.TextXAlignment=Enum.
TextXAlignment.Left I.Parent=F task.spawn(function()local J,K=pcall(function()
return g:GetUserThumbnailAsync(z.UserId,Enum.ThumbnailType.HeadShot,Enum.
ThumbnailSize.Size48x48)end)if J and K and H and H.Parent then H.Image=K end end
)local function update()if not(D and n.Character and n.Character:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)))then return end local J=n.Character.HumanoidRootPart local K
=(J.Position-D.Position).Magnitude I.Text=string.format(
[[<font color=string.char(114,103,98,40,50,53,53,44,50,53,53,44,50,53,53,41)>%s</font> <font color=string.char(114,103,98,40,48,44,50,53,53,44,48,41)>%.0fm</font>
<font color=string.char(114,103,98,40,48,44,50,53,53,44,50,53,53,41)>[%d/%d]</font>]]
,z.Name,K,math.floor(C.Health),math.max(1,math.floor(C.MaxHealth)))end update()
local J=y[z]or{}table.insert(J,C.HealthChanged:Connect(update))table.insert(J,j.
RenderStepped:Connect(update))y[z]=J end local A=y[z]or{}table.insert(A,z.
CharacterAdded:Connect(setup))y[z]=A if z.Character then setup(z.Character)end
end for z,A in ipairs(g:GetPlayers())do addNameESP(A)end g.PlayerAdded:Connect(
function(z)addNameESP(z)end)g.PlayerRemoving:Connect(function(z)removeNameESP(z)
end)local z={}local A=0.3 local function isInSafeZone(B)local C=tick()local D=z[
B.UserId]if D and D.expires>C then return D.inSafe end local E=false local F=B.
Character local G=F and F:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local H=workspace:
FindFirstChild(string.char(95,87,111,114,108,100,79,114,105,103,105,110))if G and H then local I=H:FindFirstChild(
string.char(83,97,102,101,90,111,110,101,115))or H for J,K in ipairs(I:GetChildren())do local L=K:FindFirstChild(
string.char(77,101,115,104))if L and K:IsA(string.char(66,97,115,101,80,97,114,116))then if(G.Position-K.Position).Magnitude<=K.
Size.X*L.Scale.X/2 then E=true break end end end end z[B.UserId]={inSafe=E,
expires=C+A}return E end local function isPvpOff(B)return B:GetAttribute(
string.char(80,118,112,68,105,115,97,98,108,101,100))==true end local function isLevelEligible(B)if B==n then return
false end local C=getLevel(n)if not C or C<=0 then return true end local D=
getLevel(B)if not D or D<=0 then return false end return D>=C*(1-d.
LevelTolerance)and D<=C*(1+d.LevelTolerance)end local function inKillOnSight(B)
for C,D in ipairs(d.KillOnSightList)do if D==B.Name then return true end end
return false end local function isUnderwater(B)local C=B.Character local D=C and
C:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if not D then return false end return D.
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
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local H=F and F:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if G and H
and H.Health>0 then if(G.Position-C.Position).Magnitude<=B then return true end
end end end return false end local function hookPlayer(B)if B==n then return end
local C={}local function hookChar(D)for E,F in ipairs(C)do F:Disconnect()end C={
}local E=D:WaitForChild(string.char(72,117,109,97,110,111,105,100),5)if not E then return end table.insert(C,E.
Died:Connect(function()local F=getHRP()local G=D:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if F and G and(F.Position-G.Position).Magnitude<=2000 then q.
TotalKills=q.TotalKills+1 end end))end B.CharacterAdded:Connect(hookChar)if B.
Character then hookChar(B.Character)end end for B,C in ipairs(g:GetPlayers())do
hookPlayer(C)end g.PlayerAdded:Connect(hookPlayer)local B=false local function
doHopOnce()local C=h local D=C:FindFirstChild(string.char(95,95,83,101,114,118,101,114,66,114,111,119,115,101,114))if not D then
return false end local E=false for F=1,100 do if E then break end if not p.
Loaded or p.HopState~=string.char(104,111,112,112,105,110,103)then break end local G,H=pcall(function()return D
:InvokeServer(F)end)if G and type(H)==string.char(116,97,98,108,101)then for I,J in pairs(H)do if type(
J)==string.char(116,97,98,108,101)and type(J.Bounty)==string.char(110,117,109,98,101,114)and J.Bounty>=p.HopMinBounty then local K
=pcall(function()D:InvokeServer(string.char(116,101,108,101,112,111,114,116),I)end)if K then E=true break end end
end end task.wait(0.1)end return E end local function startHopLoop()if B then
return end B=true task.spawn(function()while p.Loaded and p.HopState==string.char(104,111,112,112,105,110,103)
do local C=doHopOnce()if C then p.HopState=string.char(111,102,102)p.StartupTime=tick()q.LastBounty
=0 task.wait(3)else task.wait(1)end end B=false end)end task.spawn(function()
task.wait(1)q.StartBounty=getBounty(n)q.LastBounty=q.StartBounty while p.Loaded
do task.wait(1)local C=getBounty(n)or 0 if q.LastBounty==0 then q.LastBounty=C
end if tick()-p.StartupTime<d.HopGraceSeconds then q.LastBounty=C continue end
if C<q.LastBounty then local D=q.LastBounty-C q.BountyEarned=math.max(0,q.
BountyEarned-D)q.LastBounty=C if p.HopState~=string.char(104,111,112,112,105,110,103)then p.HopState=string.char(104,111,112,112,105,110,103)
startHopLoop()end elseif C>q.LastBounty then q.BountyEarned=q.BountyEarned+(C-q.
LastBounty)q.LastBounty=C end end end)task.spawn(function()task.wait(2)for C=1,5
do if not p.Loaded then return end local D=false local E=workspace:
FindFirstChild(string.char(77,97,112))if E then for F,G in ipairs({string.char(67,105,114,99,108,101,73,115,108,97,110,100),
string.char(71,104,111,115,116,83,104,105,112,73,110,116,101,114,105,111,114)})do local H=E:FindFirstChild(G)if H then for I,J in ipairs(H
:GetDescendants())do if J.Name==string.char(76,97,118,97,80,97,114,116,115)then J:Destroy()D=true end end end
end end if D then return end task.wait(2)end end)task.spawn(function()if not d.
AutoJoinTeam then return end task.wait(2)for C=1,15 do if not p.Loaded or n.Team
then return end local D=getRemotes()if D then pcall(function()D:InvokeServer(
string.char(83,101,116,84,101,97,109),d.AutoJoinTeam)end)task.wait(0.3)if n.Team then return end end task.
wait(2)end end)local function forceFPSBoost()local C=game:GetService(string.char(76,105,103,104,116,105,110,103))
local D=workspace:FindFirstChildOfClass(string.char(84,101,114,114,97,105,110))if D then D.WaterWaveSize=0 D.
WaterWaveSpeed=0 D.WaterReflectance=0 D.WaterTransparency=0 end C.GlobalShadows=
false C.FogEnd=9e9 pcall(function()settings().Rendering.QualityLevel=1 end)for E
,F in pairs(game:GetDescendants())do if F:IsA(string.char(80,97,114,116))or F:IsA(string.char(85,110,105,111,110,79,112,101,114,97,116,105,111,110))
or F:IsA(string.char(77,101,115,104,80,97,114,116))or F:IsA(string.char(67,111,114,110,101,114,87,101,100,103,101,80,97,114,116))or F:IsA(string.char(84,114,117,115,115,80,97,114,116))then pcall(
function()F.Material=Enum.Material.Plastic F.Reflectance=0 end)elseif F:IsA(
string.char(68,101,99,97,108))then pcall(function()F.Transparency=1 end)elseif F:IsA(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114)
)or F:IsA(string.char(84,114,97,105,108))then pcall(function()F.Lifetime=NumberRange.new(0)end)elseif F
:IsA(string.char(69,120,112,108,111,115,105,111,110))then pcall(function()F.BlastPressure=1 F.BlastRadius=1 end)end
end for E,F in pairs(C:GetDescendants())do if F:IsA(string.char(66,108,117,114,69,102,102,101,99,116))or F:IsA(
string.char(83,117,110,82,97,121,115,69,102,102,101,99,116))or F:IsA(string.char(67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,102,102,101,99,116))or F:IsA(string.char(66,108,111,111,109,69,102,102,101,99,116))or F:
IsA(string.char(68,101,112,116,104,79,102,70,105,101,108,100,69,102,102,101,99,116))then pcall(function()F.Enabled=false end)end end for E,
F in pairs(workspace:GetDescendants())do if F:IsA(string.char(70,111,114,99,101,70,105,101,108,100))or F:IsA(
string.char(83,112,97,114,107,108,101,115))or F:IsA(string.char(83,109,111,107,101))or F:IsA(string.char(70,105,114,101))then pcall(function()F:Destroy()end)
end end end task.spawn(function()task.wait(0.5)while p.Loaded do pcall(
forceFPSBoost)task.wait(60)end end)local C,D=0,0 j.RenderStepped:Connect(
function()C=C+1 end)task.spawn(function()while p.Loaded do task.wait(1)D=C C=0
end end)task.spawn(function()task.wait(1)applyWalkWater(true)while p.Loaded do
task.wait(5)if p.WalkWater then local E=workspace:FindFirstChild(string.char(77,97,112))local F=E
and E:FindFirstChild(string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))if F and F.Size.Y<100 then pcall(function
()F.Size=Vector3.new(1000,112,1000)end)end end end end)task.spawn(function()
while p.Loaded do local E=getChar()if E then local F,G=getRemotes()if G then
pcall(function()G:FireServer(string.char(75,101,110),true)end)end if F then pcall(function()if not
E:HasTag(string.char(66,117,115,111))then F:InvokeServer(string.char(66,117,121,72,97,107,105),string.char(66,117,115,111))elseif not E:
FindFirstChild(string.char(72,97,115,66,117,115,111))then F:InvokeServer(string.char(66,117,115,111))end end)end if G and
isEnemyWithinRange(d.V3ActivationRange)then pcall(function()G:FireServer(
string.char(65,99,116,105,118,97,116,101,65,98,105,108,105,116,121))end)end pcall(function()local H=n:FindFirstChild(string.char(66,97,99,107,112,97,99,107))
local I=H and H:FindFirstChild(string.char(65,119,97,107,101,110,105,110,103))local J=E:FindFirstChild(string.char(82,97,99,101,69,110,101,114,103,121)
)local K=E:FindFirstChild(string.char(82,97,99,101,84,114,97,110,115,102,111,114,109,101,100))if I and J and K and J.Value>=1 and
not K.Value then I.RemoteFunction:InvokeServer({true})end end)end task.wait(0.5)
end end)local function getNearestAttackableHRPPos()local E=getHRP()if not E then
return nil end local F,G=nil,math.huge for H,I in ipairs(g:GetPlayers())do if
isAttackable(I)then local J=I.Character local K=J and J:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local L=J and J:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if K and L
and L.Health>0 then local M=(K.Position-E.Position).Magnitude if M<G then G=M F=
K.Position end end end end return F end task.spawn(function()while p.Loaded do
task.wait(d.AimPosUpdateRate)local E=p.CameraLock or p.AutoCombo or p.AutoM1 or
p.GunAimbot if not E then p.AimPos=nil continue end local F=p.Target local G=F
and F.Character local H=G and G:FindFirstChild(string.char(72,101,97,100))local I=G and G:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if H then p.AimPos=H.Position elseif I then p.
AimPos=I.Position else p.AimPos=getNearestAttackableHRPPos()end end end)pcall(
function()local E E=hookmetamethod(game,string.char(95,95,110,97,109,101,99,97,108,108),newcclosure(function(F,...)
local G=p.AimPos local H=getnamecallmethod()local I={...}if p.GunAimbot and G
and H==string.char(70,105,114,101,83,101,114,118,101,114)then if tostring(F):find(string.char(83,104,111,111,116,71,117,110,69,118,101,110,116))then local J=p.
Target if J and J.Character then local K=J.Character:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)
)or J.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if K then I[1]=G I[2]={K}
return E(F,o(I))end end end end if not G then return E(F,...)end if H==
string.char(73,110,118,111,107,101,83,101,114,118,101,114)then local J=I[1]if(J==string.char(88)or J==string.char(67))and typeof(I[2])==string.char(86,101,99,116,111,114,51)
then I[2]=G return E(F,o(I))end return E(F,...)end if H==string.char(70,105,114,101,83,101,114,118,101,114)then if
typeof(I[1])==string.char(86,101,99,116,111,114,51)then I[1]=G elseif typeof(I[2])==string.char(86,101,99,116,111,114,51)then I[2]=G
elseif typeof(I[2])==string.char(67,70,114,97,109,101)then I[2]=CFrame.new(G)end return E(F,o(I))end
return E(F,...)end))end)j:BindToRenderStep(string.char(65,66,65,105,109,76,111,99,107),Enum.RenderPriority.
Camera.Value+1,function()if not p.CameraLock then return end local E=p.Target if
not E or not E.Character then return end local F=E.Character:FindFirstChild(
string.char(72,101,97,100))if not F then return end local G=workspace.CurrentCamera if not G then
return end G.CFrame=CFrame.lookAt(G.CFrame.Position,F.Position)end)local E={[
string.char(67,111,109,98,97,116)]=true,[string.char(68,97,114,107,32,83,116,101,112)]=true,[string.char(69,108,101,99,116,114,105,99,32,67,108,97,119)]=true,[string.char(68,114,97,103,111,110,32,84,97,108,111,110)]=true,[
string.char(83,117,112,101,114,104,117,109,97,110)]=true,[string.char(68,101,97,116,104,32,83,116,101,112)]=true,[string.char(83,104,97,114,107,109,97,110,32,75,97,114,97,116,101)]=true,[string.char(71,111,100,104,117,109,97,110)]=
true,[string.char(83,97,110,103,117,105,110,101,32,65,114,116)]=true}local function getToolType(F)local G=F:GetAttribute(
string.char(87,101,97,112,111,110,84,121,112,101))or F:GetAttribute(string.char(73,116,101,109,84,121,112,101))if type(G)==string.char(115,116,114,105,110,103)then local H=G:
lower()if H:find(string.char(115,119,111,114,100))then returnstring.char(83,119,111,114,100)end if H:find(string.char(103,117,110))then returnstring.char(71,117,110)
end if H:find(string.char(109,101,108,101,101))or H:find(string.char(102,105,103,104,116,105,110,103))then returnstring.char(70,105,103,104,116,105,110,103)end if H:find(
string.char(102,114,117,105,116))then returnstring.char(70,114,117,105,116)end end if F:GetAttribute(string.char(83,119,111,114,100,84,121,112,101))then return
string.char(83,119,111,114,100)end if F:GetAttribute(string.char(71,117,110,84,121,112,101))then returnstring.char(71,117,110)end if F:GetAttribute(
string.char(70,114,117,105,116,84,121,112,101))then returnstring.char(70,114,117,105,116)end if E[F.Name]then returnstring.char(70,105,103,104,116,105,110,103)end if F:
FindFirstChild(string.char(83,119,111,114,100,82,101,109,111,116,101))then returnstring.char(83,119,111,114,100)end if F:FindFirstChild(
string.char(71,117,110,82,101,109,111,116,101))then returnstring.char(71,117,110)end if F:FindFirstChild(string.char(70,114,117,105,116,82,101,109,111,116,101))then return
string.char(70,114,117,105,116)end return nil end local function findToolByType(F)local G=n.Character if
G then for H,I in ipairs(G:GetChildren())do if I:IsA(string.char(84,111,111,108))and getToolType(I)==
F then return I,true end end end local H=n:FindFirstChild(string.char(66,97,99,107,112,97,99,107))if not H
then return nil end for I,J in ipairs(H:GetChildren())do if J:IsA(string.char(84,111,111,108))and
getToolType(J)==F then return J,false end end return nil end local function
equipTool(F)local G=getChar()if not G then return false end local H=G:
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if not H then return false end return pcall(
function()H:EquipTool(F)end)end local function fireKey(F)local G=Enum.KeyCode[F]
if not G then return end pcall(function()k:SendKeyEvent(true,G,false,game)task.
wait(0.03)k:SendKeyEvent(false,G,false,game)end)end local function
snapFaceToTarget()local F=p.Target if not F or not F.Character then return end
local G=F.Character:FindFirstChild(string.char(72,101,97,100))local H=getHRP()if not(G and H)then
return end safeSetCFrame(H,CFrame.lookAt(H.CFrame.Position,G.Position))end
local function moveMouseToTarget()local F=p.Target if not F or not F.Character
then return end local G=F.Character:FindFirstChild(string.char(72,101,97,100))if not G then return
end local H=workspace.CurrentCamera if not H then return end local I,J=H:
WorldToViewportPoint(G.Position)if not J then return end pcall(function()k:
SendMouseMoveEvent(I.X,I.Y,game)end)end task.spawn(function()while p.Loaded do
task.wait(0.08)local F=p.Target if not F or not F.Character then continue end
local G=F.Character:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))local H=F.Character:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local I=getHRP()if not(G and G.Health>0 and H
and I)then continue end if not isAttackable(F)then continue end if(H.Position-I.
Position).Magnitude>d.SkillMaxRange then continue end local J=d.ComboOrder local
K=#J if K==0 then continue end local L=J[p.ComboIndex]local M,N=findToolByType(L
)if not M then p.ComboIndex=(p.ComboIndex%K)+1 continue end p.ComboIndex=(p.
ComboIndex%K)+1 p.CurrentComboWeapon=L if L==string.char(70,105,103,104,116,105,110,103)and(H.Position-I.Position
).Magnitude>80 then continue end if not N then if not equipTool(M)then continue
end task.wait(d.EquipWait)end local O=p.Target if not O or not O.Character then
continue end local P=d.SkillKeys[L]or{string.char(90),string.char(88),string.char(67),string.char(86),string.char(70)}local Q=d.
SkillCooldowns[L]or{}for R,S in ipairs(P)do local T=r[L]local U=Q[R]or 0.5 local
V=tick()if T and(T[S]or 0)>V then continue end snapFaceToTarget()
moveMouseToTarget()fireKey(S)if T then T[S]=tick()+U end task.wait(d.
SkillInterval)end end end)local F=false local function chaseLoop(G)local H=
getHum()if H then H:ChangeState(Enum.HumanoidStateType.Physics)end do local I=
getHRP()if I and I.Position.Y<5 then safeSetCFrame(I,CFrame.new(I.Position.X,p.
MinFlyHeight+20,I.Position.Z))end end local I,J,K=0,false,nil local L,M=nil,0
local N=d.OrbitSpeedPercent/10 local O=N local P=(math.random()>0.5)and 1 or-1
local Q=tick()+math.random(2,5)local R,S=false,0 while p.TPChase and p.Target==G
and p.Loaded do local T=getHRP()local U=G.Character local V=U and U:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local W=U and U:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if not(T and V and W)or W.Health<=0 then break end local X=V.Position
local Y=T.Position local Z=(X-Y).Magnitude local _=p.ChaseSpeed if Z<=d.
CloseChaseRange then _=p.ChaseSpeed*d.CloseChaseMultiplier end if not R and Z>p.
MaxTargetDistance then local aa=false for ab,ac in ipairs(g:GetPlayers())do if
ac~=n and ac~=G then local ad=ac.Character and ac.Character:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local ae=ac.Character and ac.Character:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if ad and ae and ae.Health>0 and(ad.Position-Y).Magnitude<=1500 then
aa=true break end end end if not aa then R=true S=tick()+3 T.Anchored=true else
p.Target=nil break end end if R then if Z<=p.MaxTargetDistance then R=false T.
Anchored=false safeSetCFrame(T,CFrame.new(T.Position.X,math.max(T.Position.Y,p.
MinFlyHeight),T.Position.Z))J=false K=nil elseif tick()>=S then R=false T.
Anchored=false p.FarBlacklist[G.UserId]=tick()+10 p.Target=nil break else task.
wait(0.05)end end if not R then local aa=X+Vector3.new(0,p.OrbitHeight,0)if aa.Y
<p.MinFlyHeight then aa=Vector3.new(aa.X,p.MinFlyHeight,aa.Z)end local ab=(
Vector3.new(X.X,Y.Y,X.Z)-Y).Magnitude if not J and ab<p.OrbitRadius+10 then J=
true local ac=Y-aa I=math.atan2(ac.Z,ac.X)K=aa end if J then local ac=math.min(
task.wait(),0.05)if K and(K-aa).Magnitude>60 then K=aa end if not K then K=aa
end K=K:Lerp(aa,math.min(1,15*ac))if K.Y<p.MinFlyHeight then K=Vector3.new(K.X,p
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
end for ab,ac in ipairs(aa:GetChildren())do if ac:IsA(string.char(84,111,111,108))then return ac end
end for ab,ac in ipairs(aa:GetDescendants())do if ac:IsA(string.char(84,111,111,108))then return ac
end end return nil end local function getRange()local aa=getChar()if aa and(aa:
FindFirstChild(string.char(66,117,100,100,104,97))or(getHRP()and getHRP():FindFirstChild(string.char(66,117,100,100,104,97))))then
return d.BuddhaFastRange end return p.AttackRange end local function autoM1()
local aa=getChar()local ab=getHRP()if not(aa and ab)then return end local ac=
getEquippedTool()if not ac then return end local ad=getRange()local ae={}local
af=nil for ag,G in ipairs(g:GetPlayers())do if G~=n and isAttackable(G)then
local H=G.Character local I=H and H:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local J=H
and H:FindFirstChild(string.char(72,101,97,100))local K=H and H:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if
H and I and J and K and K.Health>0 and not H:GetAttribute(string.char(73,115,66,111,97,116))then if(I.
Position-ab.Position).Magnitude<=ad then table.insert(ae,{H,J})if not af then af
=J end end end end end if not af then return end if ac:FindFirstChild(
string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101))then local ag=1 for G,H in ipairs(ae)do local I=H[1]:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if I then local J=(I.Position-ab.Position).
Unit pcall(function()ac.LeftClickRemote:FireServer(J,ag)end)ag=ag+1 end end
return end local ag=h:FindFirstChild(string.char(77,111,100,117,108,101,115))local G=ag and ag:FindFirstChild(
string.char(78,101,116))if not G then return end local H=G:FindFirstChild(string.char(82,69,47,82,101,103,105,115,116,101,114,65,116,116,97,99,107))
local I=G:FindFirstChild(string.char(82,69,47,82,101,103,105,115,116,101,114,72,105,116))if not(H and I)then return end pcall(
function()H:FireServer(0.1)I:FireServer(af,ae)end)end local function
collectLeftClickRemotes()local aa={}local ab=getChar()if ab then for ac,ad in
ipairs(ab:GetDescendants())do if ad:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116))and ad.Name==
string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101)then aa[ad]=true end end end local ac=n:FindFirstChild(
string.char(66,97,99,107,112,97,99,107))if ac then for ad,ae in ipairs(ac:GetDescendants())do if ae:IsA(
string.char(82,101,109,111,116,101,69,118,101,110,116))and ae.Name==string.char(76,101,102,116,67,108,105,99,107,82,101,109,111,116,101)then aa[ae]=true end end end return
aa end local function getNearestEnemyHRP()local aa=getHRP()if not aa then return
nil end local ab,ac=nil,math.huge for ad,ae in ipairs(g:GetPlayers())do if ae~=n
and isAttackable(ae)then local af=ae.Character local ag=af and af:
FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local G=af and af:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if ag and G and G.Health>0 and not af:GetAttribute(string.char(73,115,66,111,97,116))then
local H=(ag.Position-aa.Position).Magnitude if H<ac then ac=H ab=ag end end end
end return ab end local function fruitM1Tick()local aa=getChar()local ab=getHRP(
)if not(aa and ab)then return end local ac=collectLeftClickRemotes()local ad=
getNearestEnemyHRP()local ae=ad and(ad.Position-ab.Position).Unit or ab.CFrame.
LookVector for af in pairs(ac)do if not af.Parent then ac[af]=nil else pcall(
function()af:FireServer(ae,1)end)end end end task.spawn(function()while p.Loaded
do task.wait(d.FruitM1Interval)if not p.FruitM1 then continue end if p.HopState
~=string.char(111,102,102)then continue end pcall(fruitM1Tick)end end)local function priorityScore(
aa,ab)local ac=aa.Character local ad=ac and ac:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)
)local ae=ac and ac:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if not(ad and ae)then
return math.huge end if inKillOnSight(aa)then return-1E9 end local af=ab and(ad.
Position-ab).Magnitude or math.huge local ag=d.TargetPriority if ag==string.char(87,101,97,107,101,115,116)
then return ae.Health end if ag==string.char(72,105,103,104,101,115,116,76,101,118,101,108)then return-(getLevel(aa)or 0)end
if ag==string.char(72,105,103,104,101,115,116,66,111,117,110,116,121)then return-(getBounty(aa)or 0)end return af end
local function rebuildTargetList()local aa=getHRP()local ab={}if aa then for ac,
ad in pairs(p.FarBlacklist)do if tick()>=ad then p.FarBlacklist[ac]=nil end end
for ac in pairs(p.SafeZoneSkip)do local ad=g:GetPlayerByUserId(ac)if not ad or
not isInSafeZone(ad)then p.SafeZoneSkip[ac]=nil end end local ac=aa.Position for
ad,ae in ipairs(g:GetPlayers())do if ae~=n and not p.FarBlacklist[ae.UserId]and
isAttackable(ae)then local af=ae.Character local ag=af and af:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local G=af and af:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if ag and
G and G.Health>0 and not af:GetAttribute(string.char(73,115,66,111,97,116))then local H=(ag.Position-ac).
Magnitude if H<=p.MaxTargetDistance or inKillOnSight(ae)then table.insert(ab,{
Player=ae,Distance=H,Score=priorityScore(ae,ac)})end end end end table.sort(ab,
function(ad,ae)return ad.Score<ae.Score end)end p.TargetList=ab if#ab==0 or p.
HopState~=string.char(111,102,102)then p.TargetIndex=1 p.Target=nil else if p.TargetIndex>#ab then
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
HopState==string.char(111,102,102)then local ab=getChar()local ac=getHum()if ab and ac and ac.Sit
and ac.Health>0 then if p.Target or isBountyLossCombat()or isInCombat()then aa=
true local ad,ae,af,ag=p.TPChase,p.AutoM1,p.AutoCombo,p.FruitM1 p.TPChase,p.
AutoM1,p.AutoCombo,p.FruitM1=false,false,false,false ac.Jump=true pcall(function
()ac:ChangeState(Enum.HumanoidStateType.Jumping)end)task.wait(0.2)ac.Sit=false
task.wait(0.5)p.TPChase,p.AutoM1,p.AutoCombo,p.FruitM1=ad,ae,af,ag aa=false end
end end end end)task.spawn(function()while p.Loaded do task.wait(0.2)if tick()-p
.StartupTime<d.HopGraceSeconds then continue end if p.HopState==string.char(111,102,102)and not p.
Target then p.HopState=string.char(119,97,105,116,105,110,103)p.HopStartTime=tick()end if p.HopState==
string.char(119,97,105,116,105,110,103)then local ab=getHRP()local ac=getHum()if ab and ac then local ad=
workspace:FindFirstChild(string.char(77,97,112))local ae=ad and ad:FindFirstChild(
string.char(87,97,116,101,114,66,97,115,101,45,80,108,97,110,101))local af if ae then af=ae.Position.Y+(ae.Size.Y/2)+d.
WaterSurfaceMargin else af=ab.Position.Y end if not ab.Anchored then pcall(
function()ac:ChangeState(Enum.HumanoidStateType.Physics)ac.PlatformStand=true
end)ab.Anchored=true end ab.CFrame=CFrame.new(ab.Position.X,af,ab.Position.Z)ab.
AssemblyLinearVelocity=Vector3.zero if not isInCombat()and not
isBountyLossCombat()then p.HopState=string.char(104,111,112,112,105,110,103)ab.Anchored=false pcall(function()
ac.PlatformStand=false ac:ChangeState(Enum.HumanoidStateType.Running)end)
startHopLoop()end end elseif p.HopState==string.char(104,111,112,112,105,110,103)then p.Target=nil p.AimPos=nil
local ab=getHRP()if ab and ab.Anchored then ab.Anchored=false local ac=getHum()
if ac then ac.PlatformStand=false pcall(function()ac:ChangeState(Enum.
HumanoidStateType.Running)end)end end end end end)task.spawn(function()while p.
Loaded do task.wait(0.1)local ab=getChar()local ac=ab and ab:
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))local ad=ab and ab:FindFirstChild(
string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))if ac and ad and ac.Health>0 then if p.LastHealth==0 then p.
LastHealth=ac.Health elseif ac.Health<p.LastHealth then local ae=nil local af=
200 for ag,G in ipairs(g:GetPlayers())do if G~=n and not isPvpOff(G)then local H
=G.Character local I=H and H:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))local J=H and H:
FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))if I and J and J.Health>0 then local K=(I.
Position-ad.Position).Magnitude if K<=af then af=K ae=G end end end end if ae
then p.TimeoutBlacklist[ae.UserId]=nil p.FarBlacklist[ae.UserId]=nil p.
AllyBlacklist[ae.UserId]=nil p.SafeZoneSkip[ae.UserId]=nil p.Target=ae p.
TrackedTarget=ae p.TrackedSince=tick()p.HopState=string.char(111,102,102)end end p.LastHealth=ac.
Health elseif ac and ac.Health<=0 then p.LastHealth=0 end end end)local ab=0
local ac=0 local ad=j.Heartbeat:Connect(function()pcall(scanAllyMessages)if
tick()-ac>1 then ac=tick()local ad=p.Target rebuildTargetList()if p.Target then
if p.TrackedTarget~=p.Target then p.TrackedTarget=p.Target p.TrackedSince=tick()
elseif tick()-p.TrackedSince>d.TargetHoldLimit then p.TimeoutBlacklist[p.Target.
UserId]=true p.Target=nil p.TargetIndex=1 p.TrackedTarget=nil end else p.
TrackedTarget=nil end if ad and p.Target and d.TargetPriority==string.char(78,101,97,114,101,115,116)then for
ae,af in ipairs(p.TargetList)do if af.Player==ad then p.TargetIndex=ae p.Target=
ad break end end end end if p.TPChase and not F and p.HopState==string.char(111,102,102)then local
ad=p.Target local ae=ad and ad.Character and ad.Character:FindFirstChildOfClass(
string.char(72,117,109,97,110,111,105,100))if ad and ae and ae.Health>0 then F=true task.spawn(function()
chaseLoop(ad)F=false end)end end if p.AutoM1 and p.HopState==string.char(111,102,102)then local ad=
tick()if ad-ab>=0.1 then pcall(autoM1)ab=ad end end end)local ae=Instance.new(
string.char(83,99,114,101,101,110,71,117,105))ae.Name=string.char(65,66,85,73)ae.ResetOnSpawn=false ae.Parent=n:WaitForChild(
string.char(80,108,97,121,101,114,71,117,105))local af=Instance.new(string.char(70,114,97,109,101))af.Size=UDim2.new(0,500,0,430)af.
AnchorPoint=Vector2.new(0.5,0.5)af.Position=UDim2.new(0.5,0,0.5,0)af.
BackgroundColor3=f.MainBg af.BackgroundTransparency=0.3 af.BorderSizePixel=0 af.
Active=true af.Draggable=true af.Visible=false af.Parent=ae Instance.new(
string.char(85,73,67,111,114,110,101,114),af).CornerRadius=UDim.new(0,10)local ag=Instance.new(string.char(85,73,83,116,114,111,107,101),af)ag
.Color=f.Stroke ag.Thickness=1 local G=Instance.new(string.char(70,114,97,109,101))G.Size=UDim2.new(1,0
,0,36)G.BackgroundColor3=f.TitleBarBg G.BackgroundTransparency=0.3 G.
BorderSizePixel=0 G.Parent=af Instance.new(string.char(85,73,67,111,114,110,101,114),G).CornerRadius=UDim.new(0
,10)local H=Instance.new(string.char(70,114,97,109,101))H.Size=UDim2.new(1,0,0,10)H.Position=UDim2.new(
0,0,1,-10)H.BackgroundColor3=f.TitleBarBg H.BackgroundTransparency=0.3 H.
BorderSizePixel=0 H.Parent=G local I=Instance.new(string.char(70,114,97,109,101))I.Size=UDim2.new(1,-16
,0,1)I.Position=UDim2.new(0,8,1,-1)I.BackgroundColor3=f.TitleSep I.
BorderSizePixel=0 I.Parent=G local J=Instance.new(string.char(84,101,120,116,76,97,98,101,108))J.Size=UDim2.new(
0.45,-8,1,0)J.Position=UDim2.new(0,12,0,0)J.BackgroundTransparency=1 J.Text=
string.char(65,117,116,111,32,98,111,117,110,116,121,32,124,32)..getSeaName()J.TextColor3=f.TextPrimary J.Font=Enum.Font.
GothamBold J.TextSize=15 J.TextXAlignment=Enum.TextXAlignment.Left J.
TextTruncate=Enum.TextTruncate.AtEnd J.Parent=G local K=Instance.new(string.char(70,114,97,109,101))K.
Size=UDim2.new(0.42,0,1,-6)K.Position=UDim2.new(0.45,0,0,3)K.
BackgroundTransparency=1 K.Parent=G local L=Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))L.Size=
UDim2.new(0,28,0,28)L.Position=UDim2.new(1,-28,0.5,-14)L.BackgroundColor3=Color3
.fromRGB(200,200,200)L.BackgroundTransparency=0.3 L.BorderSizePixel=0 L.Parent=K
Instance.new(string.char(85,73,67,111,114,110,101,114),L).CornerRadius=UDim.new(1,0)local M=Instance.new(
string.char(70,114,97,109,101))M.Size=UDim2.new(1,-34,1,0)M.Position=UDim2.new(0,0,0,0)M.
BackgroundTransparency=1 M.Parent=K local N=Instance.new(string.char(84,101,120,116,76,97,98,101,108))N.Size=
UDim2.new(1,0,0.5,0)N.Position=UDim2.new(0,0,0,0)N.BackgroundTransparency=1 N.
Text=n.DisplayName N.TextColor3=f.TextPrimary N.Font=Enum.Font.GothamBold N.
TextSize=12 N.TextXAlignment=Enum.TextXAlignment.Right N.TextTruncate=Enum.
TextTruncate.AtEnd N.Parent=M local O=Instance.new(string.char(84,101,120,116,76,97,98,101,108))O.Size=UDim2.new(
1,0,0.5,0)O.Position=UDim2.new(0,0,0.5,0)O.BackgroundTransparency=1 O.Text=string.char(64)..
n.Name O.TextColor3=f.TextSecondary O.Font=Enum.Font.Gotham O.TextSize=10 O.
TextXAlignment=Enum.TextXAlignment.Right O.TextTruncate=Enum.TextTruncate.AtEnd
O.Parent=M task.spawn(function()local P,Q=pcall(function()return g:
GetUserThumbnailAsync(n.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size48x48)end)if P and Q then L.Image=Q end end)local P=Instance.new(
string.char(84,101,120,116,66,117,116,116,111,110))P.Size=UDim2.new(0,26,0,26)P.Position=UDim2.new(1,-60,0,5)P.
BackgroundColor3=f.ButtonBg P.Text='\u{2014}'P.TextColor3=f.ButtonText P.Font=
Enum.Font.GothamBold P.TextSize=14 P.Parent=G Instance.new(string.char(85,73,67,111,114,110,101,114),P).
CornerRadius=UDim.new(0,5)local Q=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))Q.Size=UDim2.new(0,
26,0,26)Q.Position=UDim2.new(1,-30,0,5)Q.BackgroundColor3=f.ButtonBg Q.Text=
'\u{d7}'Q.TextColor3=f.ButtonText Q.Font=Enum.Font.GothamBold Q.TextSize=16 Q.
Parent=G Instance.new(string.char(85,73,67,111,114,110,101,114),Q).CornerRadius=UDim.new(0,5)local R=Instance.
new(string.char(70,114,97,109,101))R.Size=UDim2.new(1,-32,1,-190)R.Position=UDim2.new(0,16,0,44)R.
BackgroundTransparency=1 R.Parent=af local function makeRow(S,T,U)local V=(S-1)*
28 local W=Instance.new(string.char(84,101,120,116,76,97,98,101,108))W.Size=UDim2.new(0,140,0,26)W.Position=UDim2
.new(0,0,0,V)W.BackgroundTransparency=1 W.Text=T W.TextColor3=f.TextPrimary W.
Font=Enum.Font.GothamBold W.TextSize=15 W.TextXAlignment=Enum.TextXAlignment.
Left W.Parent=R local X=Instance.new(string.char(84,101,120,116,76,97,98,101,108))X.Size=UDim2.new(0,10,0,26)X.
Position=UDim2.new(0,140,0,V)X.BackgroundTransparency=1 X.Text=string.char(58)X.TextColor3=f
.TextPrimary X.Font=Enum.Font.GothamBold X.TextSize=15 X.TextXAlignment=Enum.
TextXAlignment.Left X.Parent=R local Y=Instance.new(string.char(84,101,120,116,76,97,98,101,108))Y.Size=UDim2.
new(1,-170,0,26)Y.Position=UDim2.new(0,162,0,V)Y.BackgroundTransparency=1 Y.Text
=U Y.TextColor3=f.TextValue Y.Font=Enum.Font.Gotham Y.TextSize=15 Y.
TextXAlignment=Enum.TextXAlignment.Left Y.TextTruncate=Enum.TextTruncate.AtEnd Y
.Parent=R return Y end local S=makeRow(1,string.char(83,116,97,116,117,115),string.char(73,100,108,101))local T=makeRow(2,
string.char(66,111,117,110,116,121),string.char(48))local U=makeRow(3,string.char(80,108,97,121,101,114,115),string.char(48))local V=makeRow(4,string.char(74,111,98,73,100),string.char(45))local
W=makeRow(5,string.char(84,97,114,103,101,116),string.char(110,105,108))local X=makeRow(6,string.char(66,111,117,110,116,121,32,69,97,114,110,101,100),string.char(48))local Y=
makeRow(7,string.char(84,105,109,101),string.char(48,77,32,48,83))local Z=Instance.new(string.char(84,101,120,116,76,97,98,101,108))Z.Size=UDim2.new(0,20,
0,26)Z.Position=UDim2.new(1,-100,0,0)Z.BackgroundTransparency=1 Z.Text=
'\u{25cf}'Z.Font=Enum.Font.GothamBold Z.TextSize=18 Z.TextColor3=Color3.fromRGB(
0,255,100)Z.TextXAlignment=Enum.TextXAlignment.Left Z.Parent=R local _=Instance.
new(string.char(84,101,120,116,76,97,98,101,108))_.Size=UDim2.new(0,80,0,26)_.Position=UDim2.new(1,-80,0,0)_.
BackgroundTransparency=1 _.Text=string.char(70,80,83,58,48,48)_.Font=Enum.Font.GothamBold _.TextSize=
13 _.TextColor3=f.TextValue _.TextXAlignment=Enum.TextXAlignment.Left _.Parent=R
local ah=Instance.new(string.char(84,101,120,116,76,97,98,101,108))ah.Size=UDim2.new(0,20,0,26)ah.Position=UDim2.
new(1,-100,0,28)ah.BackgroundTransparency=1 ah.Text='\u{25cf}'ah.Font=Enum.Font.
GothamBold ah.TextSize=18 ah.TextColor3=Color3.fromRGB(0,255,100)ah.
TextXAlignment=Enum.TextXAlignment.Left ah.Parent=R local ai=Instance.new(
string.char(84,101,120,116,76,97,98,101,108))ai.Size=UDim2.new(0,80,0,26)ai.Position=UDim2.new(1,-80,0,28)ai.
BackgroundTransparency=1 ai.Text=string.char(80,105,110,103,58,48,48)ai.Font=Enum.Font.GothamBold ai.
TextSize=13 ai.TextColor3=f.TextValue ai.TextXAlignment=Enum.TextXAlignment.Left
ai.Parent=R local aj=Instance.new(string.char(70,114,97,109,101))aj.Size=UDim2.new(1,0,0,1)aj.Position=
UDim2.new(0,0,0,200)aj.BackgroundColor3=f.Divider aj.BorderSizePixel=0 aj.Parent
=R local ak=Instance.new(string.char(70,114,97,109,101))ak.Size=UDim2.new(1,-32,0,134)ak.Position=UDim2
.new(0,16,1,-150)ak.BackgroundTransparency=1 ak.Parent=af local al local am=
Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))am.Size=UDim2.new(1,0,0,38)am.Position=UDim2.new(0,0,0
,0)am.BackgroundColor3=f.SkipBg am.Text=string.char(83,107,105,112,32,80,108,97,121,101,114)am.TextColor3=f.SkipText am
.Font=Enum.Font.GothamBold am.TextSize=15 am.Parent=ak Instance.new(string.char(85,73,67,111,114,110,101,114),
am).CornerRadius=UDim.new(0,6)am.MouseButton1Click:Connect(function()local an=p.
Target if an then p.TimeoutBlacklist[an.UserId]=true p.Target=nil p.TargetIndex=
1 p.TrackedTarget=nil am.Text=string.char(83,107,105,112,112,101,100,33)task.wait(0.5)am.Text=string.char(83,107,105,112,32,80,108,97,121,101,114)end
end)local an=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))an.Size=UDim2.new(1,0,0,38)an.Position=
UDim2.new(0,0,0,46)an.BackgroundColor3=f.ButtonBg an.Text=string.char(69,120,105,116)an.TextColor3=f.
ButtonText an.Font=Enum.Font.GothamBold an.TextSize=15 an.Parent=ak Instance.
new(string.char(85,73,67,111,114,110,101,114),an).CornerRadius=UDim.new(0,6)an.MouseButton1Click:Connect(
function()if al then al()end end)local ao=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))ao.Size=
UDim2.new(1,0,0,38)ao.Position=UDim2.new(0,0,0,92)ao.BackgroundColor3=f.ButtonBg
ao.Text=string.char(83,101,114,118,101,114,32,72,111,112)ao.TextColor3=f.ButtonText ao.Font=Enum.Font.GothamBold ao.
TextSize=15 ao.Parent=ak Instance.new(string.char(85,73,67,111,114,110,101,114),ao).CornerRadius=UDim.new(0,6)
ao.MouseButton1Click:Connect(function()if isBountyLossCombat()then ao.Text=
string.char(66,111,117,110,116,121,32,82,105,115,107,33)task.wait(1)ao.Text=string.char(83,101,114,118,101,114,32,72,111,112)return end if p.HopState==
string.char(104,111,112,112,105,110,103)then return end p.HopState=string.char(104,111,112,112,105,110,103)startHopLoop()end)local ap=Instance
.new(string.char(84,101,120,116,76,97,98,101,108))ap.Size=UDim2.new(0,220,0,16)ap.Position=UDim2.new(1,-228,1,-18
)ap.BackgroundTransparency=1 ap.Text=a..' \u{2014} made by 5hu_ta'ap.TextColor3=
f.TextValue ap.Font=Enum.Font.GothamBold ap.TextSize=11 ap.TextXAlignment=Enum.
TextXAlignment.Right ap.Parent=af local aq=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))aq.Size=
UDim2.new(0,44,0,44)aq.Position=UDim2.new(0,20,0,20)aq.BackgroundColor3=f.
ToggleBtnBg aq.Text='\u{1f4cb}'aq.TextSize=22 aq.TextColor3=f.ToggleBtnText aq.
Font=Enum.Font.GothamBold aq.Active=true aq.Draggable=true aq.Parent=ae Instance
.new(string.char(85,73,67,111,114,110,101,114),aq).CornerRadius=UDim.new(1,0)local ar=Instance.new(string.char(85,73,83,116,114,111,107,101),
aq)ar.Color=f.ToggleBtnStroke ar.Thickness=1 aq.MouseButton1Click:Connect(
function()af.Visible=not af.Visible end)local function getStatusText()if p.
HopState==string.char(119,97,105,116,105,110,103)then returnstring.char(87,97,105,116,105,110,103,32,40,73,110,67,111,109,98,97,116,41)end if p.HopState==string.char(104,111,112,112,105,110,103)
then returnstring.char(72,111,112,112,105,110,103)end if p.Target then if p.TPChase then returnstring.char(67,104,97,115,105,110,103)end
returnstring.char(84,97,114,103,101,116,32,115,101,116)end returnstring.char(73,100,108,101)end al=function()p.TPChase=false p.AutoM1=
false p.AutoCombo=false p.CameraLock=false p.AutoHop=false p.FruitM1=false p.
Unbreakable=false p.AimPos=nil p.DeathDodge=false p.GunAimbot=false p.HopState=
string.char(111,102,102)if p.NoClip then applyNoClip(false)end if p.WalkWater then applyWalkWater(
false)end for as,at in ipairs(t)do at:Disconnect()end t={}for as,at in ipairs(u)
do pcall(function()at:Disconnect()end)end u={}for as,at in ipairs(g:GetPlayers()
)do removeNameESP(at)end p.Loaded=false local as=getHRP()if as then as.Anchored=
false end if ad then ad:Disconnect()end pcall(function()j:UnbindFromRenderStep(
string.char(65,66,65,105,109,76,111,99,107))end)ae:Destroy()getgenv().AB_Lock=false end local as=false P.
MouseButton1Click:Connect(function()as=not as R.Visible=not as ak.Visible=not as
ap.Visible=not as af.Size=as and UDim2.new(0,500,0,36)or UDim2.new(0,500,0,430)
af.Position=as and UDim2.new(0.5,0,0.5,-172)or UDim2.new(0.5,0,0.5,0)end)Q.
MouseButton1Click:Connect(function()if al then al()end end)task.spawn(function()
while p.Loaded do task.wait(0.2)if not af.Parent then break end local at=
getBounty(n)or 0 S.Text=getStatusText()T.Text=shortNumber(at)U.Text=tostring(#g:
GetPlayers())V.Text=game.JobId~=""and game.JobId orstring.char(45)W.Text=p.Target and p.
Target.Name orstring.char(110,105,108)if q.BountyEarned<0 then q.BountyEarned=0 end X.Text=
commaFormat(q.BountyEarned)Y.Text=formatTime(os.time()-q.StartTime)local au=math
.floor((n:GetNetworkPing()or 0)*1000+0.5)_.Text=string.char(70,80,83,58)..tostring(D)ai.Text=
string.char(80,105,110,103,58)..tostring(au)if D<=25 then Z.TextColor3=Color3.fromRGB(255,50,50)elseif
D<=50 then Z.TextColor3=Color3.fromRGB(255,255,50)else Z.TextColor3=Color3.
fromRGB(50,255,50)end if au<=25 then ah.TextColor3=Color3.fromRGB(50,255,50)
elseif au<=75 then ah.TextColor3=Color3.fromRGB(255,255,50)else ah.TextColor3=
Color3.fromRGB(255,50,50)end end end)print(string.char(91,65,66,32)..a..string.char(93,32,76,111,97,100,101,100,46))