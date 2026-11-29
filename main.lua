local a="v1.3(Beta release)"

local b=getgenv().AB_Config or{}

local c={
AutoJoinTeam=b.AutoJoinTeam or"Pirates",
LevelTolerance=0.25,
ComboOrder={"Fighting","Fruit","Gun","Sword"},
SkillKeys=b.SkillKeys or{
Fighting={"Z","X","C"},
Fruit={"Z","X","C","V","F"},
Gun={"Z","X"},
Sword={"Z","X"},
},
Theme=b.Theme or"dark",
ChaseSpeed=250,
SkillInterval=0.22,
EquipWait=0.30,
SkillMaxRange=300,
AimPosUpdateRate=0.03,

TargetPriority="Nearest",
KillOnSightList={},
AntiAFK=true,
AutoRejoin=true,
DebugLog=false,
SkillCooldowns={
Fighting={0.5,1.2,1.8},
Fruit={1.0,2.0,3.0,5.0,6.0},
Gun={1.5,3.0},
Sword={0.5,1.5},
},
AutoTPThreshold=1000,
AutoTPCooldown=5,
TargetHoldLimit=120,
HopCountdown=5,
RiseHeight=10000,
RiseSpeed=250,
HopTeleportWait=2,
UnderwaterYThreshold=-100,
BuddhaFastRange=50000,
FruitM1Interval=0.1,
V3ActivationRange=100,
HopGraceSeconds=5,
WaterSurfaceMargin=10,

OrbitSpeedPercent=50,
CloseChaseRange=300,
CloseChaseMultiplier=1.25
}

local d={}
for e,f in pairs(c)do d[e]=f end

local e={
dark={
MainBg=Color3.fromRGB(30,30,35),MainBgTransparency=0.3,
Stroke=Color3.fromRGB(60,60,70),
TitleBarBg=Color3.fromRGB(30,30,35),TitleSep=Color3.fromRGB(60,60,70),
TextPrimary=Color3.fromRGB(240,240,245),TextSecondary=Color3.fromRGB(160,160,170),
TextValue=Color3.fromRGB(220,220,230),
ButtonBg=Color3.fromRGB(45,45,55),ButtonText=Color3.fromRGB(220,220,230),
SkipBg=Color3.fromRGB(70,70,85),SkipText=Color3.fromRGB(240,240,245),
Divider=Color3.fromRGB(60,60,70),
ToggleBtnBg=Color3.fromRGB(30,30,35),ToggleBtnStroke=Color3.fromRGB(60,60,70),
ToggleBtnText=Color3.fromRGB(240,240,245),
},
light={
MainBg=Color3.fromRGB(245,245,250),MainBgTransparency=0,
Stroke=Color3.fromRGB(180,180,190),
TitleBarBg=Color3.fromRGB(225,225,235),TitleSep=Color3.fromRGB(180,180,190),
TextPrimary=Color3.fromRGB(20,20,30),TextSecondary=Color3.fromRGB(80,80,100),
TextValue=Color3.fromRGB(40,40,60),
ButtonBg=Color3.fromRGB(210,210,225),ButtonText=Color3.fromRGB(20,20,30),
SkipBg=Color3.fromRGB(190,190,205),SkipText=Color3.fromRGB(20,20,30),
Divider=Color3.fromRGB(180,180,190),
ToggleBtnBg=Color3.fromRGB(245,245,250),ToggleBtnStroke=Color3.fromRGB(180,180,190),
ToggleBtnText=Color3.fromRGB(20,20,30),
}
}
local f=e[d.Theme]or e.dark

local function getSeaName()
local g=game.PlaceId
if g==2753915549 or g==85211729168715 then return"First Sea"end
if g==4442272183 or g==79091703265657 then return"Second Sea"end
if g==7449423635 or g==100117331123089 then return"Third Sea"end
return"Unknown Sea"
end

local g=game:GetService"Players"
local h=game:GetService"ReplicatedStorage"
game:GetService"TweenService"
local i=game:GetService"RunService"
local j=game:GetService"VirtualInputManager"
local k=game:GetService"TeleportService"
local l=game:GetService"VirtualUser"
local m=g.LocalPlayer
local n=unpack or table.unpack

if getgenv().AB_Lock then
local o=m:FindFirstChild"PlayerGui"
if o and o:FindFirstChild"ABUI"then
warn("[AB "..a.."] Already running.")
return
end
getgenv().AB_Lock=false
end
getgenv().AB_Lock=true

do
local o=m:FindFirstChild"PlayerGui"
if o then
for p,q in ipairs(o:GetChildren())do
if q.Name:match"^AB"then pcall(function()q:Destroy()end)end
end
end
end

local o={
Loaded=true,
StartupTime=tick(),

TPChase=true,
AutoM1=true,
CameraLock=true,
AutoCombo=true,
AutoHop=false,
FruitM1=true,
Unbreakable=true,
NoClip=false,
WalkWater=true,
Target=nil,
TargetIndex=1,
TargetList={},
FarBlacklist={},
AllyBlacklist={},
SafeZoneSkip={},
TimeoutBlacklist={},

ChaseSpeed=d.ChaseSpeed,
OrbitRadius=46.875,
OrbitHeight=16,
AttackRange=187.5,
BuddhaRange=1000,
MaxTargetDistance=75000,
MinFlyHeight=40,

RequireOutsideSafeZone=true,
RequirePvpOn=true,
RequireLevelRange=true,

ComboIndex=1,
CurrentComboWeapon=nil,
AimPos=nil,

HopMinBounty=30000000,
HopScanDepth=100,
HopState="off",
HopStartTime=0,

LastAutoTeleport=0,
TrackedTarget=nil,
TrackedSince=0,

DeathDodge=true,
GunAimbot=true,
LastHealth=0,
}

local p={StartTime=os.time(),StartBounty=0,LastBounty=0,BountyEarned=0,TotalKills=0}
local q={Fighting={},Fruit={},Gun={},Sword={}}
local r
local s={}
local t={}

local u={}





local function getChar()return m.Character end
local function getHRP()return getChar()and getChar():FindFirstChild"HumanoidRootPart"end
local function getHum()return getChar()and getChar():FindFirstChildOfClass"Humanoid"end

local function safeSetCFrame(v,w)
v.CFrame=w
v.AssemblyLinearVelocity=Vector3.zero
v.AssemblyAngularVelocity=Vector3.zero
end

local function getRemotes()
local v=h:FindFirstChild"Remotes"
if not v then return nil,nil end
return v:FindFirstChild"CommF_",v:FindFirstChild"CommE"
end

local function commaFormat(v)
v=math.floor(tonumber(v)or 0)
local w=tostring(v)
local x
repeat w,x=w:gsub("^(-?%d+)(%d%d%d)","%1,%2")until x==0
return w
end

local function shortNumber(v)
v=tonumber(v)or 0
if v>=1e9 then return string.format("%.1fB",v/1e9)end
if v>=1e6 then return string.format("%.1fM",v/1e6)end
if v>=1e3 then return string.format("%.1fK",v/1e3)end
return tostring(math.floor(v))
end

local function formatTime(v)
local w=math.floor(v/3600)
local x=math.floor((v%3600)/60)
local y=v%60
if w>0 then return string.format("%dH %dM %dS",w,x,y)end
return string.format("%dM %dS",x,y)
end

local function getBounty(v)
local w=v:FindFirstChild"leaderstats"
if w then
local x=w:FindFirstChild"Bounty/Honor"
if x and x:IsA"ValueBase"then return x.Value end
end
local x=v:FindFirstChild"Data"
local y=x and x:FindFirstChild"Bounty"
if y and y:IsA"ValueBase"then return y.Value end
return 0
end

local function getLevel(v)
local w=v:FindFirstChild"Data"
local x=w and w:FindFirstChild"Level"
if x then return x.Value end
return v:GetAttribute"Level"
end








task.spawn(function()
local v=m:WaitForChild("AllianceUtil",5)
if not v then return end

local function hookRemote(w,x)
if not w then return end
if w:IsA"RemoteEvent"then
w.OnClientEvent:Connect(x)
else
w.Event:Connect(x)
end
end

local w=v:FindFirstChild"Alliances"
if w then
for x,y in ipairs(w:GetChildren())do
u[tonumber(y.Name)]=true
end
end

hookRemote(v:FindFirstChild"OnAllianceStart",function(x,y)
if x==m then u[y.UserId]=true end
if y==m then u[x.UserId]=true end
end)

hookRemote(v:FindFirstChild"OnAllianceEnd",function(x,y)
if x==m then u[y.UserId]=nil end
if y==m then u[x.UserId]=nil end
end)
end)

local function dodgeDeath(v)
local w=getHRP()
local x=getHum()
if not(w and x and x.Health>0)then return end

local y=w.CFrame
local z=tick()

i.Heartbeat:Connect(function()
if tick()-z>v or x.Health<=0 then
conn:Disconnect()
if x.Health>0 then
w.CFrame=y
w.AssemblyLinearVelocity=Vector3.zero
end
return
end
w.CFrame=CFrame.new(y.Position.X,-199996.48,y.Position.Z)
w.AssemblyLinearVelocity=Vector3.zero
end)
end

local function setupDeathDodge(v)
if not v then return end

local w=v.ChildAdded:Connect(function(w)
if not o.DeathDodge then return end
if w.Name=="TridentGrabZ"then
task.spawn(function()dodgeDeath(1.3)end)
end
end)
table.insert(t,w)

local x=v:FindFirstChildOfClass"Humanoid"
if x then
local y=x.AnimationPlayed:Connect(function(y)
if not o.DeathDodge then return end
local z=y.Animation
if z and(y.Name=="Saddi_Z_Attack"or(z.AnimationId and z.AnimationId:find"Saddi_Z"))then
task.spawn(function()dodgeDeath(1.0)end)
end
end)
table.insert(t,y)
end
end

m.CharacterAdded:Connect(function(v)
task.wait(1)
if o.DeathDodge then setupDeathDodge(v)end
end)

if m.Character then
task.spawn(function()
task.wait(1)
if o.DeathDodge then setupDeathDodge(m.Character)end
end)
end

local function applyNoClip(v)
if r then r:Disconnect();r=nil end
o.NoClip=v
if not v then
local w=getChar()
if w then
for x,y in ipairs(w:GetDescendants())do
if y:IsA"BasePart"then pcall(function()y.CanCollide=true end)end
end
end
return
end
r=i.Stepped:Connect(function()
local w=getChar()
if not w then return end
for x,y in ipairs(w:GetDescendants())do
if y:IsA"BasePart"then pcall(function()y.CanCollide=false end)end
end
end)
end

local function applyWalkWater(v)
o.WalkWater=v
local w=workspace:FindFirstChild"Map"
local x=w and w:FindFirstChild"WaterBase-Plane"
if not x then return end
pcall(function()
x.Size=v and Vector3.new(1000,112,1000)or Vector3.new(1000,80,1000)
end)
end

local function applyUnbreakable(v)
if not v then return end
pcall(function()
if v:GetAttribute"UnbreakableAll"~=true then
v:SetAttribute("UnbreakableAll",true)
end
end)
end

local function enableUnbreakable()
for v,w in ipairs(s)do w:Disconnect()end
s={}
if not o.Unbreakable then return end

local function hook(v)
if not v then return end
applyUnbreakable(v)
table.insert(s,v:GetAttributeChangedSignal"UnbreakableAll":Connect(function()
if o.Unbreakable then applyUnbreakable(v)end
end))
end

if m.Character then hook(m.Character)end
table.insert(s,m.CharacterAdded:Connect(function(v)
task.wait(0.3)
if o.Unbreakable then hook(v)end
end))
table.insert(s,workspace.ChildAdded:Connect(function(v)
if v.Name==m.Name and o.Unbreakable then hook(v)end
end))

local v=workspace:FindFirstChild(m.Name)
if v and o.Unbreakable then hook(v)end
end

task.spawn(function()
m.Idled:Connect(function()
pcall(function()
l:CaptureController()
l:ClickButton2(Vector2.new())
end)
end)
while o.Loaded and d.AntiAFK do
task.wait(60)
pcall(function()
l:CaptureController()
l:ClickButton2(Vector2.new())
end)
pcall(function()
j:SendKeyEvent(true,Enum.KeyCode.Space,false,game)
task.wait(0.05)
j:SendKeyEvent(false,Enum.KeyCode.Space,false,game)
end)
end
end)

g.PlayerRemoving:Connect(function(v)
if v==m and d.AutoRejoin and o.Loaded then
pcall(function()k:Teleport(game.PlaceId,m,game.JobId)end)
end
end)

local v={Labels={},RiskLabels={},LastScan=0,ScanInterval=2.0}

local function isVisibleChain(w)
local x=w
while x and x~=game do
if x:IsA"GuiObject"and not x.Visible then return false end
if x:IsA"LayerCollector"and not x.Enabled then return false end
x=x.Parent
end
return true
end

local function textMatchesInCombat(w)
if type(w)~="string"or#w==0 then return false end
local x=w:lower()
return x:find("in combat",1,true)~=nil
or(x:find("combat",1,true)~=nil and#x<40)
or w:find("戦闘中",1,true)~=nil
or w:find("交戦中",1,true)~=nil
end

local function textMatchesBountyRisk(w)
if type(w)~="string"or#w==0 then return false end
local x=w:lower()
return x:find("at risk",1,true)~=nil
or x:find("bounty at risk",1,true)~=nil
or x:find("honor at risk",1,true)~=nil
or(w:find("賞金",1,true)~=nil and(w:find("危険",1,true)~=nil or w:find("リスク",1,true)~=nil))
end

local function scanInCombatLabels()
local w=m:FindFirstChild"PlayerGui"
if not w then return end
v.Labels={}
v.RiskLabels={}
for x,y in ipairs(w:GetDescendants())do
if(y:IsA"TextLabel"or y:IsA"TextButton")then
local z=y.Text
if textMatchesInCombat(z)then
table.insert(v.Labels,y)
if textMatchesBountyRisk(z)then table.insert(v.RiskLabels,y)end
end
end
end
v.LastScan=tick()
end

local function isInCombat()
local w=tick()
for x=#v.Labels,1,-1 do
if not v.Labels[x]or not v.Labels[x].Parent then table.remove(v.Labels,x)end
end
if#v.Labels==0 or(w-v.LastScan)>v.ScanInterval then scanInCombatLabels()end
for x,y in ipairs(v.Labels)do
if textMatchesInCombat(y.Text)and isVisibleChain(y)then return true end
end
return false
end

local function isBountyLossCombat()
local w=tick()
for x=#v.RiskLabels,1,-1 do
if not v.RiskLabels[x]or not v.RiskLabels[x].Parent then table.remove(v.RiskLabels,x)end
end
if(w-v.LastScan)>v.ScanInterval then scanInCombatLabels()end
for x,y in ipairs(v.RiskLabels)do
if textMatchesBountyRisk(y.Text)and isVisibleChain(y)then return true end
end
return false
end

local w={LastScan=0,ScanInterval=1.5,Seen={}}

local function scanAllyMessages()
local x=tick()
if x-w.LastScan<w.ScanInterval then return end
w.LastScan=x
for y in pairs(w.Seen)do
if not y or not y.Parent then w.Seen[y]=nil end
end
local y=o.Target
if not y then return end
local z=m:FindFirstChild"PlayerGui"
if not z then return end
for A,B in ipairs(z:GetDescendants())do
if(B:IsA"TextLabel"or B:IsA"TextButton")and isVisibleChain(B)and not w.Seen[B]then
local C=B.Text:lower()
if C:find("cannot attack players in a safe zone",1,true)or C:find("セーフゾーン内のプレイヤー",1,true)then
w.Seen[B]=true
o.SafeZoneSkip[y.UserId]=true
o.Target=nil;o.TargetIndex=1
return
end
if C:find("cannot attack players on the same team",1,true)
or C:find("cannot attack allied players",1,true)
or C:find("同じチームのプレイヤー",1,true)
or C:find("味方のプレイヤー",1,true)then
w.Seen[B]=true
if m.Team and y.Team and y.Team==m.Team then
o.AllyBlacklist[y.UserId]=true
end
o.Target=nil;o.TargetIndex=1
return
end
end
end
end

local x={}

local function removeNameESP(y)
if y.Character and y.Character:FindFirstChild"Head"then
local z=y.Character.Head:FindFirstChild"ABNameESP"
if z then z:Destroy()end
end
if x[y]then
for z,A in ipairs(x[y])do pcall(function()A:Disconnect()end)end
x[y]=nil
end
end

local function addNameESP(y)
if y==m then return end
removeNameESP(y)
local function setup(z)
local A=z:WaitForChild("Head",5)
local B=z:WaitForChild("Humanoid",5)
local C=z:WaitForChild("HumanoidRootPart",5)
if not(A and B and C)then return end

local D=A:FindFirstChild"ABNameESP"
if D then D:Destroy()end

local E=Instance.new"BillboardGui"
E.Name="ABNameESP"
E.Size=UDim2.new(0,200,0,30)
E.StudsOffset=Vector3.new(0,3,0)
E.AlwaysOnTop=true
E.Adornee=A
E.Parent=A

local F=Instance.new"Frame"
F.Size=UDim2.new(0,24,0,24)
F.Position=UDim2.new(0,0,0.5,-12)
F.BackgroundTransparency=1
F.Parent=E

local G=Instance.new"ImageLabel"
G.Size=UDim2.new(1,0,1,0)
G.BackgroundTransparency=1
G.BorderSizePixel=0
G.Parent=F
Instance.new("UICorner",G).CornerRadius=UDim.new(1,0)

local H=Instance.new"TextLabel"
H.AnchorPoint=Vector2.new(0,0.5)
H.Position=UDim2.new(0,30,0.5,0)
H.Size=UDim2.new(1,-30,1,0)
H.BackgroundTransparency=1
H.TextColor3=Color3.new(1,1,1)
H.TextStrokeTransparency=0.5
H.Font=Enum.Font.GothamBold
H.TextScaled=true
H.RichText=true
H.TextXAlignment=Enum.TextXAlignment.Left
H.Parent=E

task.spawn(function()
local I,J=pcall(function()
return g:GetUserThumbnailAsync(y.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size48x48)
end)
if I and J and G and G.Parent then
G.Image=J
end
end)

local function update()
if not(C and m.Character and m.Character:FindFirstChild"HumanoidRootPart")then return end
local I=m.Character.HumanoidRootPart
local J=(I.Position-C.Position).Magnitude
H.Text=string.format("<font color='rgb(255,255,255)'>%s</font> <font color='rgb(0,255,0)'>%.0fm</font>\n<font color='rgb(0,255,255)'>[%d/%d]</font>",
y.Name,J,math.floor(B.Health),math.max(1,math.floor(B.MaxHealth)))
end
update()

local I=x[y]or{}
table.insert(I,B.HealthChanged:Connect(update))
table.insert(I,i.RenderStepped:Connect(update))
x[y]=I
end

local z=x[y]or{}
table.insert(z,y.CharacterAdded:Connect(setup))
x[y]=z

if y.Character then setup(y.Character)end
end

for y,z in ipairs(g:GetPlayers())do addNameESP(z)end
g.PlayerAdded:Connect(function(y)addNameESP(y)end)
g.PlayerRemoving:Connect(function(y)removeNameESP(y)end)

local y={}
local z=0.3

local function isInSafeZone(A)
local B=tick()
local C=y[A.UserId]
if C and C.expires>B then return C.inSafe end

local D=false
local E=A.Character
local F=E and E:FindFirstChild"HumanoidRootPart"
local G=workspace:FindFirstChild"_WorldOrigin"
if F and G then
local H=G:FindFirstChild"SafeZones"or G
for I,J in ipairs(H:GetChildren())do
local K=J:FindFirstChild"Mesh"
if K and J:IsA"BasePart"then
if(F.Position-J.Position).Magnitude<=J.Size.X*K.Scale.X/2 then
D=true
break
end
end
end
end

y[A.UserId]={inSafe=D,expires=B+z}
return D
end

local function isPvpOff(A)return A:GetAttribute"PvpDisabled"==true end

local function isLevelEligible(A)
if A==m then return false end
local B=getLevel(m)
if not B or B<=0 then return true end
local C=getLevel(A)
if not C or C<=0 then return false end
return C>=B*(1-d.LevelTolerance)and C<=B*(1+d.LevelTolerance)
end

local function inKillOnSight(A)
for B,C in ipairs(d.KillOnSightList)do
if C==A.Name then return true end
end
return false
end

local function isUnderwater(A)
local B=A.Character
local C=B and B:FindFirstChild"HumanoidRootPart"
if not C then return false end
return C.Position.Y<d.UnderwaterYThreshold
end

local function isAttackable(A)
if A==m then return false end
if u[A.UserId]then return false end
if o.AllyBlacklist[A.UserId]then return false end
if o.TimeoutBlacklist[A.UserId]then return false end
if isUnderwater(A)then return false end
if o.RequirePvpOn and isPvpOff(A)then return false end
if o.RequireOutsideSafeZone and isInSafeZone(A)then
if not isInCombat()then return false end
if o.SafeZoneSkip[A.UserId]then return false end
end
if o.RequireLevelRange and not isLevelEligible(A)and not inKillOnSight(A)then return false end
return true
end

local function isEnemyWithinRange(A)
local B=getHRP()
if not B then return false end
for C,D in ipairs(g:GetPlayers())do
if D~=m and isAttackable(D)then
local E=D.Character
local F=E and E:FindFirstChild"HumanoidRootPart"
local G=E and E:FindFirstChildOfClass"Humanoid"
if F and G and G.Health>0 then
if(F.Position-B.Position).Magnitude<=A then
return true
end
end
end
end
return false
end

local function hookPlayer(A)
if A==m then return end
local B={}
local function hookChar(C)
for D,E in ipairs(B)do E:Disconnect()end
B={}
local D=C:WaitForChild("Humanoid",5)
if not D then return end
table.insert(B,D.Died:Connect(function()
local E=getHRP()
local F=C:FindFirstChild"HumanoidRootPart"
if E and F and(E.Position-F.Position).Magnitude<=2000 then
p.TotalKills=p.TotalKills+1
end
end))
end
A.CharacterAdded:Connect(hookChar)
if A.Character then hookChar(A.Character)end
end
for A,B in ipairs(g:GetPlayers())do hookPlayer(B)end
g.PlayerAdded:Connect(hookPlayer)

local A=false

local function doHopOnce()
local B=h
local C=B:FindFirstChild"__ServerBrowser"
if not C then return false end
local D=false
for E=1,100 do
if D then break end
if not o.Loaded or o.HopState~="hopping"then break end
local F,G=pcall(function()return C:InvokeServer(E)end)
if F and type(G)=="table"then
for H,I in pairs(G)do
if type(I)=="table"and type(I.Bounty)=="number"and I.Bounty>=o.HopMinBounty then
local J=pcall(function()C:InvokeServer("teleport",H)end)
if J then
D=true
break
end
end
end
end
task.wait(0.1)
end
return D
end

local function startHopLoop()
if A then return end
A=true
task.spawn(function()
while o.Loaded and o.HopState=="hopping"do
local B=doHopOnce()
if B then
o.HopState="off"
o.StartupTime=tick()
p.LastBounty=0
task.wait(3)
else
task.wait(1)
end
end
A=false
end)
end

task.spawn(function()
task.wait(1)
p.StartBounty=getBounty(m)
p.LastBounty=p.StartBounty

while o.Loaded do
task.wait(1)
local B=getBounty(m)or 0
if p.LastBounty==0 then p.LastBounty=B end

if tick()-o.StartupTime<d.HopGraceSeconds then
p.LastBounty=B
continue
end

if B<p.LastBounty then
local C=p.LastBounty-B
p.BountyEarned=math.max(0,p.BountyEarned-C)
p.LastBounty=B
if o.HopState~="hopping"then
o.HopState="hopping"
startHopLoop()
end
elseif B>p.LastBounty then
p.BountyEarned=p.BountyEarned+(B-p.LastBounty)
p.LastBounty=B
end
end
end)

task.spawn(function()
task.wait(2)
for B=1,5 do
if not o.Loaded then return end
local C=false
local D=workspace:FindFirstChild"Map"
if D then
for E,F in ipairs{"CircleIsland","GhostShipInterior"}do
local G=D:FindFirstChild(F)
if G then
for H,I in ipairs(G:GetDescendants())do
if I.Name=="LavaParts"then I:Destroy();C=true end
end
end
end
end
if C then return end
task.wait(2)
end
end)

task.spawn(function()
if not d.AutoJoinTeam then return end
task.wait(2)
for B=1,15 do
if not o.Loaded or m.Team then return end
local C=getRemotes()
if C then
pcall(function()C:InvokeServer("SetTeam",d.AutoJoinTeam)end)
task.wait(0.3)
if m.Team then return end
end
task.wait(2)
end
end)

local function forceFPSBoost()
local B=game:GetService"Lighting"
local C=workspace:FindFirstChildOfClass"Terrain"
if C then
C.WaterWaveSize=0;C.WaterWaveSpeed=0
C.WaterReflectance=0;C.WaterTransparency=0
end
B.GlobalShadows=false
B.FogEnd=9e9
pcall(function()settings().Rendering.QualityLevel=1 end)
for D,E in pairs(game:GetDescendants())do
if E:IsA"Part"or E:IsA"UnionOperation"or E:IsA"MeshPart"
or E:IsA"CornerWedgePart"or E:IsA"TrussPart"then
pcall(function()E.Material=Enum.Material.Plastic;E.Reflectance=0 end)
elseif E:IsA"Decal"then
pcall(function()E.Transparency=1 end)
elseif E:IsA"ParticleEmitter"or E:IsA"Trail"then
pcall(function()E.Lifetime=NumberRange.new(0)end)
elseif E:IsA"Explosion"then
pcall(function()E.BlastPressure=1;E.BlastRadius=1 end)
end
end
for D,E in pairs(B:GetDescendants())do
if E:IsA"BlurEffect"or E:IsA"SunRaysEffect"
or E:IsA"ColorCorrectionEffect"or E:IsA"BloomEffect"
or E:IsA"DepthOfFieldEffect"then
pcall(function()E.Enabled=false end)
end
end
for D,E in pairs(workspace:GetDescendants())do
if E:IsA"ForceField"or E:IsA"Sparkles"or E:IsA"Smoke"or E:IsA"Fire"then
pcall(function()E:Destroy()end)
end
end
end

task.spawn(function()
task.wait(0.5)
while o.Loaded do pcall(forceFPSBoost);task.wait(60)end
end)

local B,C=0,0
i.RenderStepped:Connect(function()B=B+1 end)
task.spawn(function()
while o.Loaded do
task.wait(1)
C=B;B=0
end
end)

task.spawn(function()
task.wait(1)
applyWalkWater(true)
while o.Loaded do
task.wait(5)
if o.WalkWater then
local D=workspace:FindFirstChild"Map"
local E=D and D:FindFirstChild"WaterBase-Plane"
if E and E.Size.Y<100 then
pcall(function()E.Size=Vector3.new(1000,112,1000)end)
end
end
end
end)

task.spawn(function()
while o.Loaded do
local D=getChar()
if D then
local E,F=getRemotes()
if F then pcall(function()F:FireServer("Ken",true)end)end
if E then
pcall(function()
if not D:HasTag"Buso"then E:InvokeServer("BuyHaki","Buso")
elseif not D:FindFirstChild"HasBuso"then E:InvokeServer"Buso"end
end)
end

if F and isEnemyWithinRange(d.V3ActivationRange)then
pcall(function()F:FireServer"ActivateAbility"end)
end

pcall(function()
local G=m:FindFirstChild"Backpack"
local H=G and G:FindFirstChild"Awakening"
local I=D:FindFirstChild"RaceEnergy"
local J=D:FindFirstChild"RaceTransformed"
if H and I and J and I.Value>=1 and not J.Value then H.RemoteFunction:InvokeServer{true}end
end)
end
task.wait(0.5)
end
end)

local function getNearestAttackableHRPPos()
local D=getHRP()
if not D then return nil end
local E,F=(math.huge)
for G,H in ipairs(g:GetPlayers())do
if isAttackable(H)then
local I=H.Character
local J=I and I:FindFirstChild"HumanoidRootPart"
local K=I and I:FindFirstChildOfClass"Humanoid"
if J and K and K.Health>0 then
local L=(J.Position-D.Position).Magnitude
if L<E then E=L;F=J.Position end
end
end
end
return F
end

task.spawn(function()
while o.Loaded do
task.wait(d.AimPosUpdateRate)
local D=o.CameraLock or o.AutoCombo or o.AutoM1 or o.GunAimbot
if not D then o.AimPos=nil;continue end
local E=o.Target
local F=E and E.Character
local G=F and F:FindFirstChild"Head"
local H=F and F:FindFirstChild"HumanoidRootPart"
if G then o.AimPos=G.Position
elseif H then o.AimPos=H.Position
else o.AimPos=getNearestAttackableHRPPos()end
end
end)

pcall(function()
local D
D=hookmetamethod(game,"__namecall",newcclosure(function(E,...)
local F=o.AimPos
local G=getnamecallmethod()
local H={...}

if o.GunAimbot and F and G=="FireServer"then
if tostring(E):find"ShootGunEvent"then
local I=o.Target
if I and I.Character then
local J=I.Character:FindFirstChild"UpperTorso"or I.Character:FindFirstChild"HumanoidRootPart"
if J then
H[1]=F
H[2]={J}
return D(E,n(H))
end
end
end
end

if not F then return D(E,...)end

if G=="InvokeServer"then
local I=H[1]
if(I=="X"or I=="C")and typeof(H[2])=="Vector3"then
H[2]=F
return D(E,n(H))
end
return D(E,...)
end
if G=="FireServer"then
if typeof(H[1])=="Vector3"then H[1]=F
elseif typeof(H[2])=="Vector3"then H[2]=F
elseif typeof(H[2])=="CFrame"then H[2]=CFrame.new(F)end
return D(E,n(H))
end
return D(E,...)
end))
end)

i:BindToRenderStep("ABAimLock",Enum.RenderPriority.Camera.Value+1,function()
if not o.CameraLock then return end
local D=o.Target
if not D or not D.Character then return end
local E=D.Character:FindFirstChild"Head"
if not E then return end
local F=workspace.CurrentCamera
if not F then return end
F.CFrame=CFrame.lookAt(F.CFrame.Position,E.Position)
end)

local D={Combat=
true,["Dark Step"]=true,["Electric Claw"]=true,["Dragon Talon"]=true,Superhuman=
true,["Death Step"]=true,["Sharkman Karate"]=true,Godhuman=
true,["Sanguine Art"]=true,
}

local function getToolType(E)
local F=E:GetAttribute"WeaponType"or E:GetAttribute"ItemType"
if type(F)=="string"then
local G=F:lower()
if G:find"sword"then return"Sword"end
if G:find"gun"then return"Gun"end
if G:find"melee"or G:find"fighting"then return"Fighting"end
if G:find"fruit"then return"Fruit"end
end
if E:GetAttribute"SwordType"then return"Sword"end
if E:GetAttribute"GunType"then return"Gun"end
if E:GetAttribute"FruitType"then return"Fruit"end
if D[E.Name]then return"Fighting"end
if E:FindFirstChild"SwordRemote"then return"Sword"end
if E:FindFirstChild"GunRemote"then return"Gun"end
if E:FindFirstChild"FruitRemote"then return"Fruit"end
return nil
end

local function findToolByType(E)
local F=m.Character
if F then
for G,H in ipairs(F:GetChildren())do
if H:IsA"Tool"and getToolType(H)==E then return H,true end
end
end
local G=m:FindFirstChild"Backpack"
if not G then return nil end
for H,I in ipairs(G:GetChildren())do
if I:IsA"Tool"and getToolType(I)==E then return I,false end
end
return nil
end

local function equipTool(E)
local F=getChar();if not F then return false end
local G=F:FindFirstChildOfClass"Humanoid";if not G then return false end
return pcall(function()G:EquipTool(E)end)
end

local function fireKey(E)
local F=Enum.KeyCode[E]
if not F then return end
pcall(function()
j:SendKeyEvent(true,F,false,game)
task.wait(0.03)
j:SendKeyEvent(false,F,false,game)
end)
end

local function snapFaceToTarget()
local E=o.Target;if not E or not E.Character then return end
local F=E.Character:FindFirstChild"Head"
local G=getHRP();if not(F and G)then return end
safeSetCFrame(G,CFrame.lookAt(G.CFrame.Position,F.Position))
end

local function moveMouseToTarget()
local E=o.Target;if not E or not E.Character then return end
local F=E.Character:FindFirstChild"Head";if not F then return end
local G=workspace.CurrentCamera;if not G then return end
local H,I=G:WorldToViewportPoint(F.Position)
if not I then return end
pcall(function()j:SendMouseMoveEvent(H.X,H.Y,game)end)
end

task.spawn(function()
while o.Loaded do
task.wait(0.08)
local E=o.Target
if not E or not E.Character then continue end
local F=E.Character:FindFirstChildOfClass"Humanoid"
local G=E.Character:FindFirstChild"HumanoidRootPart"
local H=getHRP()
if not(F and F.Health>0 and G and H)then continue end
if not isAttackable(E)then continue end
if(G.Position-H.Position).Magnitude>d.SkillMaxRange then continue end
local I=d.ComboOrder
local J=#I
if J==0 then continue end
local K=I[o.ComboIndex]
local L,M=findToolByType(K)
if not L then o.ComboIndex=(o.ComboIndex%J)+1;continue end
o.ComboIndex=(o.ComboIndex%J)+1
o.CurrentComboWeapon=K
if K=="Fighting"and(G.Position-H.Position).Magnitude>80 then continue end
if not M then
if not equipTool(L)then continue end
task.wait(d.EquipWait)
end
local N=o.Target
if not N or not N.Character then continue end

local O=d.SkillKeys[K]or{"Z","X","C","V","F"}
local P=d.SkillCooldowns[K]or{}
for Q,R in ipairs(O)do
local S=q[K]
local T=P[Q]or 0.5
local U=tick()
if S and(S[R]or 0)>U then continue end
snapFaceToTarget();moveMouseToTarget();fireKey(R)
if S then S[R]=tick()+T end
task.wait(d.SkillInterval)
end
end
end)

local E=false

local function chaseLoop(F)
local G=getHum()
if G then G:ChangeState(Enum.HumanoidStateType.Physics)end
do
local H=getHRP()
if H and H.Position.Y<5 then
safeSetCFrame(H,CFrame.new(H.Position.X,o.MinFlyHeight+20,H.Position.Z))
end
end
local H,I,J=0,false
local K,L=0

local M=d.OrbitSpeedPercent/10
local N=M

local O=(math.random()>0.5)and 1 or-1
local P=tick()+math.random(2,5)
local Q,R=false,0

while o.TPChase and o.Target==F and o.Loaded do
local S=getHRP()
local T=F.Character
local U=T and T:FindFirstChild"HumanoidRootPart"
local V=T and T:FindFirstChildOfClass"Humanoid"
if not(S and U and V)or V.Health<=0 then break end
local W=U.Position
local X=S.Position
local Y=(W-X).Magnitude

local Z=o.ChaseSpeed
if Y<=d.CloseChaseRange then
Z=o.ChaseSpeed*d.CloseChaseMultiplier
end

if not Q and Y>o.MaxTargetDistance then
local _=false
for aa,ab in ipairs(g:GetPlayers())do
if ab~=m and ab~=F then
local ac=ab.Character and ab.Character:FindFirstChild"HumanoidRootPart"
local ad=ab.Character and ab.Character:FindFirstChildOfClass"Humanoid"
if ac and ad and ad.Health>0 and(ac.Position-X).Magnitude<=1500 then
_=true;break
end
end
end
if not _ then Q=true;R=tick()+3;S.Anchored=true
else o.Target=nil;break end
end
if Q then
if Y<=o.MaxTargetDistance then
Q=false;S.Anchored=false
safeSetCFrame(S,CFrame.new(S.Position.X,math.max(S.Position.Y,o.MinFlyHeight),S.Position.Z))
I=false;J=nil
elseif tick()>=R then
Q=false;S.Anchored=false
o.FarBlacklist[F.UserId]=tick()+10
o.Target=nil;break
else task.wait(0.05)end
end
if not Q then
local aa=W+Vector3.new(0,o.OrbitHeight,0)
if aa.Y<o.MinFlyHeight then
aa=Vector3.new(aa.X,o.MinFlyHeight,aa.Z)
end
local ab=(Vector3.new(W.X,X.Y,W.Z)-X).Magnitude
if not I and ab<o.OrbitRadius+10 then
I=true
local ac=X-aa
H=math.atan2(ac.Z,ac.X)
J=aa
end
if I then
local ac=math.min(task.wait(),0.05)
if J and(J-aa).Magnitude>60 then J=aa end
if not J then J=aa end
J=J:Lerp(aa,math.min(1,15*ac))
if J.Y<o.MinFlyHeight then
J=Vector3.new(J.X,o.MinFlyHeight,J.Z)
end
if tick()>=P then
O=O*-1
P=tick()+math.random(2,5)
end
H=H+N*O*ac
local ad=Vector3.new(math.cos(H)*o.OrbitRadius,0,math.sin(H)*o.OrbitRadius)
local _=J+ad
if _.Y<o.MinFlyHeight then _=Vector3.new(_.X,o.MinFlyHeight,_.Z)end
local ae=(_-S.Position).Magnitude
if ae>8 then _=S.Position+(_-S.Position).Unit*8 end
safeSetCFrame(S,CFrame.lookAt(_,Vector3.new(W.X,_.Y,W.Z)))
if L then
local af=(S.Position-L).Magnitude
if af>8 then
K=K+1
if K>=3 then N=math.max(3,N*0.7);K=0 end
else
K=math.max(0,K-1)
N=math.min(M,N+0.2)
end
end
L=_
else
local ac=(aa-X).Magnitude
if ac<5 then
I=true;J=aa
local ad=X-aa
H=math.atan2(ad.Z,ad.X)
else
local ad=math.min(task.wait(),0.05)
local ae=math.min(ac,Z*ad)
local af=(aa-X).Unit
local _=X+af*ae
if _.Y<o.MinFlyHeight then _=Vector3.new(_.X,o.MinFlyHeight,_.Z)end
safeSetCFrame(S,CFrame.lookAt(_,Vector3.new(W.X,_.Y,W.Z)))
end
end
end
end
local aa=getHRP()
if aa then aa.Anchored=false end
if G then G:ChangeState(Enum.HumanoidStateType.Running)end
end

local function getEquippedTool()
local aa=getChar();if not aa then return nil end
for ab,ac in ipairs(aa:GetChildren())do
if ac:IsA"Tool"then return ac end
end
for ab,ac in ipairs(aa:GetDescendants())do
if ac:IsA"Tool"then return ac end
end
return nil
end

local function getRange()
local aa=getChar()
if aa and(aa:FindFirstChild"Buddha"or(getHRP()and getHRP():FindFirstChild"Buddha"))then
return d.BuddhaFastRange
end
return o.AttackRange
end

local function autoM1()
local aa=getChar();local ab=getHRP()
if not(aa and ab)then return end
local ac=getEquippedTool();if not ac then return end
local ad=getRange()
local ae={}
local af
for F,G in ipairs(g:GetPlayers())do
if G~=m and isAttackable(G)then
local H=G.Character
local I=H and H:FindFirstChild"HumanoidRootPart"
local J=H and H:FindFirstChild"Head"
local K=H and H:FindFirstChildOfClass"Humanoid"
if H and I and J and K and K.Health>0
and not H:GetAttribute"IsBoat"then
if(I.Position-ab.Position).Magnitude<=ad then
table.insert(ae,{H,J})
if not af then af=J end
end
end
end
end
if not af then return end
if ac:FindFirstChild"LeftClickRemote"then
local F=1
for G,H in ipairs(ae)do
local I=H[1]:FindFirstChild"HumanoidRootPart"
if I then
local J=(I.Position-ab.Position).Unit
pcall(function()ac.LeftClickRemote:FireServer(J,F)end)
F=F+1
end
end
return
end
local F=h:FindFirstChild"Modules"
local G=F and F:FindFirstChild"Net"
if not G then return end
local H=G:FindFirstChild"RE/RegisterAttack"
local I=G:FindFirstChild"RE/RegisterHit"
if not(H and I)then return end
pcall(function()
H:FireServer(0.1)
I:FireServer(af,ae)
end)
end

local function collectLeftClickRemotes()
local aa={}
local ab=getChar()
if ab then
for ac,ad in ipairs(ab:GetDescendants())do
if ad:IsA"RemoteEvent"and ad.Name=="LeftClickRemote"then aa[ad]=true end
end
end
local ac=m:FindFirstChild"Backpack"
if ac then
for ad,ae in ipairs(ac:GetDescendants())do
if ae:IsA"RemoteEvent"and ae.Name=="LeftClickRemote"then aa[ae]=true end
end
end
return aa
end

local function getNearestEnemyHRP()
local aa=getHRP()
if not aa then return nil end
local ab,ac=(math.huge)
for ad,ae in ipairs(g:GetPlayers())do
if ae~=m and isAttackable(ae)then
local af=ae.Character
local F=af and af:FindFirstChild"HumanoidRootPart"
local G=af and af:FindFirstChildOfClass"Humanoid"
if F and G and G.Health>0 and not af:GetAttribute"IsBoat"then
local H=(F.Position-aa.Position).Magnitude
if H<ab then ab=H;ac=F end
end
end
end
return ac
end

local function fruitM1Tick()
local aa=getChar()
local ab=getHRP()
if not(aa and ab)then return end
local ac=collectLeftClickRemotes()
local ad=getNearestEnemyHRP()
local ae=ad and(ad.Position-ab.Position).Unit or ab.CFrame.LookVector
for af in pairs(ac)do
if not af.Parent then
ac[af]=nil
else
pcall(function()af:FireServer(ae,1)end)
end
end
end

task.spawn(function()
while o.Loaded do
task.wait(d.FruitM1Interval)
if not o.FruitM1 then continue end
if o.HopState~="off"then continue end
pcall(fruitM1Tick)
end
end)

local function priorityScore(aa,ab)
local ac=aa.Character
local ad=ac and ac:FindFirstChild"HumanoidRootPart"
local ae=ac and ac:FindFirstChildOfClass"Humanoid"
if not(ad and ae)then return math.huge end
if inKillOnSight(aa)then return-1E9 end
local af=ab and(ad.Position-ab).Magnitude or math.huge
local F=d.TargetPriority
if F=="Weakest"then return ae.Health end
if F=="HighestLevel"then return-(getLevel(aa)or 0)end
if F=="HighestBounty"then return-(getBounty(aa)or 0)end
return af
end

local function rebuildTargetList()
local aa=getHRP()
local ab={}
if aa then
for ac,ad in pairs(o.FarBlacklist)do
if tick()>=ad then o.FarBlacklist[ac]=nil end
end
for ac in pairs(o.SafeZoneSkip)do
local ad=g:GetPlayerByUserId(ac)
if not ad or not isInSafeZone(ad)then o.SafeZoneSkip[ac]=nil end
end
local ac=aa.Position
for ad,ae in ipairs(g:GetPlayers())do
if ae~=m and not o.FarBlacklist[ae.UserId]and isAttackable(ae)then
local af=ae.Character
local F=af and af:FindFirstChild"HumanoidRootPart"
local G=af and af:FindFirstChildOfClass"Humanoid"
if F and G and G.Health>0 and not af:GetAttribute"IsBoat"then
local H=(F.Position-ac).Magnitude
if H<=o.MaxTargetDistance or inKillOnSight(ae)then
table.insert(ab,{Player=ae,Distance=H,Score=priorityScore(ae,ac)})
end
end
end
end
table.sort(ab,function(ad,ae)return ad.Score<ae.Score end)
end
o.TargetList=ab
if#ab==0 or o.HopState~="off"then
o.TargetIndex=1
o.Target=nil
else
if o.TargetIndex>#ab then o.TargetIndex=1 end
o.Target=ab[o.TargetIndex].Player
end
end



























applyNoClip(true)
enableUnbreakable()

local aa=false
task.spawn(function()
while o.Loaded do
task.wait(0.2)
if not aa and o.HopState=="off"then
local ab=getChar()
local ac=getHum()
if ab and ac and ac.Sit and ac.Health>0 then
if o.Target or isBountyLossCombat()or isInCombat()then
aa=true
local ad,ae,af,F=o.TPChase,o.AutoM1,o.AutoCombo,o.FruitM1
o.TPChase,o.AutoM1,o.AutoCombo,o.FruitM1=false,false,false,false

ac.Jump=true
pcall(function()ac:ChangeState(Enum.HumanoidStateType.Jumping)end)
task.wait(0.2)
ac.Sit=false
task.wait(0.5)

o.TPChase,o.AutoM1,o.AutoCombo,o.FruitM1=ad,ae,af,F
aa=false
end
end
end
end
end)

task.spawn(function()
while o.Loaded do
task.wait(0.2)
if tick()-o.StartupTime<d.HopGraceSeconds then continue end

if o.HopState=="off"and not o.Target then
o.HopState="waiting"
o.HopStartTime=tick()
end

if o.HopState=="waiting"then
local ab=getHRP()
local ac=getHum()
if ab and ac then
local ad=workspace:FindFirstChild"Map"
local ae=ad and ad:FindFirstChild"WaterBase-Plane"
local af
if ae then
af=ae.Position.Y+(ae.Size.Y/2)+d.WaterSurfaceMargin
else
af=ab.Position.Y
end

if not ab.Anchored then
pcall(function()
ac:ChangeState(Enum.HumanoidStateType.Physics)
ac.PlatformStand=true
end)
ab.Anchored=true
end
ab.CFrame=CFrame.new(ab.Position.X,af,ab.Position.Z)
ab.AssemblyLinearVelocity=Vector3.zero

if not isInCombat()and not isBountyLossCombat()then
o.HopState="hopping"
ab.Anchored=false
pcall(function()
ac.PlatformStand=false
ac:ChangeState(Enum.HumanoidStateType.Running)
end)
startHopLoop()
end
end
elseif o.HopState=="hopping"then
o.Target=nil
o.AimPos=nil
local ab=getHRP()
if ab and ab.Anchored then
ab.Anchored=false
local ac=getHum()
if ac then
ac.PlatformStand=false
pcall(function()ac:ChangeState(Enum.HumanoidStateType.Running)end)
end
end
end
end
end)

task.spawn(function()
while o.Loaded do
task.wait(0.1)
local ab=getChar()
local ac=ab and ab:FindFirstChildOfClass"Humanoid"
local ad=ab and ab:FindFirstChild"HumanoidRootPart"

if ac and ad and ac.Health>0 then
if o.LastHealth==0 then
o.LastHealth=ac.Health
elseif ac.Health<o.LastHealth then
local ae
local af=200
for F,G in ipairs(g:GetPlayers())do
if G~=m and not isPvpOff(G)then
local H=G.Character
local I=H and H:FindFirstChild"HumanoidRootPart"
local J=H and H:FindFirstChildOfClass"Humanoid"
if I and J and J.Health>0 then
local K=(I.Position-ad.Position).Magnitude
if K<=af then
af=K
ae=G
end
end
end
end

if ae then
o.TimeoutBlacklist[ae.UserId]=nil
o.FarBlacklist[ae.UserId]=nil
o.AllyBlacklist[ae.UserId]=nil
o.SafeZoneSkip[ae.UserId]=nil

o.Target=ae
o.TrackedTarget=ae
o.TrackedSince=tick()

o.HopState="off"
end
end
o.LastHealth=ac.Health
elseif ac and ac.Health<=0 then
o.LastHealth=0
end
end
end)

local ab=0
local ac=0

local ad=i.Heartbeat:Connect(function()
pcall(scanAllyMessages)
if tick()-ac>1 then
ac=tick()
local ad=o.Target
rebuildTargetList()
if o.Target then
if o.TrackedTarget~=o.Target then
o.TrackedTarget=o.Target
o.TrackedSince=tick()
elseif tick()-o.TrackedSince>d.TargetHoldLimit then
o.TimeoutBlacklist[o.Target.UserId]=true
o.Target=nil;o.TargetIndex=1;o.TrackedTarget=nil
end
else
o.TrackedTarget=nil
end
if ad and o.Target and d.TargetPriority=="Nearest"then
for ae,af in ipairs(o.TargetList)do
if af.Player==ad then
o.TargetIndex=ae;o.Target=ad;break
end
end
end
end
if o.TPChase and not E and o.HopState=="off"then
local ad=o.Target
local ae=ad and ad.Character and ad.Character:FindFirstChildOfClass"Humanoid"
if ad and ae and ae.Health>0 then
E=true
task.spawn(function()chaseLoop(ad);E=false end)
end
end
if o.AutoM1 and o.HopState=="off"then
local ad=tick()
if ad-ab>=0.1 then
pcall(autoM1);ab=ad
end
end
end)

local ae=Instance.new"ScreenGui"
ae.Name="ABUI"
ae.ResetOnSpawn=false
ae.Parent=m:WaitForChild"PlayerGui"

local af=Instance.new"Frame"
af.Size=UDim2.new(0,500,0,430)
af.AnchorPoint=Vector2.new(0.5,0.5)
af.Position=UDim2.new(0.5,0,0.5,0)
af.BackgroundColor3=f.MainBg
af.BackgroundTransparency=0.3
af.BorderSizePixel=0
af.Active=true
af.Draggable=true
af.Visible=false
af.Parent=ae
Instance.new("UICorner",af).CornerRadius=UDim.new(0,10)

local F=Instance.new("UIStroke",af)
F.Color=f.Stroke
F.Thickness=1

local G=Instance.new"Frame"
G.Size=UDim2.new(1,0,0,36)
G.BackgroundColor3=f.TitleBarBg
G.BackgroundTransparency=0.3
G.BorderSizePixel=0
G.Parent=af
Instance.new("UICorner",G).CornerRadius=UDim.new(0,10)

local H=Instance.new"Frame"
H.Size=UDim2.new(1,0,0,10)
H.Position=UDim2.new(0,0,1,-10)
H.BackgroundColor3=f.TitleBarBg
H.BackgroundTransparency=0.3
H.BorderSizePixel=0
H.Parent=G

local I=Instance.new"Frame"
I.Size=UDim2.new(1,-16,0,1)
I.Position=UDim2.new(0,8,1,-1)
I.BackgroundColor3=f.TitleSep
I.BorderSizePixel=0
I.Parent=G

local J=Instance.new"TextLabel"
J.Size=UDim2.new(0.45,-8,1,0)
J.Position=UDim2.new(0,12,0,0)
J.BackgroundTransparency=1
J.Text="Auto bounty | "..getSeaName()
J.TextColor3=f.TextPrimary
J.Font=Enum.Font.GothamBold
J.TextSize=15
J.TextXAlignment=Enum.TextXAlignment.Left
J.TextTruncate=Enum.TextTruncate.AtEnd
J.Parent=G

local K=Instance.new"Frame"
K.Size=UDim2.new(0.42,0,1,-6)
K.Position=UDim2.new(0.45,0,0,3)
K.BackgroundTransparency=1
K.Parent=G

local L=Instance.new"ImageLabel"
L.Size=UDim2.new(0,28,0,28)
L.Position=UDim2.new(1,-28,0.5,-14)
L.BackgroundColor3=Color3.fromRGB(200,200,200)
L.BackgroundTransparency=0.3
L.BorderSizePixel=0
L.Parent=K
Instance.new("UICorner",L).CornerRadius=UDim.new(1,0)

local M=Instance.new"Frame"
M.Size=UDim2.new(1,-34,1,0)
M.Position=UDim2.new(0,0,0,0)
M.BackgroundTransparency=1
M.Parent=K

local N=Instance.new"TextLabel"
N.Size=UDim2.new(1,0,0.5,0)
N.Position=UDim2.new(0,0,0,0)
N.BackgroundTransparency=1
N.Text=m.DisplayName
N.TextColor3=f.TextPrimary
N.Font=Enum.Font.GothamBold
N.TextSize=12
N.TextXAlignment=Enum.TextXAlignment.Right
N.TextTruncate=Enum.TextTruncate.AtEnd
N.Parent=M

local O=Instance.new"TextLabel"
O.Size=UDim2.new(1,0,0.5,0)
O.Position=UDim2.new(0,0,0.5,0)
O.BackgroundTransparency=1
O.Text="@"..m.Name
O.TextColor3=f.TextSecondary
O.Font=Enum.Font.Gotham
O.TextSize=10
O.TextXAlignment=Enum.TextXAlignment.Right
O.TextTruncate=Enum.TextTruncate.AtEnd
O.Parent=M

task.spawn(function()
local P,Q=pcall(function()
return g:GetUserThumbnailAsync(m.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size48x48)
end)
if P and Q then L.Image=Q end
end)

local P=Instance.new"TextButton"
P.Size=UDim2.new(0,26,0,26)
P.Position=UDim2.new(1,-60,0,5)
P.BackgroundColor3=f.ButtonBg
P.Text="—"
P.TextColor3=f.ButtonText
P.Font=Enum.Font.GothamBold
P.TextSize=14
P.Parent=G
Instance.new("UICorner",P).CornerRadius=UDim.new(0,5)

local Q=Instance.new"TextButton"
Q.Size=UDim2.new(0,26,0,26)
Q.Position=UDim2.new(1,-30,0,5)
Q.BackgroundColor3=f.ButtonBg
Q.Text="×"
Q.TextColor3=f.ButtonText
Q.Font=Enum.Font.GothamBold
Q.TextSize=16
Q.Parent=G
Instance.new("UICorner",Q).CornerRadius=UDim.new(0,5)

local R=Instance.new"Frame"
R.Size=UDim2.new(1,-32,1,-190)
R.Position=UDim2.new(0,16,0,44)
R.BackgroundTransparency=1
R.Parent=af

local function makeRow(S,T,U)
local V=(S-1)*28
local W=Instance.new"TextLabel"
W.Size=UDim2.new(0,140,0,26)
W.Position=UDim2.new(0,0,0,V)
W.BackgroundTransparency=1
W.Text=T
W.TextColor3=f.TextPrimary
W.Font=Enum.Font.GothamBold
W.TextSize=15
W.TextXAlignment=Enum.TextXAlignment.Left
W.Parent=R

local X=Instance.new"TextLabel"
X.Size=UDim2.new(0,10,0,26)
X.Position=UDim2.new(0,140,0,V)
X.BackgroundTransparency=1
X.Text=":"
X.TextColor3=f.TextPrimary
X.Font=Enum.Font.GothamBold
X.TextSize=15
X.TextXAlignment=Enum.TextXAlignment.Left
X.Parent=R

local Y=Instance.new"TextLabel"
Y.Size=UDim2.new(1,-170,0,26)
Y.Position=UDim2.new(0,162,0,V)
Y.BackgroundTransparency=1
Y.Text=U
Y.TextColor3=f.TextValue
Y.Font=Enum.Font.Gotham
Y.TextSize=15
Y.TextXAlignment=Enum.TextXAlignment.Left
Y.TextTruncate=Enum.TextTruncate.AtEnd
Y.Parent=R
return Y
end

local S=makeRow(1,"Status","Idle")
local T=makeRow(2,"Bounty","0")
local U=makeRow(3,"Players","0")
local V=makeRow(4,"JobId","-")
local W=makeRow(5,"Target","nil")
local X=makeRow(6,"Bounty Earned","0")
local Y=makeRow(7,"Time","0M 0S")

local Z=Instance.new"TextLabel"
Z.Size=UDim2.new(0,20,0,26)
Z.Position=UDim2.new(1,-100,0,0)
Z.BackgroundTransparency=1
Z.Text="●"
Z.Font=Enum.Font.GothamBold
Z.TextSize=18
Z.TextColor3=Color3.fromRGB(0,255,100)
Z.TextXAlignment=Enum.TextXAlignment.Left
Z.Parent=R

local _=Instance.new"TextLabel"
_.Size=UDim2.new(0,80,0,26)
_.Position=UDim2.new(1,-80,0,0)
_.BackgroundTransparency=1
_.Text="FPS:00"
_.Font=Enum.Font.GothamBold
_.TextSize=13
_.TextColor3=f.TextValue
_.TextXAlignment=Enum.TextXAlignment.Left
_.Parent=R

local ag=Instance.new"TextLabel"
ag.Size=UDim2.new(0,20,0,26)
ag.Position=UDim2.new(1,-100,0,28)
ag.BackgroundTransparency=1
ag.Text="●"
ag.Font=Enum.Font.GothamBold
ag.TextSize=18
ag.TextColor3=Color3.fromRGB(0,255,100)
ag.TextXAlignment=Enum.TextXAlignment.Left
ag.Parent=R

local ah=Instance.new"TextLabel"
ah.Size=UDim2.new(0,80,0,26)
ah.Position=UDim2.new(1,-80,0,28)
ah.BackgroundTransparency=1
ah.Text="Ping:00"
ah.Font=Enum.Font.GothamBold
ah.TextSize=13
ah.TextColor3=f.TextValue
ah.TextXAlignment=Enum.TextXAlignment.Left
ah.Parent=R

local ai=Instance.new"Frame"
ai.Size=UDim2.new(1,0,0,1)
ai.Position=UDim2.new(0,0,0,200)
ai.BackgroundColor3=f.Divider
ai.BorderSizePixel=0
ai.Parent=R

local aj=Instance.new"Frame"
aj.Size=UDim2.new(1,-32,0,134)
aj.Position=UDim2.new(0,16,1,-150)
aj.BackgroundTransparency=1
aj.Parent=af

local ak

local al=Instance.new"TextButton"
al.Size=UDim2.new(1,0,0,38)
al.Position=UDim2.new(0,0,0,0)
al.BackgroundColor3=f.SkipBg
al.Text="Skip Player"
al.TextColor3=f.SkipText
al.Font=Enum.Font.GothamBold
al.TextSize=15
al.Parent=aj
Instance.new("UICorner",al).CornerRadius=UDim.new(0,6)
al.MouseButton1Click:Connect(function()
local am=o.Target
if am then
o.TimeoutBlacklist[am.UserId]=true
o.Target=nil
o.TargetIndex=1
o.TrackedTarget=nil
al.Text="Skipped!"
task.wait(0.5)
al.Text="Skip Player"
end
end)

local am=Instance.new"TextButton"
am.Size=UDim2.new(1,0,0,38)
am.Position=UDim2.new(0,0,0,46)
am.BackgroundColor3=f.ButtonBg
am.Text="Exit"
am.TextColor3=f.ButtonText
am.Font=Enum.Font.GothamBold
am.TextSize=15
am.Parent=aj
Instance.new("UICorner",am).CornerRadius=UDim.new(0,6)
am.MouseButton1Click:Connect(function()if ak then ak()end end)

local an=Instance.new"TextButton"
an.Size=UDim2.new(1,0,0,38)
an.Position=UDim2.new(0,0,0,92)
an.BackgroundColor3=f.ButtonBg
an.Text="Server Hop"
an.TextColor3=f.ButtonText
an.Font=Enum.Font.GothamBold
an.TextSize=15
an.Parent=aj
Instance.new("UICorner",an).CornerRadius=UDim.new(0,6)
an.MouseButton1Click:Connect(function()
if isBountyLossCombat()then
an.Text="Bounty Risk!"
task.wait(1)
an.Text="Server Hop"
return
end
if o.HopState=="hopping"then return end
o.HopState="hopping"
startHopLoop()
end)

local ao=Instance.new"TextLabel"
ao.Size=UDim2.new(0,220,0,16)
ao.Position=UDim2.new(1,-228,1,-18)
ao.BackgroundTransparency=1
ao.Text=a.." — made by 5hu_ta"
ao.TextColor3=f.TextValue
ao.Font=Enum.Font.GothamBold
ao.TextSize=11
ao.TextXAlignment=Enum.TextXAlignment.Right
ao.Parent=af

local ap=Instance.new"TextButton"
ap.Size=UDim2.new(0,44,0,44)
ap.Position=UDim2.new(0,20,0,20)
ap.BackgroundColor3=f.ToggleBtnBg
ap.Text="📋"
ap.TextSize=22
ap.TextColor3=f.ToggleBtnText
ap.Font=Enum.Font.GothamBold
ap.Active=true
ap.Draggable=true
ap.Parent=ae
Instance.new("UICorner",ap).CornerRadius=UDim.new(1,0)
local aq=Instance.new("UIStroke",ap)
aq.Color=f.ToggleBtnStroke
aq.Thickness=1
ap.MouseButton1Click:Connect(function()
af.Visible=not af.Visible
end)

local function getStatusText()
if o.HopState=="waiting"then return"Waiting (InCombat)"end
if o.HopState=="hopping"then return"Hopping"end
if o.Target then
if o.TPChase then return"Chasing"end
return"Target set"
end
return"Idle"
end

ak=function()
o.TPChase=false;o.AutoM1=false;o.AutoCombo=false
o.CameraLock=false;o.AutoHop=false;o.FruitM1=false
o.Unbreakable=false;o.AimPos=nil
o.DeathDodge=false;o.GunAimbot=false
o.HopState="off"
if o.NoClip then applyNoClip(false)end
if o.WalkWater then applyWalkWater(false)end
for ar,as in ipairs(s)do as:Disconnect()end
s={}
for ar,as in ipairs(t)do pcall(function()as:Disconnect()end)end
t={}

for ar,as in ipairs(g:GetPlayers())do removeNameESP(as)end

o.Loaded=false
local ar=getHRP();if ar then ar.Anchored=false end
if ad then ad:Disconnect()end
pcall(function()i:UnbindFromRenderStep"ABAimLock"end)
ae:Destroy()
getgenv().AB_Lock=false
end

local ar=false
P.MouseButton1Click:Connect(function()
ar=not ar
R.Visible=not ar
aj.Visible=not ar
ao.Visible=not ar
af.Size=ar and UDim2.new(0,500,0,36)or UDim2.new(0,500,0,430)
af.Position=ar and UDim2.new(0.5,0,0.5,-172)or UDim2.new(0.5,0,0.5,0)
end)
Q.MouseButton1Click:Connect(function()if ak then ak()end end)

task.spawn(function()
while o.Loaded do
task.wait(0.2)
if not af.Parent then break end
local as=getBounty(m)or 0
S.Text=getStatusText()
T.Text=shortNumber(as)
U.Text=tostring(#g:GetPlayers())
V.Text=game.JobId~=""and game.JobId or"-"
W.Text=o.Target and o.Target.Name or"nil"
if p.BountyEarned<0 then p.BountyEarned=0 end
X.Text=commaFormat(p.BountyEarned)
Y.Text=formatTime(os.time()-p.StartTime)

local at=math.floor((m:GetNetworkPing()or 0)*1000+0.5)
_.Text="FPS:"..tostring(C)
ah.Text="Ping:"..tostring(at)

if C<=25 then
Z.TextColor3=Color3.fromRGB(255,50,50)
elseif C<=50 then
Z.TextColor3=Color3.fromRGB(255,255,50)
else
Z.TextColor3=Color3.fromRGB(50,255,50)
end

if at<=25 then
ag.TextColor3=Color3.fromRGB(50,255,50)
elseif at<=75 then
ag.TextColor3=Color3.fromRGB(255,255,50)
else
ag.TextColor3=Color3.fromRGB(255,50,50)
end
end
end)

print("[AB "..a.."] Loaded.")