local Base = "https://rbxscriptz.pages.dev/raw/Utilities/CPanel/"
local MainUrl = Base .. "Main.lua"
local InitUrl = Base .. "Init.lua"
local WsPath = "CPanel/.websocketUrl"

local Env = (type(getgenv) == "function" and getgenv()) or shared or _G

local ACCESS_TIMEOUT = 3

local function FailBoot(message)
	warn("[CPanel] " .. message)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "CPanel",
			Text = message,
			Duration = 6,
		})
	end)
end

local function ValidWs(url)
	return type(url) == "string" and url:match("^wss?://") ~= nil
end

local function ResolveUrl()
	local Seeded

	pcall(function()
		Seeded = Env.CPanelWebsocket
		Env.CPanelWebsocket = nil
	end)

	if ValidWs(Seeded) then
		if type(writefile) == "function" then
			pcall(writefile, WsPath, Seeded)
		end
	end

	if type(readfile) == "function" then
		local Ok, Url = pcall(readfile, WsPath)

		if Ok then
			Url = tostring(Url):match("^%s*(.-)%s*$")
			if ValidWs(Url) then
				return Url
			end
		end
	end
end

local function ReadDevToken()
	local token = nil
	pcall(function()
		token = Env.CPanelDevToken
	end)
	if type(token) == "string" then
		token = token:match("^%s*(.-)%s*$")
		if token ~= "" then
			return token
		end
	end
	return nil
end

-- Asks the websocket whether this UserId is listed in access.json.
-- Returns true / false, or nil when it cannot be determined (server down,
-- executor has no WebSocket API, ...). It never sends a register, so a probe
-- creates no session and stays invisible to the developer dashboard.
local function ProbeListedDeveloper(url)
	if not ValidWs(url) then
		return nil
	end

	local connect = nil
	if type(WebSocket) == "table" and type(WebSocket.connect) == "function" then
		connect = WebSocket.connect
	elseif type(syn) == "table" and type(syn.websocket) == "function" then
		connect = syn.websocket
	end
	if not connect then
		return nil
	end

	local okPlayers, Players = pcall(function()
		return game:GetService("Players")
	end)
	local LocalPlayer = okPlayers and Players and Players.LocalPlayer
	if not LocalPlayer then
		return nil
	end
	local userId = LocalPlayer.UserId
	if type(userId) ~= "number" or userId <= 0 then
		return nil
	end

	local okHttp, HttpService = pcall(function()
		return game:GetService("HttpService")
	end)
	if not okHttp or not HttpService then
		return nil
	end

	local okConnect, socket = pcall(connect, url)
	if not okConnect or not socket then
		return nil
	end

	local answered = false
	local listed = nil

	pcall(function()
		socket.OnMessage:Connect(function(text)
			if answered then
				return
			end
			local okDecode, message = pcall(function()
				return HttpService:JSONDecode(text)
			end)
			if not okDecode or type(message) ~= "table" then
				return
			end
			if message.type == "access_check" and tonumber(message.userId) == userId then
				answered = true
				listed = (message.listed == true)
			end
		end)
	end)

	local okSend = pcall(function()
		socket:Send(HttpService:JSONEncode({
			type = "access_check",
			userId = userId,
		}))
	end)
	if not okSend then
		pcall(function()
			socket:Close()
		end)
		return nil
	end

	local deadline = os.clock() + ACCESS_TIMEOUT
	while not answered and os.clock() < deadline do
		task.wait(0.05)
	end

	pcall(function()
		socket:Close()
	end)

	if not answered then
		return nil
	end
	return listed
end

local Url = ResolveUrl()

if not ValidWs(Url) then
	FailBoot("no websocket url found in " .. WsPath .. " — nothing to load, not queueing on teleport.")
	return
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Listed = ProbeListedDeveloper(Url)

-- Hand the answer to Main.lua so it does not have to probe a second time.
pcall(function()
	Env.CPanelAccess = { listed = Listed, at = os.time() }
end)

if Listed == true then
	if not ReadDevToken() then
		FailBoot("this account is listed in access.json but no developer token is set — set getgenv().CPanelDevToken before loading. Refusing to run as a participant.")
		return
	end
	-- listed developers are never auto queued on teleport
else
	if type(queue_on_teleport) == "function" then
		pcall(queue_on_teleport, 'loadstring(game:HttpGet("' .. InitUrl .. '"))()')
	else
		warn("[CPanel] queue_on_teleport is unavailable")
	end
end

local Ok, Chunk = pcall(function()
	return loadstring(game:HttpGet(MainUrl))
end)

if not Ok then
	warn("[CPanel] could not download Main.lua: " .. tostring(Chunk))
	return
end

if type(Chunk) ~= "function" then
	warn("[CPanel] Main.lua did not compile into a runnable chunk")
	return
end

Chunk()
