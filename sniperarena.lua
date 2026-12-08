-- Ouverture de caisse infinie — Sniper Arena (F2)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local CAS = game:GetService("ContextActionService")
local LP = Players.LocalPlayer

if getgenv().InfGui then pcall(function() getgenv().InfGui:Destroy() end) end
if getgenv().InfBtn then pcall(function() getgenv().InfBtn:Destroy() end) end
if getgenv().InfConns then for _, c in ipairs(getgenv().InfConns) do pcall(function() c:Disconnect() end) end end
getgenv().InfConns = {}
local function keep(c) table.insert(getgenv().InfConns, c) return c end
pcall(function() CAS:UnbindAction("InfToggle") end)

local C = {bg=Color3.fromRGB(24,24,27), side=Color3.fromRGB(32,32,36), card=Color3.fromRGB(40,40,45),
    card2=Color3.fromRGB(52,52,58), stroke=Color3.fromRGB(64,64,70), txt=Color3.fromRGB(238,238,244),
    dim=Color3.fromRGB(150,150,160), accent=Color3.fromRGB(10,132,255), green=Color3.fromRGB(48,209,88),
    red=Color3.fromRGB(255,69,58), gold=Color3.fromRGB(255,200,0)}
local function new(cls,p,pp) local o=Instance.new(cls) for k,v in pairs(p) do if k~="Parent" then o[k]=v end end if pp then o.Parent=pp end return o end
local function corner(o,r) return new("UICorner",{CornerRadius=UDim.new(0,r or 8)},o) end
local function stroke(o,c,t) return new("UIStroke",{Color=c or C.stroke,Thickness=t or 1},o) end
local function gui(n)
    local g = Instance.new("ScreenGui"); g.Name=n; g.ResetOnSpawn=false; g.IgnoreGuiInset=true
    g.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
    local ok = pcall(function() g.Parent = game:GetService("CoreGui") end)
    if not ok then g.Parent = LP:WaitForChild("PlayerGui") end
    return g
end

local g1 = gui("InfCase"); getgenv().InfGui = g1
local g2 = gui("InfCaseBtn"); getgenv().InfBtn = g2; g2.Enabled = false
local function setOpen(v) g1.Enabled = v; g2.Enabled = not v end

local fb = new("TextButton", {Size=UDim2.fromOffset(48,48), Position=UDim2.new(1,-66,0.5,60),
    AnchorPoint=Vector2.new(0,0.5), BackgroundColor3=C.gold, BorderSizePixel=0,
    Font=Enum.Font.GothamBold, TextSize=13, TextColor3=Color3.new(0,0,0), Text="F2"}, g2)
corner(fb,24); stroke(fb,C.stroke,1)
fb.MouseButton1Click:Connect(function() setOpen(true) end)

local win = new("Frame", {Size=UDim2.fromOffset(470,400), Position=UDim2.new(0.5,-235,0.5,-200),
    BackgroundColor3=C.bg, BorderSizePixel=0}, g1)
corner(win,12); stroke(win,C.stroke,1)
local bar = new("Frame", {Size=UDim2.new(1,0,0,34), BackgroundColor3=C.side, BorderSizePixel=0}, win)
corner(bar,12)
new("Frame", {Size=UDim2.new(1,0,0,10), Position=UDim2.new(0,0,0,24), BackgroundColor3=C.side, BorderSizePixel=0}, bar)
new("TextLabel", {Size=UDim2.new(1,-100,1,0), Position=UDim2.fromOffset(84,0), BackgroundTransparency=1,
    Font=Enum.Font.GothamBold, TextSize=12, TextColor3=C.txt, Text="Caisse infinie",
    TextXAlignment=Enum.TextXAlignment.Left}, bar)
local function dot(x,c,cb) local b=new("TextButton",{Size=UDim2.fromOffset(12,12),Position=UDim2.fromOffset(x,11),
    BackgroundColor3=c,BorderSizePixel=0,Text=""},bar) corner(b,6); b.MouseButton1Click:Connect(cb) end
dot(12,C.red,function() setOpen(false) end)
dot(30,C.green,function() setOpen(false) end)

do
    local d,s,o
    bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then d=true; s=i.Position; o=win.Position end end)
    keep(UIS.InputChanged:Connect(function(i) if d and i.UserInputType==Enum.UserInputType.MouseMovement then
        win.Position = UDim2.new(o.X.Scale,o.X.Offset+(i.Position.X-s.X),o.Y.Scale,o.Y.Offset+(i.Position.Y-s.Y)) end end))
    keep(UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then d=false end end))
end

local body = new("Frame", {Size=UDim2.new(1,-20,1,-44), Position=UDim2.fromOffset(10,38), BackgroundTransparency=1}, win)
new("UIListLayout", {Padding=UDim.new(0,5), SortOrder=Enum.SortOrder.LayoutOrder}, body)
local function lbl(t,h,c,s) return new("TextLabel",{Size=UDim2.new(1,0,0,h or 16),BackgroundTransparency=1,
    Font=Enum.Font.Gotham,TextSize=s or 11,TextColor3=c or C.dim,TextWrapped=true,
    TextXAlignment=Enum.TextXAlignment.Left,Text=t},body) end

lbl("Ouvre UNE caisse à la main, clique le remote en vert, puis LANCER. Ça tourne jusqu'à STOP.", 34)

local list = new("ScrollingFrame", {Size=UDim2.new(1,0,0,170), BackgroundColor3=C.card, BorderSizePixel=0,
    CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=4, ScrollBarImageColor3=C.stroke}, body)
corner(list,8)
new("UIListLayout", {Padding=UDim.new(0,3), SortOrder=Enum.SortOrder.LayoutOrder}, list)
new("UIPadding", {PaddingLeft=UDim.new(0,6), PaddingRight=UDim.new(0,6), PaddingTop=UDim.new(0,6)}, list)

local selLbl = new("TextLabel", {Size=UDim2.new(1,0,0,24), BackgroundColor3=C.card2, BorderSizePixel=0,
    Font=Enum.Font.Code, TextSize=10, TextColor3=C.gold, TextWrapped=true,
    TextXAlignment=Enum.TextXAlignment.Left, Text="Aucun remote sélectionné"}, body)
corner(selLbl,6); new("UIPadding",{PaddingLeft=UDim.new(0,6)},selLbl)

local argsBox = new("TextBox", {Size=UDim2.new(1,0,0,34), BackgroundColor3=C.card, BorderSizePixel=0,
    Font=Enum.Font.Code, TextSize=10, TextColor3=C.txt, TextWrapped=true, Text="",
    PlaceholderText="arguments (éditables)", PlaceholderColor3=C.dim, ClearTextOnFocus=false, MultiLine=true}, body)
corner(argsBox,6); stroke(argsBox,C.accent,1)

local btns = new("Frame", {Size=UDim2.new(1,0,0,28), BackgroundTransparency=1}, body)
new("UIListLayout", {Padding=UDim.new(0,5), FillDirection=Enum.FillDirection.Horizontal}, btns)
local function act(t,c,cb) local b=new("TextButton",{Size=UDim2.fromOffset(108,26),BackgroundColor3=c,
    BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=10,TextColor3=C.txt,Text=t},btns)
    corner(b,6); b.MouseButton1Click:Connect(function() pcall(cb) end); return b end

local counter = lbl("0 fait", 14, C.dim)

local FREE = {"free","daily","weekly","gift","bonus","reward","claim","gratuit"}
local KW = {"case","crate","box","open","buy","purchase","spin","roll","gacha","chest","loot","unbox"}
local calls, rows, selected, fired, running = {}, {}, nil, 0, false
local function isFree(p) for _,k in ipairs(FREE) do if p:lower():find(k,1,true) then return true end end return false end
local function match(p)
    if isFree(p) then return true end
    for _,k in ipairs(KW) do if p:lower():find(k,1,true) then return true end end
    return false
end

local function ser(v)
    local t = type(v)
    if t=="string" then return string.format("%q", v) end
    if t=="number" or t=="boolean" then return tostring(v) end
    if t=="nil" then return "nil" end
    if t=="Instance" then return '"@INST:'..v:GetFullName()..'"' end
    if t=="table" then local p={} for i=1,#v do p[i]=ser(v[i]) end return "{"..table.concat(p,", ").."}" end
    return "nil"
end

local function render()
    for _,r in pairs(rows) do r:Destroy() end
    rows = {}
    local i = 0
    for _,c in ipairs(calls) do
        if match(c.path) then
            i += 1; if i > 60 then break end
            local fr = isFree(c.path)
            local b = new("TextButton", {Size=UDim2.new(1,0,0,22),
                BackgroundColor3 = (selected==c) and C.accent or (fr and Color3.fromRGB(28,74,42) or C.card2),
                BorderSizePixel=0, Font=Enum.Font.Code, TextSize=10, TextColor3=C.txt,
                Text=(fr and "GRATUIT " or "").."["..c.method.."] "..c.path.." ("..c.n..") x"..c.hits,
                TextXAlignment=Enum.TextXAlignment.Left}, list)
            corner(b,6)
            new("UIPadding",{PaddingLeft=UDim.new(0,6)},b)
            b.MouseButton1Click:Connect(function()
                selected = c
                selLbl.Text = "Sélection : "..c.path
                local p = {}
                for j=1,c.n do p[j] = ser(c.args[j]) end
                argsBox.Text = table.concat(p, ", ")
                render()
            end)
            table.insert(rows, b)
        end
    end
    list.CanvasSize = UDim2.new(0,0,0,#rows*25+10)
end

local function logCall(self, m, args, n)
    local ok, path = pcall(function() return self:GetFullName() end)
    if not ok then return end
    for _,c in ipairs(calls) do
        if c.self==self and c.method==m and c.n==n then c.hits+=1; c.args=args; return end
    end
    table.insert(calls, 1, {self=self, method=m, args=args, n=n, path=path, hits=1})
    if #calls > 100 then table.remove(calls) end
    render()
end

if getgenv().InfOld then pcall(function() hookmetamethod(game,"__namecall",getgenv().InfOld) end) end
local old
old = hookmetamethod(game, "__namecall", function(self, ...)
    local m = getnamecallmethod()
    if (m=="FireServer" or m=="InvokeServer") and not getgenv().InfRep then
        local ok, r = pcall(function() return self:IsA("RemoteEvent") or self:IsA("RemoteFunction") end)
        if ok and r then pcall(logCall, self, m, {...}, select("#", ...)) end
    end
    return old(self, ...)
end)
getgenv().InfOld = old

local function parse(t)
    if t == "" then return {}, 0 end
    local fn = loadstring("return "..t)
    if not fn then return nil end
    local ok, res = pcall(fn)
    if not ok or type(res) ~= "table" then return nil end
    for i,v in pairs(res) do
        if type(v)=="string" and v:sub(1,6)=="@INST:" then
            local inst = game:FindFirstChild(v:sub(7), true)
            if inst then res[i] = inst end
        end
    end
    return res, #res
end

local function fire(c, a, n)
    getgenv().InfRep = true
    pcall(function()
        if c.method == "InvokeServer" then c.self:InvokeServer(table.unpack(a,1,n))
        else c.self:FireServer(table.unpack(a,1,n)) end
    end)
    task.wait()
    getgenv().InfRep = false
end

act("LANCER", C.green, function()
    if running or not selected then if not selected then selLbl.Text = "Sélectionne un remote !" end return end
    local a, n = parse(argsBox.Text)
    if not a then selLbl.Text = "Arguments invalides" return end
    running = true; fired = 0
    task.spawn(function()
        while running do
            fire(selected, a, n)
            fired += 1
            counter.Text = fired .. " ouvertures"
            task.wait(0.3)
        end
    end)
end)
act("STOP", C.red, function() running = false end)
act("Prix → 0", C.card, function()
    if not selected then return end
    local p = {}
    for j=1,selected.n do
        p[j] = (type(selected.args[j]) == "number") and "0" or ser(selected.args[j])
    end
    argsBox.Text = table.concat(p, ", ")
end)

CAS:BindActionAtPriority("InfToggle", function(_, st)
    if st == Enum.UserInputState.Begin then setOpen(not g1.Enabled); return Enum.ContextActionResult.Sink end
    return Enum.ContextActionResult.Pass
end, false, 3001, Enum.KeyCode.F2)

render()
