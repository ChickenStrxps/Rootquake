local Players = game:GetService("Players")
local Rules = require(script.Parent.Rules)
local V, rgb = Vector3.new, Color3.fromRGB
local function block(name, pos, size, color, material, class)
    local p = Instance.new(class or "Part")
    p.Name, p.Anchored, p.Size, p.Position = name, true, size, pos
    p.Material, p.Color = material or Enum.Material.Slate, color
    p.Parent = workspace
    return p
end
local function interact(p, title, action)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText, prompt.ObjectText = title, p.Name
    prompt.MaxActivationDistance, prompt.HoldDuration = 10, 0.25
    prompt.Parent = p
    prompt.Triggered:Connect(function(player)
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local h = char and char:FindFirstChildOfClass("Humanoid")
        if p.Parent and prompt.Enabled and root and h and h.Health > 0 and (root.Position-p.Position).Magnitude <= 11 then
            action(player,prompt)
        end
    end)
end
local function add(player, key, count)
    player:SetAttribute(key,(player:GetAttribute(key) or 0)+count)
end
local function bank(player)
    local left, score = Rules.bank(player:GetAttribute("Cargo") or 0)
    player:SetAttribute("Cargo",left)
    add(player,"Score",score)
end
local function hud(player, message)
    local gui = player:FindFirstChildOfClass("PlayerGui")
    if not gui then return end
    local panel = gui:FindFirstChild("Status")
    if not panel then
        panel = Instance.new("ScreenGui")
        panel.Name, panel.ResetOnSpawn = "Status", false
        local label = Instance.new("TextLabel")
        label.Name, label.Size = "Readout", UDim2.fromScale(0.84,0.09)
        label.Position = UDim2.fromScale(0.08,0.02)
        label.BackgroundColor3, label.BackgroundTransparency = rgb(12,20,35),0.15
        label.TextColor3, label.TextScaled, label.Font = rgb(235,245,225),true,Enum.Font.GothamBold
        label.Parent, panel.Parent = panel, gui
    end
    panel.Readout.Text = message
end
game:GetService("Lighting").ClockTime = 15
block("Bedrock",V(0,-2,0),V(140,4,90),rgb(38,38,55))
block("Camp",V(0,0.5,13),V(10,1,10),rgb(87,151,117),Enum.Material.Wood,"SpawnLocation")
local kiln = block("Kiln",V(-8,2,11),V(4,4,4),rgb(190,103,255),Enum.Material.Neon)
interact(kiln,"Refine 5 amber",bank)
local turn, holes = 0,{}
local plant
local function bloom()
    for i,cell in ipairs(holes) do
        local occupied = false
        for _,p in Players:GetPlayers() do
            local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
            if root and (root.Position-cell.pos).Magnitude < 6 then occupied = true break end
        end
        if not occupied then
            table.remove(holes,i)
            plant(cell.pos,true,true)
            return
        end
    end
end
plant = function(pos,ore,root)
    local color = root and rgb(77,247,162) or ore and rgb(255,163,57) or rgb(98,67,61)
    local p = block(root and "Amber root" or ore and "Amber" or "Shale",pos,V(4,4,4),color,ore and Enum.Material.Neon or Enum.Material.Slate)
    interact(p,"Mine",function(player,prompt)
        prompt.Enabled = false
        p:Destroy()
        local nextTurn,gain,grow = Rules.dig(turn,ore)
        turn = nextTurn
        add(player,"Cargo",gain)
        table.insert(holes,{pos=pos})
        if grow then bloom() end
    end)
end
for x=-10,10 do
    for z=0,4 do
        for y=1,3+z+math.floor(2*math.cos(x/3)) do
            plant(V(4*x,4*y-2,-4*z),Rules.ore(x+z,y),false)
        end
    end
end
while task.wait(0.3) do
    for _,p in Players:GetPlayers() do
        hud(p,("Amber %d of 5    /    Ingots %d    /    Bloom in %d cuts\nMine gold or green   â€¢   Refine at violet kiln"):format(p:GetAttribute("Cargo") or 0,p:GetAttribute("Score") or 0,4-turn%4))
    end
end
