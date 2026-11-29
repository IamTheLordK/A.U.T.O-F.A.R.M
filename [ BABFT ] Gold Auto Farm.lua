while task.wait() do
 local Char = game:GetService("Players").LocalPlayer.Character or game:GetService("Players").LocalPlayer.CharacterAdded:Wait()
 local Root = Char:WaitForChild("HumanoidRootPart")

 Root.CFrame = CFrame.new(-52, 90, 1370)

 for _, v in {
  Vector3.new(-52, 90, 2140),
  Vector3.new(-52, 90, 2910),
  Vector3.new(-52, 90, 3680),
  Vector3.new(-52, 90, 4450),
  Vector3.new(-52, 90, 5220),
  Vector3.new(-52, 90, 5990),
  Vector3.new(-52, 90, 6760),
  Vector3.new(-52, 90, 7530),
  Vector3.new(-52, 90, 8500),
  Vector3.new(-56, -360, 9495)
 } do
  repeat task.wait()
   Root.AssemblyLinearVelocity = (v - Root.Position).Unit * 400
  until not Root:IsDescendantOf(workspace) or (Root.Position - v).Magnitude < 5
 end

 if Root:IsDescendantOf(workspace) then task.wait(.5) Char.Humanoid:ChangeState(15) end
 while Char:IsDescendantOf(workspace) do task.wait() end
end
