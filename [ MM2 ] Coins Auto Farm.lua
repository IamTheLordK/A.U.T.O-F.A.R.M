--// Anti idle.
game:GetService("Players").LocalPlayer.Idled:Connect(function()
 game:GetService("VirtualUser"):CaptureController()
 game:GetService("VirtualUser"):ClickButton2(Vector2.zero)
end)

--// Autofarm.
local Round = require(game:GetService("ReplicatedStorage").Modules.CurrentRoundClient)

game:GetService("ReplicatedStorage").Remotes.Gameplay.CoinCollected.OnClientEvent:Connect(function(_, v, Max)
 local Char = game:GetService("Players").LocalPlayer.Character if not Char then return end
 local Humanoid = Char:FindFirstChild("Humanoid") if not Humanoid then return end
 if v >= Max then Humanoid.Health = 0 end
end)

while task.wait() do
 local Char = game:GetService("Players").LocalPlayer.Character if not Char then continue end
 local Humanoid = Char:FindFirstChild("Humanoid") if not Humanoid then continue end
 local Root = Char:FindFirstChild("HumanoidRootPart") if not Root then continue end
 local Self = Round.PlayerData[game:GetService("Players").LocalPlayer.Name]

 local Coin, CoinD = nil, math.huge
 for _, v in game:GetService("CollectionService"):GetTagged("CoinVisual") do
  local D = (v.Position - Root.Position).Magnitude
  if not v:GetAttribute("Collected") and not v:GetAttribute("Delete") and D < CoinD then Coin, CoinD = v, D end
 end

 Humanoid.PlatformStand = Coin ~= nil and Self ~= nil and not Self.Dead
 if Humanoid.PlatformStand and CoinD > 0 then
  for _, v in Char:QueryDescendants("BasePart") do v.CanCollide = false end
  Root.AssemblyLinearVelocity = (Coin.Position - Root.Position).Unit * 25
 end
end
