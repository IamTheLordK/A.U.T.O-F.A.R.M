--// Anti idle.
game:GetService("Players").LocalPlayer.Idled:Connect(function()
 game:GetService("VirtualUser"):CaptureController()
 game:GetService("VirtualUser"):ClickButton2(Vector2.zero)
end)

--// Autofarm.
local Max = 40 --max coins.
local Self --global cause InvokeServer in loop kills movement performance :V

task.spawn(function()
 while task.wait() do
  Self = game:GetService("ReplicatedStorage").Remotes.Gameplay.GetCurrentPlayerData:InvokeServer()[game.Players.LocalPlayer.Name]
  
  if Self and not Self.Dead and Self.Coins >= Max then
   local Char = game.Players.LocalPlayer.Character if Char then
    local Humanoid = Char:FindFirstChild("Humanoid")
    if Humanoid then Humanoid.Health = 0 end
   end
  end
 end
end)

while game:GetService("RunService").RenderStepped:Wait() do
 if not Self or Self.Dead then continue end
 
 local Char = game.Players.LocalPlayer.Character
 if not Char then continue end
 
 local Coin, CoinD = nil, math.huge
 for _, C in pairs(game:GetService("CollectionService"):GetTagged("CoinVisual")) do
  if not C:GetAttribute("Collected") and not C:GetAttribute("Delete") then
   local D = game.Players.LocalPlayer:DistanceFromCharacter(C.Position)
   if D < CoinD then Coin, CoinD = C, D end
  end
 end
 
 if Coin then
  local Humanoid = Char:FindFirstChild("Humanoid")
  local Root = Char:FindFirstChild("HumanoidRootPart")
  if not (Humanoid and Root) then continue end
  
  for _, P in pairs(Char:QueryDescendants("BasePart")) do P.CanCollide = false end
  Root.AssemblyLinearVelocity = (Coin.Position - Root.Position).Unit * 25 --speed above this causes kick for Invalid Position
  Humanoid.PlatformStand = true
 end
end
