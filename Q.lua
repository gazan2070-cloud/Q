local part = script.Parent

part.Touched:Connect(function(hit)
	local character = hit.Parent
	local humanoid = character:FindFirstChild("Humanoid")
	
	if humanoid then
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		
		if rootPart then
			-- Проверяем наличие RootAttachment
			local rootAttachment = rootPart:FindFirstChild("RootAttachment")
			if not rootAttachment then
				rootAttachment = Instance.new("Attachment")
				rootAttachment.Name = "RootAttachment"
				rootAttachment.Parent = rootPart
			end
			
			-- Создаем объект LinearVelocity
			local linearVel = Instance.new("LinearVelocity")
			linearVel.Attachment0 = rootAttachment
			linearVel.VectorVelocity = Vector3.new(0, 50, 0)
			linearVel.MaxForce = math.huge
			linearVel.Parent = rootPart
			
			-- Удаляем объект через короткое время
			task.delay(0.1, function()
				if linearVel then
					linearVel:Destroy()
				end
			end)
		end
	end
end)
