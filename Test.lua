local P,T,U=game:GetService("Players"),game:GetService("TweenService"),game:GetService("UserInputService")
local L=P.LocalPlayer
local G=L:WaitForChild("PlayerGui")
if G:FindFirstChild("M")then G["M"]:Destroy()end
local S=Instance.new("ScreenGui",G)S.Name="M"S.ResetOnSpawn=false

-- Таймер (умный, всегда работает в фоне)
local TimerLabel=Instance.new("TextLabel",S)
TimerLabel.Size=UDim2.new(0,200,0,30)
TimerLabel.Position=UDim2.new(0.5,-100,0.02,0)
TimerLabel.BackgroundTransparency=1 TimerLabel.Text=""TimerLabel.TextColor3=Color3.fromRGB(255,255,255)
TimerLabel.Font=Enum.Font.SourceSansBold TimerLabel.TextSize=20 TimerLabel.TextStrokeTransparency=0.5 TimerLabel.Visible=false

local OB=Instance.new("TextButton",S)OB.Size=UDim2.new(0,60,0,40)OB.Position=UDim2.new(0.05,0,0.4,0)OB.BackgroundColor3=Color3.fromRGB(35,35,35)OB.Text="MM2"OB.TextColor3=Color3.fromRGB(0,255,0)OB.Font=Enum.Font.SourceSansBold OB.TextSize=18 OB.Visible=false
Instance.new("UICorner",OB).CornerRadius=UDim.new(0,8)
local d,i,ds,sp
OB.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then d=true ds=inp.Position sp=OB.Position inp.Changed:Connect(function()if inp.UserInputState==Enum.UserInputState.End then d=false end end)end end)
OB.InputChanged:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch then i=inp end end)
U.InputChanged:Connect(function(inp)if inp==i and d then local dt=inp.Position-ds OB.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dt.X,sp.Y.Scale,sp.Y.Offset+dt.Y)end end)

-- Меню со скроллингом
local MF=Instance.new("Frame",S)MF.Size=UDim2.new(0,220,0,260)MF.Position=UDim2.new(0.5,-110,0.5,-130)MF.BackgroundColor3=Color3.fromRGB(20,20,20)MF.BorderSizePixel=0 MF.Active=true MF.Visible=true
Instance.new("UICorner",MF).CornerRadius=UDim.new(0,10)
local Tl=Instance.new("TextLabel",MF)Tl.Size=UDim2.new(1,0,0,30)Tl.BackgroundColor3=Color3.fromRGB(30,30,30)Tl.Text="MM2 МЕНЮ"Tl.TextColor3=Color3.fromRGB(255,255,255)Tl.Font=Enum.Font.SourceSansBold Tl.TextSize=14
Instance.new("UICorner",Tl).CornerRadius=UDim.new(0,10)
local CB=Instance.new("TextButton",MF)CB.Size=UDim2.new(0,30,0,30)CB.Position=UDim2.new(1,-30,0,0)CB.BackgroundTransparency=1 CB.Text="×"CB.TextColor3=Color3.fromRGB(255,70,70)CB.Font=Enum.Font.SourceSansBold CB.TextSize=24
local SF=Instance.new("ScrollingFrame",MF)SF.Size=UDim2.new(1,0,1,-30)SF.Position=UDim2.new(0,0,0,30)SF.BackgroundTransparency=1 SF.ScrollBarThickness=8 SF.CanvasSize=UDim2.new(0,0,0,300)
local UIList=Instance.new("UIListLayout",SF)UIList.Padding=UDim.new(0,5)UIList.HorizontalAlignment=Enum.HorizontalAlignment.Center UIList.SortOrder=Enum.SortOrder.LayoutOrder
local TB=Instance.new("TextButton",SF)TB.Size=UDim2.new(0,200,0,40)TB.BackgroundColor3=Color3.fromRGB(200,50,50)TB.Text="esp: выкл"TB.TextColor3=Color3.fromRGB(255,255,255)TB.Font=Enum.Font.SourceSansBold TB.TextSize=14 TB.LayoutOrder=1
Instance.new("UICorner",TB).CornerRadius=UDim.new(0,6)
local AF=Instance.new("TextButton",SF)AF.Size=UDim2.new(0,200,0,40)AF.BackgroundColor3=Color3.fromRGB(200,50,50)AF.Text="фарм: выкл"AF.TextColor3=Color3.fromRGB(255,255,255)AF.Font=Enum.Font.SourceSansBold AF.TextSize=14 AF.LayoutOrder=2
Instance.new("UICorner",AF).CornerRadius=UDim.new(0,6)
local AG=Instance.new("TextButton",SF)AG.Size=UDim2.new(0,200,0,40)AG.BackgroundColor3=Color3.fromRGB(200,50,50)AG.Text="авто-пистолет: выкл"AG.TextColor3=Color3.fromRGB(255,255,255)AF.Font=Enum.Font.SourceSansBold AG.TextSize=14 AG.LayoutOrder=3
Instance.new("UICorner",AG).CornerRadius=UDim.new(0,6)
local TM=Instance.new("TextButton",SF)TM.Size=UDim2.new(0,200,0,40)TM.BackgroundColor3=Color3.fromRGB(200,50,50)TM.Text="таймер: выкл"TM.TextColor3=Color3.fromRGB(255,255,255)TM.Font=Enum.Font.SourceSansBold TM.TextSize=14 TM.LayoutOrder=4
Instance.new("UICorner",TM).CornerRadius=UDim.new(0,6)
local SL=Instance.new("TextLabel",SF)SL.Size=UDim2.new(0,200,0,60)SL.BackgroundTransparency=1 SL.Text=""SL.TextColor3=Color3.fromRGB(200,200,200)SL.Font=Enum.Font.SourceSans SL.TextSize=12 SL.TextWrapped=true SL.LayoutOrder=5

OB.MouseButton1Down:Connect(function()if not d then MF.Visible=true OB.Visible=false end end)
CB.MouseButton1Down:Connect(function()MF.Visible=false OB.Visible=true end)

local espE,farE,gunE=false,false,false
local bils,lastSt,lastPos={},{},{}
local SP=25
local function getRole(pl)if pl==L then return end local c=pl.Character if not c then return end local bp=pl:FindFirstChild("Backpack")local isM=(bp and(bp:FindFirstChild("Knife")or bp:FindFirstChild("RealKnife")))or(c:FindFirstChild("Knife")or c:FindFirstChild("RealKnife"))local isS=(bp and(bp:FindFirstChild("Gun")or bp:FindFirstChild("Luger")))or(c:FindFirstChild("Gun")or c:FindFirstChild("Luger"))if pl:FindFirstChild("Status")and pl.Status:FindFirstChild("Role")then if pl.Status.Role.Value=="Murderer"then isM=true end if pl.Status.Role.Value=="Sheriff"then isS=true end end if isM then return"маньяк",Color3.fromRGB(255,0,0)end if isS then return"шериф",Color3.fromRGB(0,0,255)end return"мирный",Color3.fromRGB(0,255,0)end
local function applyH(pl,col)if pl==L then return end local c=pl.Character if c and c:FindFirstChild("HumanoidRootPart")then local hl=c:FindFirstChild("MM2_Highlight")if not hl then hl=Instance.new("Highlight")hl.Name="MM2_Highlight"hl.Adornee=c hl.OutlineColor=Color3.new(1,1,1)hl.FillTransparency=0.4 hl.Parent=c end hl.FillColor=col end end
local function remH()for _,pl in ipairs(P:GetPlayers())do if pl.Character then local hl=pl.Character:FindFirstChild("MM2_Highlight")if hl then hl:Destroy()end end end end
local function remB()for _,b in pairs(bils)do if b and b.Parent then b:Destroy()end end bils={}end
local function updB(pl)local c=pl.Character if not c or not c:FindFirstChild("Head")then if bils[pl]then bils[pl]:Destroy()bils[pl]=nil end return end local ro,col=getRole(pl)if not ro then if bils[pl]then bils[pl]:Destroy()bils[pl]=nil end return end local dist=""if L.Character and L.Character:FindFirstChild("HumanoidRootPart")then local mp=L.Character.HumanoidRootPart.Position local tp=c:FindFirstChild("Head")and c.Head.Position or c:GetPivot().Position dist=string.format("%.1f studs",(mp-tp).Magnitude)end local bb=bils[pl]if not bb then bb=Instance.new("BillboardGui")bb.AlwaysOnTop=true bb.Size=UDim2.new(0,200,0,40)bb.StudsOffset=Vector3.new(0,2.5,0)bb.Parent=c:FindFirstChild("Head")or c:FindFirstChild("HumanoidRootPart")bils[pl]=bb local tl=Instance.new("TextLabel")tl.Size=UDim2.new(1,0,1,0)tl.BackgroundTransparency=1 tl.Font=Enum.Font.SourceSansBold tl.TextSize=16 tl.TextStrokeTransparency=0.5 tl.Parent=bb end local tl=bb:FindFirstChildOfClass("TextLabel")if tl then tl.Text=string.format("%s [%s]\n%s",pl.Name,ro,dist)tl.TextColor3=col end end
local espStarted=false
local function espLoop()while true do wait(0.4)if espE then for _,pl in ipairs(P:GetPlayers())do if pl~=L then local ro,col=getRole(pl)if ro then applyH(pl,col)updB(pl)end end end else remH()remB()end end end
TB.MouseButton1Down:Connect(function()espE=not espE if espE then TB.BackgroundColor3=Color3.fromRGB(50,200,50)TB.Text="esp: вкл"if not espStarted then espStarted=true espLoop()end else TB.BackgroundColor3=Color3.fromRGB(200,50,50)TB.Text="esp: выкл"end end)
local function findCoins()local coins={}for _,o in ipairs(workspace:GetDescendants())do if o.Name:lower():find("coin")and(o:IsA("BasePart")or o:IsA("Model"))then table.insert(coins,o)end end local folders={"Coins","CoinContainer","DroppedCoins","Collectibles","CoinSpawn"}for _,fn in ipairs(folders)do local f=workspace:FindFirstChild(fn)if f then for _,ch in ipairs(f:GetChildren())do if ch:IsA("BasePart")or ch:IsA("Model")then table.insert(coins,ch)end end end end return coins end
local function getCoinPos(coin)if coin:IsA("Model")then local p=coin.PrimaryPart if p then return p.Position end for _,ch in ipairs(coin:GetChildren())do if ch:IsA("BasePart")then return ch.Position end end elseif coin:IsA("BasePart")then return coin.Position end return nil end
local function tweenPos(root,target,keep)local dist=(root.Position-target).Magnitude if dist<1.5 then root.CFrame=CFrame.new(target)return true end local dur=math.min(dist/SP,5)local info=TweenInfo.new(dur,Enum.EasingStyle.Linear)local goal={CFrame=CFrame.new(target)}local tw=T:Create(root,info,goal)tw:Play()local comp=false tw.Completed:Connect(function()comp=true end)while not comp and(keep==nil or keep)do wait(0.1)end if comp then return true else tw:Cancel()return false end end
local isF,touched,blocked=false,{},{}
local function farmOnce()while farE do local ch=L.Character if not ch or not ch:FindFirstChild("HumanoidRootPart")then wait(1)else local root=ch.HumanoidRootPart isF=true local coins=findCoins()if #coins>0 then for c,_ in pairs(touched)do if not c:IsDescendantOf(workspace)then touched[c]=nil end end for c,_ in pairs(blocked)do if not c:IsDescendantOf(workspace)then blocked[c]=nil end end local bestC,bestP,bestD=nil,nil,math.huge for _,c in ipairs(coins)do if not touched[c]and not blocked[c]then local pos=getCoinPos(c)if pos then local dist=(pos-root.Position).Magnitude if dist>2 and dist<bestD then bestD=dist;bestC=c;bestP=pos end end end end if bestC and bestP then local ok=tweenPos(root,bestP,farE)if not ok then blocked[bestC]=true;wait(0.1)else touched[bestC]=true;wait(0.05)end else if #coins>0 and next(blocked)then blocked={}end;wait(0.2)end else wait(0.5)end end end touched={};blocked={};isF=false end
AF.MouseButton1Down:Connect(function()farE=not farE if farE then AF.BackgroundColor3=Color3.fromRGB(50,200,50)AF.Text="фарм: вкл"farmOnce()else AF.BackgroundColor3=Color3.fromRGB(200,50,50)AF.Text="фарм: выкл"end end)

-- Авто-пистолет (мгновенный телепорт и возврат)
local function findSheriffs()local sh={}for _,pl in ipairs(P:GetPlayers())do if pl~=L and pl.Character then local isS=false if pl:FindFirstChild("Status")and pl.Status:FindFirstChild("Role")then isS=(pl.Status.Role.Value=="Sheriff")end if isS then table.insert(sh,pl)if pl.Character:FindFirstChild("HumanoidRootPart")then lastPos[pl]=pl.Character.HumanoidRootPart.Position end end end end return sh end
local function gunLogic(dpos)local ch=L.Character if not ch or not ch:FindFirstChild("HumanoidRootPart")then return end local root=ch.HumanoidRootPart;local start=root.CFrame
SL.Text="пистолет: телепорт к месту"root.CFrame=CFrame.new(dpos)SL.Text="пистолет: жду 0.5с"wait(0.5)root.CFrame=start SL.Text="пистолет: вернулся!"end
local gunStarted=false
AG.MouseButton1Down:Connect(function()gunE=not gunE if gunE then AG.BackgroundColor3=Color3.fromRGB(50,200,50)AG.Text="авто-пистолет: вкл"local sh=findSheriffs()lastSt={}for _,pl in ipairs(sh)do lastSt[pl]=true end
if not gunStarted then gunStarted=true while true do wait(0.2)if not gunE then break end
local cur=findSheriffs()local alive={}for _,pl in ipairs(cur)do alive[pl]=true end
for pl,was in pairs(lastSt)do if was and not alive[pl]then local pos=lastPos[pl]if pos then SL.Text="шериф умер! телепорт"gunLogic(pos)lastSt[pl]=nil break end end end
for pl in pairs(lastSt)do if not alive[pl]then lastSt[pl]=nil end end for pl in pairs(alive)do lastSt[pl]=true end end end
else AG.BackgroundColor3=Color3.fromRGB(200,50,50)AG.Text="авто-пистолет: выкл"end end)

-- Таймер (умный, всегда работает в фоне, кнопка только показывает/скрывает)
local roundStart=nil
local roundActive=false
local timerVisible=false
TM.MouseButton1Down:Connect(function()
    timerVisible=not timerVisible
    if timerVisible then
        TM.BackgroundColor3=Color3.fromRGB(50,200,50)TM.Text="таймер: вкл"
        TimerLabel.Visible=true
    else
        TM.BackgroundColor3=Color3.fromRGB(200,50,50)TM.Text="таймер: выкл"
        TimerLabel.Visible=false
    end
end)
spawn(function()while true do wait(0.5)
    local hasWeapon=L.Character and(L.Character:FindFirstChild("Knife")or L.Character:FindFirstChild("Gun"))or(L.Backpack and(L.Backpack:FindFirstChild("Knife")or L.Backpack:FindFirstChild("Gun")))
    if hasWeapon and not roundActive then
        roundStart=tick()
        roundActive=true
    elseif not hasWeapon and roundActive then
        roundActive=false
        roundStart=nil
    end
    if roundActive then
        local elapsed=tick()-roundStart
        local remaining=math.max(0,180-math.floor(elapsed))
        local min=math.floor(remaining/60)
        local s=remaining%60
        TimerLabel.Text=string.format("время: %02d:%02d",min,s)
    else
        TimerLabel.Text="время: 03:00"
    end
    local coinCount=#findCoins()local status=""if isF then status="фарм..."elseif farE then status="ожидание"else status="ожидание"end SL.Text="монет: "..coinCount.."\nстатус: "..status
end end)
