local button = script.Parent
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local isOn = false

-- Hàm tìm các bức tường có thể đi xuyên qua (gắn Tag hoặc đặt trong một Folder cố định)
-- Ví dụ này áp dụng cho một Folder chứa các bức tường tên là "SecretWalls" trong Workspace
local secretWalls = workspace:FindFirstChild("SecretWalls")

local function toggleWallClip()
	isOn = not isOn
	
	if isOn then
		-- Trạng thái ON: Đổi nút sang màu xanh lá và bật chế độ xuyên tường
		button.BackgroundColor3 = Color3.fromRGB(0, 255, 127) -- Màu xanh
		button.Text = "ON"
		
		if secretWalls then
			for _, part in pairs(secretWalls:GetChildren()) do
				if part:IsA("BasePart") then
					part.CanCollide = false -- Tắt va chạm (đi xuyên qua được)
				end
			end
		end
	else
		-- Trạng thái OFF: Đổi nút sang màu đỏ và bật lại va chạm
		button.BackgroundColor3 = Color3.fromRGB(255, 38, 38) -- Màu đỏ
		button.Text = "OFF"
		
		if secretWalls then
			for _, part in pairs(secretWalls:GetChildren()) do
				if part:IsA("BasePart") then
					part.CanCollide = true -- Bật lại va chạm (không đi xuyên được nữa)
				end
			end
		end
	end
end

-- Kích hoạt khi người chơi click chuột (PC) hoặc chạm màn hình (Mobile)
button.MouseButton1Click:Connect(toggleWallClip)
