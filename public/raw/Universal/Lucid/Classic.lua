if not game:IsLoaded() then game.Loaded:Wait() end

local Env = (type(getgenv) == "function" and getgenv()) or _G

local function GetService(Name)
    if type(Name) ~= "string" or Name == "" then
        return nil
    end

    local Success, Service = pcall(game.GetService, game, Name)

    if not Success then
        return nil
    end

    return Service
end

local Hui = gethui and gethui() or GetService("CoreGui")
local Workspace = GetService("Workspace")
local HttpService = GetService("HttpService")
local Players = GetService("Players")
local Player = Players.LocalPlayer
local UIS = GetService("UserInputService")
local StarterGui = GetService("StarterGui")
local RunService = GetService("RunService")

local LucidLoaded = false
do
	local prev = Env.__Lucid
	if prev ~= nil then
		local ok, wasLoaded = pcall(function() return prev.IsLoaded end)
		if ok and wasLoaded == true then LucidLoaded = true end
	end
	local proxy
	if type(newproxy) == "function" then
		local ok, pr = pcall(newproxy, true)
		if ok and type(pr) == "userdata" then
			local mt = getmetatable(pr)
			mt.__index = function(_, k) if k == "IsLoaded" then return LucidLoaded end return nil end
			mt.__newindex = function() end
			proxy = pr
		end
	end
	Env.__Lucid = proxy or setmetatable({}, {
		__index = function(_, k) if k == "IsLoaded" then return LucidLoaded end return nil end,
		__newindex = function() end
	})
end
if Env.__Lucid.IsLoaded then
	StarterGui:SetCore("SendNotification", {
		Title = "Lucid",
		Text = "Lucid is already running!",
		Duration = 3
	})
	return
end
LucidLoaded = true

local WriteFile = writefile or function() end
local ReadFile = readfile or function() end
local DelFile = delfile or function() end
local IsFile = isfile or function() end
local IsFolder = isfolder or function() end
local MakeFolder = makefolder or function() end
local ListFiles = listfiles or function() end
local LoadAsset = getcustomasset or getsynasset or function() end
local SetClipboard = setclipboard or function() end

local GothamBold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local GothamMed = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local Inconsolata = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)

local BG = Color3.fromRGB(28, 28, 28)
local BG2 = Color3.fromRGB(40, 40, 40)
local BG3 = Color3.fromRGB(52, 52, 52)
local ACCENT = Color3.fromRGB(0, 102, 204)
local TEXT = Color3.fromRGB(240, 240, 240)
local SUBTEXT = Color3.fromRGB(170, 170, 170)
local WHITE = Color3.fromRGB(255, 255, 255)
local BORDER = Color3.fromRGB(75, 75, 75)

local HL = {
	Keyword="#F86D7C", Number="#FFC66D", String="#A5E075",
	Comment="#7F8C98", Global="#84D6F7", Function="#F8D66D",
	Property="#D7BA7D", Nil="#569CD6", Boolean="#569CD6",
	Identifier="#E6E6E6", Operator="#D4D4D4"
}

local UI = {}
local Funcs = {}
local Assets = {
	["Lucid/Assets/Lucid_Logo.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Logo.png",
	["Lucid/Assets/Lucid_Home.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Home.png",
	["Lucid/Assets/Lucid_Controller.png"]    = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Controller.png",
	["Lucid/Assets/Lucid_Execute.png"]       = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Execute.png",
	["Lucid/Assets/Lucid_Search.png"]        = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Search.png",
	["Lucid/Assets/Lucid_LocalFile.png"]     = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/LocalFile.png",
	["Lucid/Assets/Lucid_Music.png"]         = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Music.png",
	["Lucid/Assets/Lucid_Settings.png"]      = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Settings.png",
	["Lucid/Assets/Lucid_Console.png"]       = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Console.png",
	["Lucid/Assets/Lucid_Close.png"]         = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Close.png",
	["Lucid/Assets/Lucid_Clear.png"]         = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Clear.png",
	["Lucid/Assets/Lucid_Clipboard.png"]     = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Clipboard.png",
	["Lucid/Assets/Lucid_AddFile.png"]       = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/AddFile.png",
	["Lucid/Assets/Lucid_Wifi.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Wifi.png",
	["Lucid/Assets/Lucid_Bolt.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Bolt.png",
	["Lucid/Assets/Lucid_Play.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Play.png",
	["Lucid/Assets/Lucid_Pause.png"]         = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Pause.png",
	["Lucid/Assets/Lucid_Next.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Next.png",
	["Lucid/Assets/Lucid_Previous.png"]      = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Previous.png",
	["Lucid/Assets/Lucid_Save.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Save.png",
	["Lucid/Assets/Lucid_Star.png"]          = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Star.png",
	["Lucid/Assets/Lucid_Filter.png"]        = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Filter.png",
	["Lucid/Assets/Lucid_Discord.png"]       = "https://raw.githubusercontent.com/JustSomeGuest/Scripts/Main/Universal/Lucid/Assets/Discord.png",
}
local function LCTheme()
	return {
		BG = BG, BG2 = BG2, BG3 = BG3, ACCENT = ACCENT, TEXT = TEXT,
		SUB = SUBTEXT, WHITE = WHITE, FT_B = GothamBold, FT_M = GothamMed
	}
end

local LCBackup, LCInit = {}, {}

do
	local FS = {}
	FS.write = (type(writefile) == "function") and writefile or nil
	FS.read = (type(readfile) == "function") and readfile or nil
	FS.del = (type(delfile) == "function") and delfile or nil
	FS.isdir = (type(isfolder) == "function") and isfolder or nil
	FS.isfile = (type(isfile) == "function") and isfile or nil
	FS.mk = (type(makefolder) == "function") and makefolder or nil
	FS.ls = (type(listfiles) == "function") and listfiles or nil
	FS.rmdir = (type(delfolder) == "function") and delfolder or nil

	local FS_OK = FS.write and FS.read and FS.isfile and FS.isdir and FS.mk and FS.ls
	local REQ = (syn and syn.request) or request or http_request
	local HTTP_OK = (type(REQ) == "function")
	local JSON_OK = (HttpService ~= nil)

	local function Log(msg) print("[Lucid] " .. tostring(msg)) end
	local function Warn(msg) warn("[Lucid] " .. tostring(msg)) end

	local function Now()
		local ok, t = pcall(function() return os.time() end)
		if ok and type(t) == "number" then return t end
		local ok2, t2 = pcall(function() return math.floor(tick()) end)
		if ok2 and type(t2) == "number" then return t2 end
		return 0
	end

	local function Norm(p) return (tostring(p):gsub("\\", "/")) end
	local function ParentDir(p) return Norm(p):match("^(.*)/[^/]+$") end
	local function BaseName(p) return Norm(p):match("([^/]+)$") or Norm(p) end

	local function FRead(p)
		if not FS.read then return nil end
		local ok, r = pcall(FS.read, p)
		return (ok and type(r) == "string") and r or nil
	end

	local function FExists(p)
		if not FS.isfile then return false end
		local ok, r = pcall(FS.isfile, p)
		return ok and r == true or false
	end

	local function FIsDir(p)
		if not FS.isdir then return false end
		local ok, r = pcall(FS.isdir, p)
		return ok and r == true or false
	end

	local function FWrite(p, c)
		if not FS.write or type(c) ~= "string" then return false end
		local ok = pcall(FS.write, p, c)
		if not ok then return false end
		if FS.isfile then return FExists(p) end
		return true
	end

	local function FDelete(p)
		if not FS.del then return false end
		local ok = pcall(FS.del, p)
		return ok == true
	end

	local function EnsureDir(path)
		path = Norm(path)
		if path == "" or not FS.mk then return false end
		if FIsDir(path) then return true end
		local parent = ParentDir(path)
		if parent and parent ~= "" and not FIsDir(parent) then
			if not EnsureDir(parent) then return false end
		end
		local ok = pcall(FS.mk, path)
		return ok and (FIsDir(path) or not FS.isdir)
	end

	local function Walk(dir, out, depth, seen)
		if depth > 8 or not FS.ls then return end
		local ok, entries = pcall(FS.ls, dir)
		if not ok or type(entries) ~= "table" then return end
		for _, e in ipairs(entries) do
			if type(e) == "string" and e ~= "" and not seen[e] then
				seen[e] = true
				local n = Norm(e)
				if FIsDir(n) then
					Walk(n, out, depth + 1, seen)
				else
					out[#out + 1] = n
				end
			end
		end
	end

	local function IsExcluded(p)
		p = Norm(p)
		if p == "Lucid/Cache" then return true end
		if p:find("/Cache/", 1, true) then return true end
		local b = BaseName(p)
		if b == ".LCDB" then return true end
		if b:find("%.tmp$") or b:find("%.temp$") or b:find("%.part$") then return true end
		if b:find("%.crdownload$") or b:find("%.download$") or b:find("%.partial$") then return true end
		return false
	end

	local BIG = 65536
	local function HashStr(s)
		local n = #s
		local h = (5381 + n) % 4294967296
		if n <= BIG then
			for i = 1, n do h = (h * 33 + s:byte(i)) % 4294967296 end
		else
			for i = 1, 16384 do h = (h * 33 + s:byte(i)) % 4294967296 end
			for i = n - 16383, n do
				if i > 0 then h = (h * 33 + s:byte(i)) % 4294967296 end
			end
		end
		return h
	end

	local LCDB_VERSION = 1
	local MARKER = ".LCDB"
	local POINTER = ".lcdb_ref"
	local ROOT_SCAN_DONE, ACTIVE, SYNCING, RECOVERING = false, false, false, false
	local Dir, Mark, MarkDirty = nil, nil, false
	local FailAt, RestoredAt = {}, {}
	local LastNotice, RestoresThisSession = 0, 0
	local Pending, PendingScheduled = {}, false

	local function NewId()
		local ok, g = pcall(function() return HttpService:GenerateGUID(false) end)
		if ok and type(g) == "string" and g ~= "" then return g end
		return tostring(Now()) .. "_" .. tostring(math.random(100000, 999999))
	end

	local function NewMarker()
		return {
			Format = "LCDB", Version = LCDB_VERSION, Id = NewId(),
			App = "Lucid", Created = Now(), Updated = Now(), Files = {}
		}
	end

	local function ReadMarker(dir)
		local raw = FRead(dir .. "/" .. MARKER)
		if not raw or raw == "" then return nil, "marker file missing" end
		if not JSON_OK then return nil, "JSON unavailable" end
		local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if not ok or type(data) ~= "table" then return nil, "marker is corrupt" end
		if data.Format ~= "LCDB" then return nil, "marker is not a Lucid backup marker" end
		if type(data.Version) ~= "number" or data.Version > LCDB_VERSION then
			return nil, "unsupported marker version"
		end
		if type(data.Id) ~= "string" or data.Id == "" then return nil, "marker has no id" end
		if type(data.Files) ~= "table" then return nil, "marker has no manifest" end
		return data
	end

	local function WriteMarker(dir, m)
		if not JSON_OK or type(m) ~= "table" then return false end
		m.Updated = Now()
		local count = 0
		for _ in pairs(m.Files) do count = count + 1 end
		m.Count = count
		local ok, raw = pcall(function() return HttpService:JSONEncode(m) end)
		if not ok or type(raw) ~= "string" then return false end
		return FWrite(dir .. "/" .. MARKER, raw)
	end

	local function FlushMarker()
		if not ACTIVE or not MarkDirty or not Dir then return end
		if WriteMarker(Dir, Mark) then MarkDirty = false end
	end

	local function RepairMarker(dir)
		if not JSON_OK then return nil, "cannot rebuild marker (no JSON)" end
		local rebuilt = NewMarker()
		local files = {}
		Walk(dir .. "/Lucid", files, 1, {})
		for _, f in ipairs(files) do
			local rel = f:sub(#dir + 2)
			local content = FRead(f)
			if content then
				rebuilt.Files[rel] = { s = #content, h = HashStr(content), t = Now(), d = 0 }
			end
		end
		if not WriteMarker(dir, rebuilt) then return nil, "could not rewrite marker" end
		Warn("Rebuilt damaged backup marker in " .. dir .. " (" .. tostring(#files) .. " file(s))")
		return rebuilt
	end

	local function TryAdopt(dir, trusted)
		dir = Norm(dir):gsub("/+$", "")
		if dir == "" or dir:find("/", 1, true) or not FIsDir(dir) then return nil, nil end
		local m, err = ReadMarker(dir)
		if m then return dir, m end
		local hasMarkerFile = FExists(dir .. "/" .. MARKER)
		if hasMarkerFile or trusted then
			if FIsDir(dir .. "/Lucid") then
				local rebuilt = RepairMarker(dir)
				if rebuilt then return dir, rebuilt end
			end
		end
		return nil, err
	end

	local function RootEntries()
		if not FS.ls then return nil end
		local out, seen, anyOk = {}, {}, false
		for _, base in ipairs({ "", ".", "./" }) do
			local ok, entries = pcall(FS.ls, base)
			if ok and type(entries) == "table" then
				anyOk = true
				for _, e in ipairs(entries) do
					if type(e) == "string" then
						local n = Norm(e):gsub("^%./", ""):gsub("/+$", "")
						local top = n:match("^([^/]+)$")
						if top and top ~= "" and not seen[top] then
							seen[top] = true
							out[#out + 1] = top
						end
					end
				end
			end
		end
		return anyOk and out or nil
	end

	local function Discover()
		local ptr = FRead(POINTER)
		if type(ptr) == "string" and ptr ~= "" then
			local d, m = TryAdopt(ptr, true)
			if d then return d, m end
		end
		local entries = RootEntries()
		if entries then
			table.sort(entries)
			for _, name in ipairs(entries) do
				if FIsDir(name) and FExists(name .. "/" .. MARKER) then
					local d, m = TryAdopt(name, false)
					if d then return d, m end
				end
			end
		end
		return nil, (entries and "no backup folder found" or "workspace root cannot be listed")
	end

	local NAME_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"

	local function GenName()
		local out = table.create and table.create(32) or {}
		for i = 1, 32 do
			local r = math.random(1, 62)
			out[i] = NAME_CHARS:sub(r, r)
		end
		return "." .. table.concat(out)
	end

	local function Notice(text)
		Log("Backup: " .. text)
		local now = Now()
		if now - LastNotice < 300 then return end
		LastNotice = now
		pcall(function()
			StarterGui:SetCore("SendNotification", {
				Title = "Lucid Backup", Text = text, Duration = 5
			})
		end)
	end

	local function Issue(path, why)
		if not Mark._Issues then Mark._Issues = {} end
		local list = Mark._Issues
		if #list < 25 then list[#list + 1] = BaseName(path) .. ": " .. why end
		Warn("Backup issue - " .. path .. " (" .. why .. ")")
	end

	local function SyncPath(p, force)
		if not ACTIVE or not Dir or IsExcluded(p) then return end
		p = Norm(p)
		local content = FRead(p)
		if type(content) ~= "string" then return end
		local size = #content
		local bp = Dir .. "/" .. p
		local e = Mark.Files[p]
		local isBig = size > BIG
		if e and (not e.d or e.d == 0) and not force then
			if FExists(bp) then
				if not isBig then
					if e.s == size and e.h == HashStr(content) then return end
				else
					return
				end
			end
		end
		local parent = ParentDir(bp)
		if parent and not EnsureDir(parent) then
			Issue(p, "cannot create backup folder")
			return
		end
		if FWrite(bp, content) then
			Mark.Files[p] = { s = size, h = HashStr(content), t = Now(), d = 0 }
			MarkDirty = true
		else
			Issue(p, "backup copy failed")
		end
	end

	local function Recover()
		if not ACTIVE or not Dir or RECOVERING then return false end
		RECOVERING = true
		local now = Now()
		local restored, failures = 0, 0
		if not FIsDir("Lucid") then EnsureDir("Lucid") end
		local list = {}
		for p, e in pairs(Mark.Files) do
			if not e.d or e.d == 0 then list[#list + 1] = p end
		end
		table.sort(list)
		for i, p in ipairs(list) do
			if i % 15 == 0 then task.wait() end
			if not (FailAt[p] and now - FailAt[p] < 600)
				and not (RestoredAt[p] and now - RestoredAt[p] < 60)
				and not FExists(p) then
				local e = Mark.Files[p]
				local bp = Dir .. "/" .. p
				local content = FRead(bp)
				if type(content) ~= "string" then
					FailAt[p] = now
					if FExists(bp) then
						failures = failures + 1
						Issue(p, "not present in backup")
					else
						if Mark._Issues then Mark._Issues[p] = nil end
						if e and (not e.d or e.d == 0) then e.d = now; MarkDirty = true end
					end
				elseif e.s and #content ~= e.s then
					failures = failures + 1
					FailAt[p] = now
					Issue(p, "backup copy incomplete")
				else
					local parent = ParentDir(p)
					local okDir = (not parent) or EnsureDir(parent)
					local ok = okDir and FWrite(p, content)
					if ok and FExists(p) then
						restored = restored + 1
						RestoredAt[p] = now
						RestoresThisSession = RestoresThisSession + 1
						Log("Recovered " .. p)
					else
						failures = failures + 1
						FailAt[p] = now
						Issue(p, "could not write recovered file")
					end
				end
			end
		end
		RECOVERING = false
		if restored > 0 or failures > 0 then
			local msg = "Recovered " .. restored .. " missing file(s)"
			if failures > 0 then msg = msg .. ", " .. failures .. " could not be recovered" end
			Notice(msg .. ".")
		end
		FlushMarker()
		return failures == 0
	end

	local function SyncFull(reason)
		if not ACTIVE or not Dir or SYNCING then return false end
		SYNCING = true
		local changed = false
		local files = {}
		Walk("Lucid", files, 1, {})
		for _, p in ipairs(files) do
			if not IsExcluded(p) then SyncPath(p) end
		end
		local now = Now()
		for p, e in pairs(Mark.Files) do
			if e.d and e.d > 0 then
				local bp = Dir .. "/" .. p
				if FExists(bp) and FDelete(bp) then changed = true end
				if e.d < now - 2592000 then Mark.Files[p] = nil; changed = true end
			end
		end
		if MarkDirty or changed then
			MarkDirty = false
			if WriteMarker(Dir, Mark) then changed = true else MarkDirty = true end
		end
		SYNCING = false
		return true
	end

	local function ProcessPending()
		local batch = {}
		for p, mode in pairs(Pending) do batch[#batch + 1] = { p, mode } end
		Pending = {}
		PendingScheduled = false
		if not ACTIVE then return end
		table.sort(batch, function(a, b) return a[1] < b[1] end)
		local now = Now()
		for i, item in ipairs(batch) do
			local p, mode = Norm(item[1]), item[2]
			if mode == "del" then
				Mark.Files[p] = { s = 0, h = 0, t = now, d = now }
				MarkDirty = true
				local bp = Dir .. "/" .. p
				if FExists(bp) then FDelete(bp) end
			else
				SyncPath(p)
			end
			if i % 20 == 0 then task.wait() end
		end
		FlushMarker()
	end

	function LCBackup.Touch(path)
		if not ACTIVE or type(path) ~= "string" or IsExcluded(path) then return end
		Pending[path] = "sync"
		if not PendingScheduled then
			PendingScheduled = true
			task.delay(2, ProcessPending)
		end
	end

	function LCBackup.Remove(path)
		if not ACTIVE or type(path) ~= "string" or IsExcluded(path) then return end
		Pending[path] = "del"
		if not PendingScheduled then
			PendingScheduled = true
			task.delay(2, ProcessPending)
		end
	end

	function LCBackup.Status()
		return {
			active = ACTIVE, dir = Dir,
			files = (Mark and Mark.Count) or 0,
			lastReport = (Mark and Mark._Issues) or {},
			restored = RestoresThisSession,
		}
	end

	local RECOVERY_EVERY, SYNC_EVERY = 60, 5
	local function Monitor()
		local ticks = 0
		while ACTIVE do
			task.wait(RECOVERY_EVERY)
			if not ACTIVE then break end
			ticks = ticks + 1
			pcall(Recover)
			if ticks % SYNC_EVERY == 0 then pcall(SyncFull, "periodic") end
			pcall(FlushMarker)
		end
	end

	function LCBackup.Start()
		if not FS_OK or not JSON_OK or ACTIVE then return ACTIVE end
		pcall(function()
			local base = (os and os.time and os.time()) or math.floor(tick())
			local frac = math.floor(((tick and tick() or 0) % 1) * 1000000)
			math.randomseed(base * 1000 + frac)
		end)
		local dir, data = Discover()
		local created = false
		if not dir then
			local name = GenName()
			if not EnsureDir(name) then
				Warn("Backup disabled: cannot create backup folder (" .. tostring(name) .. ")")
				return false
			end
			dir, data, created = name, NewMarker(), true
			WriteMarker(dir, data)
			if not RootEntries() then FWrite(POINTER, dir) end
			Log("Created backup folder " .. dir)
		end
		Dir, Mark, ACTIVE = dir, data, true
		if not Mark.Files then Mark.Files = {} end
		local ptrNow = FRead(POINTER)
		if type(ptrNow) ~= "string" or Norm(ptrNow) ~= dir then FWrite(POINTER, dir) end
		if created then Log("Backup ready at " .. dir) end
		pcall(Recover)
		pcall(SyncFull, "start")
		task.spawn(function() pcall(Monitor) end)
		return true
	end

	local LOGO_PATH = "Lucid/Assets/Lucid_Logo.png"
	local DL = {}
	local ValidCache = {}

	local function MagicOK(path, body)
		if type(body) ~= "string" or #body < 64 then return false end
		local ext = tostring(path):match("%.([^%.]+)$")
		ext = ext and ext:lower() or ""
		if ext == "png" then
			return body:sub(1, 8) == string.char(137, 80, 78, 71, 13, 10, 26, 10)
		elseif ext == "jpg" or ext == "jpeg" then
			return body:sub(1, 2) == string.char(255, 216)
		elseif ext == "gif" then
			return body:sub(1, 3) == "GIF"
		elseif ext == "webp" then
			return body:sub(1, 4) == "RIFF"
		end
		return #body > 0
	end

	function LCInit.Valid(path)
		if type(path) ~= "string" then return false end
		if not FExists(path) then ValidCache[path] = nil return false end
		if ValidCache[path] then return true end
		local content = FRead(path)
		if not content or not MagicOK(path, content) then
			FDelete(path)
			return false
		end
		ValidCache[path] = true
		return true
	end

	function LCInit.InFlight(path)
		return DL[path] == true
	end

	local function FetchBody(url)
		if not HTTP_OK then return nil end
		local ok, res = pcall(function() return REQ({ Url = url, Method = "GET" }) end)
		if not ok or type(res) ~= "table" then return nil end
		local code = tonumber(res.StatusCode)
		if code and code >= 400 then return nil end
		if type(res.Body) ~= "string" or res.Body == "" then return nil end
		return res.Body
	end

	local function DownloadOne(path, attempts)
		if LCInit.Valid(path) then return true end
		local url = Assets[path]
		if not url or not HTTP_OK or DL[path] then return LCInit.Valid(path) end
		attempts = attempts or 2
		DL[path] = true
		local ok = false
		for i = 1, attempts do
			local body = FetchBody(url)
			if body and MagicOK(path, body) and FWrite(path, body) then
				local back = FRead(path)
				if back and #back == #body and MagicOK(path, back) then
					ValidCache[path] = true
					ok = true
					break
				end
			end
			FDelete(path)
			if i < attempts then task.wait(0.4) end
		end
		DL[path] = nil
		if ok then LCBackup.Touch(path) end
		return ok
	end

	local function NewSignal()
		local ev = Instance.new("BindableEvent")
		local queued = nil
		local s = {}
		function s:Wait()
			if queued ~= nil then
				local v = queued
				queued = nil
				return v
			end
			return ev.Event:Wait()
		end
		function s:Fire(a)
			if queued == nil then queued = a end
			pcall(function() ev:Fire(a) end)
		end
		function s:Destroy() pcall(function() ev:Destroy() end) end
		return s
	end

	local function BuildScreen()
		local th = LCTheme()
		local ts = GetService("TweenService")
		local g = Instance.new("ScreenGui")
		g.Name = "LucidLoading"
		g.IgnoreGuiInset = true
		g.DisplayOrder = 2147483647
		g.ResetOnSpawn = false
		g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		g.Parent = Hui

		local H_BASE, H_BUTTONS = 150, 196

		local panel = Instance.new("Frame")
		panel.Name = "Panel"
		panel.AnchorPoint = Vector2.new(0.5, 0.5)
		panel.Position = UDim2.new(0.5, 0, 0.5, 0)
		panel.Size = UDim2.new(0, 300, 0, H_BASE)
		panel.BackgroundColor3 = th.BG2
		panel.BackgroundTransparency = 0.06
		panel.BorderSizePixel = 0
		panel.Parent = g
		local pc = Instance.new("UICorner")
		pc.CornerRadius = UDim.new(0, 14)
		pc.Parent = panel
		local ps = Instance.new("UIStroke")
		ps.Color = th.BG3
		ps.Thickness = 1
		ps.Transparency = 0.35
		ps.Parent = panel

		local header = Instance.new("Frame")
		header.Name = "Header"
		header.AutomaticSize = Enum.AutomaticSize.X
		header.AnchorPoint = Vector2.new(0.5, 0)
		header.Position = UDim2.new(0.5, 0, 0, 16)
		header.Size = UDim2.new(0, 0, 0, 30)
		header.BackgroundTransparency = 1
		header.Parent = panel
		local hl = Instance.new("UIListLayout")
		hl.FillDirection = Enum.FillDirection.Horizontal
		hl.VerticalAlignment = Enum.VerticalAlignment.Center
		hl.Padding = UDim.new(0, 10)
		hl.SortOrder = Enum.SortOrder.LayoutOrder
		hl.Parent = header

		local logoImg = Instance.new("ImageLabel")
		logoImg.Name = "Logo"
		logoImg.LayoutOrder = 1
		logoImg.Size = UDim2.new(0, 28, 0, 28)
		logoImg.BackgroundTransparency = 1
		logoImg.ImageColor3 = th.WHITE
		logoImg.Parent = header

		local logoFallback = Instance.new("TextLabel")
		logoFallback.Name = "LogoFallback"
		logoFallback.LayoutOrder = 1
		logoFallback.Size = UDim2.new(0, 28, 0, 28)
		logoFallback.BackgroundColor3 = th.ACCENT
		logoFallback.BorderSizePixel = 0
		logoFallback.FontFace = th.FT_B
		logoFallback.TextSize = 15
		logoFallback.TextColor3 = th.WHITE
		logoFallback.Text = "L"
		logoFallback.Parent = header
		local fcm = Instance.new("UICorner")
		fcm.CornerRadius = UDim.new(0, 8)
		fcm.Parent = logoFallback

		local title = Instance.new("TextLabel")
		title.Name = "Title"
		title.LayoutOrder = 2
		title.AutomaticSize = Enum.AutomaticSize.X
		title.Size = UDim2.new(0, 0, 0, 30)
		title.BackgroundTransparency = 1
		title.FontFace = th.FT_B
		title.TextSize = 17
		title.TextColor3 = th.TEXT
		title.Text = "Lucid"
		title.Parent = header

		local spin = Instance.new("Frame")
		spin.Name = "Spinner"
		spin.AnchorPoint = Vector2.new(0.5, 0)
		spin.Position = UDim2.new(0.5, 0, 0, 62)
		spin.Size = UDim2.new(0, 36, 0, 36)
		spin.BackgroundTransparency = 1
		spin.Parent = panel
		local DOTS = 10
		for i = 1, DOTS do
			local ang = (i - 1) / DOTS * math.pi * 2
			local d = Instance.new("Frame")
			d.Size = UDim2.new(0, 6, 0, 6)
			d.AnchorPoint = Vector2.new(0.5, 0.5)
			d.Position = UDim2.new(0.5, math.cos(ang) * 14, 0.5, math.sin(ang) * 14)
			d.BackgroundColor3 = th.ACCENT
			d.BorderSizePixel = 0
			d.BackgroundTransparency = 0.12 + 0.85 * ((i - 1) / DOTS)
			local c = Instance.new("UICorner")
			c.CornerRadius = UDim.new(1, 0)
			c.Parent = d
			d.Parent = spin
		end
		local spinConn = RunService.Heartbeat:Connect(function(dt)
			spin.Rotation = (spin.Rotation + dt * 120) % 360
		end)

		local barBg = Instance.new("Frame")
		barBg.Name = "Bar"
		barBg.AnchorPoint = Vector2.new(0.5, 0)
		barBg.Position = UDim2.new(0.5, 0, 0, 112)
		barBg.Size = UDim2.new(0, 244, 0, 4)
		barBg.BackgroundColor3 = th.BG3
		barBg.BackgroundTransparency = 0.25
		barBg.BorderSizePixel = 0
		barBg.Parent = panel
		local bc = Instance.new("UICorner")
		bc.CornerRadius = UDim.new(1, 0)
		bc.Parent = barBg

		local fill = Instance.new("Frame")
		fill.Name = "Fill"
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = th.ACCENT
		fill.BorderSizePixel = 0
		fill.Parent = barBg
		local fcn = Instance.new("UICorner")
		fcn.CornerRadius = UDim.new(1, 0)
		fcn.Parent = fill

		local status = Instance.new("TextLabel")
		status.Name = "Status"
		status.Position = UDim2.new(0, 28, 0, 126)
		status.Size = UDim2.new(1, -112, 0, 16)
		status.BackgroundTransparency = 1
		status.FontFace = th.FT_M
		status.TextSize = 11
		status.TextColor3 = th.SUB
		status.TextXAlignment = Enum.TextXAlignment.Left
		status.Text = "Preparing Lucid..."
		status.Parent = panel

		local pct = Instance.new("TextLabel")
		pct.Name = "Percent"
		pct.AnchorPoint = Vector2.new(1, 0)
		pct.Position = UDim2.new(1, -28, 0, 126)
		pct.Size = UDim2.new(0, 48, 0, 16)
		pct.BackgroundTransparency = 1
		pct.FontFace = th.FT_M
		pct.TextSize = 11
		pct.TextColor3 = th.SUB
		pct.TextTransparency = 0.25
		pct.TextXAlignment = Enum.TextXAlignment.Right
		pct.Text = ""
		pct.Visible = false
		pct.Parent = panel

		local btnRow = Instance.new("Frame")
		btnRow.Name = "Buttons"
		btnRow.AnchorPoint = Vector2.new(0.5, 0)
		btnRow.Position = UDim2.new(0.5, 0, 0, 150)
		btnRow.Size = UDim2.new(1, -40, 0, 30)
		btnRow.BackgroundTransparency = 1
		btnRow.Visible = false
		btnRow.Parent = panel
		local layout = Instance.new("UIListLayout")
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout.VerticalAlignment = Enum.VerticalAlignment.Center
		layout.Padding = UDim.new(0, 8)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Parent = btnRow

		local function setHeight(h)
			local target = UDim2.new(0, 300, 0, h)
			local ok = false
			if ts then
				ok = pcall(function()
					ts:Create(panel, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Size = target }):Play()
				end)
			end
			if not ok then panel.Size = target end
		end

		local closed = false
		local scr = {}

		function scr.SetLogo(hasLogo)
			local asset = nil
			if hasLogo and type(LoadAsset) == "function" then
				local ok, res = pcall(LoadAsset, LOGO_PATH)
				if ok and type(res) == "string" and res ~= "" then asset = res end
			end
			logoImg.Image = asset or ""
			logoImg.Visible = asset ~= nil
			logoFallback.Visible = asset == nil
		end

		function scr.SetStatus(text)
			status.Text = tostring(text)
			pct.Visible = false
		end

		function scr.SetProgress(done, total)
			if type(total) ~= "number" or total <= 0 then
				pct.Visible = false
				return
			end
			local ratio = math.max(0, math.min(1, done / total))
			local target = UDim2.new(ratio, 0, 1, 0)
			local ok = false
			if ts then
				ok = pcall(function()
					ts:Create(fill, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Size = target }):Play()
				end)
			end
			if not ok then fill.Size = target end
			status.Text = "Downloading assets..."
			pct.Text = string.format("%d%%", math.floor(ratio * 100 + 0.5))
			pct.Visible = true
		end

		function scr.ShowButtons(list)
			for _, child in ipairs(btnRow:GetChildren()) do
				if child:IsA("TextButton") then child:Destroy() end
			end
			for i, spec in ipairs(list) do
				local b = Instance.new("TextButton")
				b.Size = UDim2.new(0, 110, 0, 28)
				b.BackgroundColor3 = spec.Primary and th.ACCENT or th.BG3
				b.BorderSizePixel = 0
				b.AutoButtonColor = true
				b.FontFace = th.FT_M
				b.TextSize = 12
				b.TextColor3 = spec.Primary and th.WHITE or th.TEXT
				b.Text = spec.Text
				b.LayoutOrder = i
				local c = Instance.new("UICorner")
				c.CornerRadius = UDim.new(0, 7)
				c.Parent = b
				b.Parent = btnRow
				b.MouseButton1Click:Connect(function()
					pcall(spec.OnClick)
				end)
			end
			btnRow.Visible = true
			setHeight(H_BUTTONS)
		end

		function scr.HideButtons()
			btnRow.Visible = false
			setHeight(H_BASE)
		end

		function scr.Close()
			if closed then return end
			closed = true
			pcall(function() spinConn:Disconnect() end)
			if ts then
				pcall(function()
					local info = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					for _, obj in ipairs(g:GetDescendants()) do
						if obj:IsA("UIStroke") then
							ts:Create(obj, info, { Transparency = 1 }):Play()
						elseif obj:IsA("GuiObject") then
							ts:Create(obj, info, { BackgroundTransparency = 1 }):Play()
						elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
							ts:Create(obj, info, { TextTransparency = 1 }):Play()
						elseif obj:IsA("ImageLabel") then
							ts:Create(obj, info, { ImageTransparency = 1 }):Play()
						end
					end
				end)
			end
			task.delay(0.3, function()
				pcall(function() g:Destroy() end)
			end)
		end

		return scr
	end

	function LCInit.Run()
		if not FS_OK then return false end
		EnsureDir("Lucid/Assets")
		local list = {}
		for path in pairs(Assets) do
			if not LCInit.Valid(path) then list[#list + 1] = path end
		end
		if #list == 0 then return true end
		table.sort(list)

		local logoReady = LCInit.Valid(LOGO_PATH) or DownloadOne(LOGO_PATH, 2)
		local scr = BuildScreen()
		scr.SetLogo(logoReady)
		if not logoReady then
			scr.SetStatus("Couldn't download the Lucid logo.")
			local sig = NewSignal()
			scr.ShowButtons({
				{ Text = "Retry", Primary = true, OnClick = function()
					task.spawn(function()
						if DownloadOne(LOGO_PATH, 3) then
							scr.SetLogo(true)
							sig:Fire("ok")
						else
							scr.SetStatus("Still couldn't download the logo.")
						end
					end)
				end },
				{ Text = "Continue", Primary = false, OnClick = function()
					sig:Fire("continue")
				end },
			})
			local res = sig:Wait()
			sig:Destroy()
			scr.HideButtons()
			logoReady = res == "ok"
			scr.SetLogo(logoReady)
		end

		local remaining = {}
		for _, p in ipairs(list) do
			if p ~= LOGO_PATH and not LCInit.Valid(p) then remaining[#remaining + 1] = p end
		end
		local pass, userStops = 0, 0
		while #remaining > 0 and userStops < 1 do
			pass = pass + 1
			scr.SetProgress(0, #remaining)
			local done = NewSignal()
			local finished = false
			task.spawn(function()
				local failed = {}
				for i, p in ipairs(remaining) do
					if not DownloadOne(p, 2) then failed[#failed + 1] = p end
					scr.SetProgress(i, #remaining)
					task.wait()
				end
				finished = true
				done:Fire(failed)
			end)
			task.delay(90, function()
				if not finished then done:Fire({ "timeout" }) end
			end)
			local failed = done:Wait()
			done:Destroy()
			remaining = {}
			for _, p in ipairs(list) do
				if p ~= LOGO_PATH and not LCInit.Valid(p) then remaining[#remaining + 1] = p end
			end
			if #remaining == 0 then break end
			if failed[1] == "timeout" then
				scr.SetStatus("Asset download timed out.")
			else
				scr.SetStatus(tostring(#remaining) .. " asset(s) couldn't be downloaded.")
			end
			local sig = NewSignal()
			local continued = false
			scr.ShowButtons({
				{ Text = "Retry", Primary = true, OnClick = function()
					if not continued then sig:Fire("retry") end
				end },
				{ Text = "Continue", Primary = false, OnClick = function()
					if not continued then sig:Fire("continue") end
				end },
			})
			task.delay(8, function()
				if not continued then sig:Fire("continue") end
			end)
			local choice = sig:Wait()
			continued = true
			sig:Destroy()
			scr.HideButtons()
			if choice ~= "retry" then
				userStops = userStops + 1
				Warn("Continuing with " .. tostring(#remaining) .. " asset(s) missing")
			end
		end

		scr.Close()
		return true
	end
end

local Settings = {
	ThemePreset = "Default Classic",
	AccentColor = Color3.fromRGB(0, 102, 204),
	BGColor = Color3.fromRGB(28, 28, 28),
	BG2Color = Color3.fromRGB(40, 40, 40),
}

local ExeTabs, ExeActiveTab = {}, nil
local currentPage, totalPages, currentQuery = 1, 1, ""
local MusicSound, MusicFiles, MusicIndex, MusicPlaying, MusicSliderDragging = nil, {}, 1, false, false

local Keywords = {"local","function","if","then","else","elseif","end","for","while","repeat","until","do","return","break","continue","in","not","and","or","nil","true","false","type","typeof","export"}
local Globals = {"game","workspace","script","Instance","Enum","Color3","Vector2","Vector3","UDim","UDim2","CFrame","math","string","table","task","coroutine","os","utf8","ipairs","pairs","next","pcall","xpcall","tonumber","tostring","warn","print","require","select","rawequal","rawget","rawset","type","unpack","assert","error","getfenv","setfenv","getmetatable","setmetatable","loadstring","load","BrickColor","NumberSequence","ColorSequence","NumberRange","Random","Rect","Region3","TweenService","RunService","Players","ReplicatedStorage","UserInputService","HttpService","StarterGui"}
local KW, GL = {}, {}
for _, v in ipairs(Keywords) do KW[v] = true end
for _, v in ipairs(Globals) do GL[v] = true end

local function MkFrame(bg, size, p) 
	local f = Instance.new("Frame") 
	f.BackgroundColor3 = bg 
	f.BackgroundTransparency = 0 
	f.BorderSizePixel = 1 
	f.BorderColor3 = BORDER
	f.Size = size 
	f.Parent = p 
	return f 
end

local function MkLabel(text, font, size, col, p) 
	local l = Instance.new("TextLabel") 
	l.BackgroundTransparency = 1 
	l.BorderSizePixel = 0 
	l.Text = text 
	l.FontFace = font 
	l.TextSize = size 
	l.TextColor3 = col 
	l.TextWrapped = true 
	l.Parent = p 
	return l 
end

local function MkBtn(text, font, size, col, bg, p)
	local b = Instance.new("TextButton")
	b.BackgroundColor3 = bg
	b.BorderSizePixel = 1
	b.BorderColor3 = BORDER
	b.Text = text
	b.FontFace = font
	b.TextSize = size
	b.TextColor3 = col
	b.AutoButtonColor = true
	b.Parent = p
	return b
end

local function MkImg(img, col, p) 
	local i = Instance.new("ImageLabel") 
	i.BackgroundTransparency = 1 
	i.BorderSizePixel = 0 
	i.Image = img or "" 
	i.ImageColor3 = col 
	i.Parent = p 
	return i 
end

local function MkScroll(dir, p) 
	local s = Instance.new("ScrollingFrame") 
	s.BackgroundTransparency = 1 
	s.BorderSizePixel = 1 
	s.BorderColor3 = BORDER
	s.ScrollBarThickness = 0 
	s.ScrollingDirection = dir or Enum.ScrollingDirection.Y 
	s.CanvasSize = UDim2.new(0,0,0,0) 
	s.AutomaticCanvasSize = Enum.AutomaticSize.Y 
	s.Parent = p 
	return s 
end

local function MkList(dir, pad, p) 
	local l = Instance.new("UIListLayout") 
	l.FillDirection = dir or Enum.FillDirection.Vertical 
	l.Padding = UDim.new(0, pad or 4) 
	l.SortOrder = Enum.SortOrder.LayoutOrder 
	l.Parent = p 
	return l 
end

local function MkPad(l, r, t, b, p) 
	local pad = Instance.new("UIPadding") 
	pad.PaddingLeft = UDim.new(0,l) 
	pad.PaddingRight = UDim.new(0,r) 
	pad.PaddingTop = UDim.new(0,t) 
	pad.PaddingBottom = UDim.new(0,b) 
	pad.Parent = p 
	return pad 
end

local function EnableBoxScroll(box, frame)
	local sx, sy, sc = nil, nil, nil
	local function begin(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			sx, sy = input.Position.X, input.Position.Y
			sc = frame.CanvasPosition
		end
	end
	local function move(input)
		if not sc then return end
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
			local dx = sx - input.Position.X
			local dy = sy - input.Position.Y
			local maxX = math.max(0, frame.AbsoluteCanvasSize.X - frame.AbsoluteSize.X)
			local maxY = math.max(0, frame.AbsoluteCanvasSize.Y - frame.AbsoluteSize.Y)
			frame.CanvasPosition = Vector2.new(math.clamp(sc.X + dx, 0, maxX), math.clamp(sc.Y + dy, 0, maxY))
		end
	end
	local function stop(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			sx, sy, sc = nil, nil, nil
		end
	end
	box.InputBegan:Connect(begin)
	box.InputChanged:Connect(move)
	box.InputEnded:Connect(stop)
end

function Funcs.GetAsset(path)
	if not LoadAsset then return nil end
	if not IsFolder("Lucid") then MakeFolder("Lucid") end
	if not IsFolder("Lucid/Assets") then MakeFolder("Lucid/Assets") end
	if path and path:match("^rbxassetid://") then return path end
	if LCInit.Valid(path) then return LoadAsset(path) end
	local url = Assets[path]
	if not url then return nil end
	local ok, res = pcall(function()
		local f = (syn and syn.request) or request or http_request
		return f and f({Url=url, Method="GET"})
	end)
	if LCInit.InFlight(path) then return nil end
	if ok and res and res.Body then
		WriteFile(path, res.Body)
		if not LCInit.Valid(path) then return nil end
		LCBackup.Touch(path)
		return LoadAsset(path)
	end
	return nil
end

function Funcs.HttpGet(url)
	local f = (syn and syn.request) or request or http_request
	if not f then return nil end
	local ok, res = pcall(function() return f({Url=url, Method="GET", Headers={["User-Agent"]="Lucid/2.0",["Accept"]="application/json"}}) end)
	return ok and res or nil
end

function Funcs.PreloadAssets()
	if not IsFolder("Lucid") then MakeFolder("Lucid") end
	if not IsFolder("Lucid/Assets") then MakeFolder("Lucid/Assets") end
	for path, url in pairs(Assets) do
		if not IsFile(path) then
			local f = (syn and syn.request) or request or http_request
			local ok, res = pcall(function() return f and f({Url=url, Method="GET"}) end)
			if ok and res and res.Body then WriteFile(path, res.Body) end
		end
	end
end

function Funcs.HideExec()
    local Safe = {
        RobloxGui = true, PlayerList = true, ExperienceChat = true,
        BubbleChat = true, DevConsole = true, SocialService = true,
        PerformanceStats = true, ScreenShotTool = true, EmotesMenu = true,
        CallDialogScreen = true, CaptureManager = true, CaptureOverlay = true,
        Composer = true, ContactList = true, Chat = true,
        HeadsetDisconnectedDialog = true, InExperienceInterventionApp = true,
        PlayerMenuScreen = true, PurchasePromptApp = true, RobloxPromptGui = true,
        ScreenshotsCarousel = true, TeleportEffectGui = true, TopBarApp = true,
        ControlGui = true, VehicleGui = true, NotificationGui = true,
        DescendantProtector = true, AppUpdaterGui = true, FaceTrackingGui = true,
        ExperienceNotificationGui = true, VoiceChatGui = true, SafetyCheckGui = true,
        ToastGui = true, InGameMenuV2 = true, RightClickMenu = true,
        VoiceChatPromptGui = true, BottomBarGui = true, GuiService = true,
        FullscreenTitleBar = true, TextureView = true, ChromeGui = true,
        BlockingApp = true, HealthGui = true, StutterDetector = true,
        AvatarContextMenuItem = true
    }

    local function IsSus(Name)
        if #Name > 30 then return true end
        if Name:match("[^%w%s%-%.]") then return true end
        local Caps = select(2, Name:gsub("[A-Z]", ""))
        return Caps >= 5
    end

    local function Scan(Parent)
        if not Parent then return end
        for _, Obj in ipairs(Parent:GetDescendants()) do
            if Obj:IsA("ScreenGui") and Obj ~= UI.ScreenGui and not Safe[Obj.Name] and IsSus(Obj.Name) then
                pcall(function() Obj.Enabled = false end)
            end
        end
    end
    Scan(gethui())
end

Funcs.HideExec()

function Funcs.UID(n)
	n = n or 32
	local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local t = table.create(n)
	for i = 1, n do local r = math.random(1, #chars) t[i] = chars:sub(r,r) end
	return table.concat(t)
end

function Funcs.Highlight(code)
	if type(code) ~= "string" then return "" end
	local res, i, len = {}, 1, #code
	while i <= len do
		local c = code:sub(i,i)
		if c == '"' or c == "'" then
			local s, q = i, c
			i = i + 1
			while i <= len do
				if code:sub(i,i) == '\\' then i=i+2
				elseif code:sub(i,i) == q then i=i+1 break
				else i=i+1 end
			end
			local str = code:sub(s,i-1):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
			table.insert(res,'<font color="'..HL.String..'">'..str..'</font>')
		elseif c == '[' and code:sub(i,i+1) == '[[' then
			local s, depth = i, 0
			while i <= len do
				if code:sub(i,i+1)=='[[' then depth=depth+1;i=i+2
				elseif code:sub(i,i+1)==']]' then depth=depth-1;i=i+2; if depth==0 then break end
				else i=i+1 end
			end
			local str = code:sub(s,i-1):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
			table.insert(res,'<font color="'..HL.String..'">'..str..'</font>')
		elseif c == '-' and code:sub(i,i+1) == '--' then
			if code:sub(i,i+3) == '--[[' then
				local s, depth = i, 0; i=i+4
				while i <= len do
					if code:sub(i,i+1)=='[[' then depth=depth+1;i=i+2
					elseif code:sub(i,i+1)==']]' then depth=depth-1;i=i+2; if depth==0 then break end
					else i=i+1 end
				end
				local str = code:sub(s,i-1):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
				table.insert(res,'<font color="'..HL.Comment..'">'..str..'</font>')
			else
				local s = i
				while i <= len do local ch=code:sub(i,i) if ch=='\n' or ch=='\r' then break end i=i+1 end
				local str = code:sub(s,i-1):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
				table.insert(res,'<font color="'..HL.Comment..'">'..str..'</font>')
			end
		elseif c:match('%d') then
			local s = i
			while i <= len do local ch=code:sub(i,i) if not ch:match('%d') and ch~='.' then break end i=i+1 end
			local str = code:sub(s,i-1):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
			table.insert(res,'<font color="'..HL.Number..'">'..str..'</font>')
		elseif c:match('%a') or c == '_' then
			local s = i
			while i <= len do local ch=code:sub(i,i) if not ch:match('%w') and ch~='_' then break end i=i+1 end
			local word = code:sub(s,i-1)
			local safe = word:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
			if word=='nil' then table.insert(res,'<font color="'..HL.Nil..'">'..safe..'</font>')
			elseif word=='true' or word=='false' then table.insert(res,'<font color="'..HL.Boolean..'">'..safe..'</font>')
			elseif KW[word] then table.insert(res,'<font color="'..HL.Keyword..'">'..safe..'</font>')
			elseif GL[word] then table.insert(res,'<font color="'..HL.Global..'">'..safe..'</font>')
			elseif code:sub(i,i)=='(' then table.insert(res,'<font color="'..HL.Function..'">'..safe..'</font>')
			else table.insert(res,'<font color="'..HL.Identifier..'">'..safe..'</font>') end
		else
			if c=='&' then table.insert(res,'&amp;')
			elseif c=='<' then table.insert(res,'&lt;')
			elseif c=='>' then table.insert(res,'&gt;')
			else table.insert(res, c) end
			i=i+1
		end
	end
	return table.concat(res)
end

function Funcs.SanitizeName(name)
	if not name then return "Script_"..HttpService:GenerateGUID(false):sub(1,8) end
	local cleaned = ""
	for char in name:gmatch(".") do
		local byte = string.byte(char)
		if (byte>=65 and byte<=90) or (byte>=97 and byte<=122) or (byte>=48 and byte<=57) then cleaned=cleaned..char end
	end
	if cleaned=="" then cleaned="Script_"..HttpService:GenerateGUID(false):sub(1,8) end
	return cleaned
end

local Themes = {
	["Default Classic"] = {BG = Color3.fromRGB(28,28,28), BG2 = Color3.fromRGB(40,40,40), ACCENT = Color3.fromRGB(0,102,204)},
	["Midnight"]        = {BG = Color3.fromRGB(10,10,14), BG2 = Color3.fromRGB(18,18,24), ACCENT = Color3.fromRGB(140,80,255)},
	["Amethyst"]        = {BG = Color3.fromRGB(20,12,24), BG2 = Color3.fromRGB(32,20,38), ACCENT = Color3.fromRGB(170,80,255)},
	["Crimson"]         = {BG = Color3.fromRGB(22,12,14), BG2 = Color3.fromRGB(36,20,24), ACCENT = Color3.fromRGB(230,60,80)},
	["Emerald"]         = {BG = Color3.fromRGB(12,20,16), BG2 = Color3.fromRGB(20,34,26), ACCENT = Color3.fromRGB(46,204,113)},
	["Ocean"]           = {BG = Color3.fromRGB(12,18,26), BG2 = Color3.fromRGB(20,30,44), ACCENT = Color3.fromRGB(0,180,216)},
}

function Funcs.ApplyTheme(preset)
	local t = Themes[preset] or Themes["Default Classic"]
	Settings.ThemePreset = preset
	Settings.BGColor = t.BG
	Settings.BG2Color = t.BG2
	Settings.AccentColor = t.ACCENT
	BG = t.BG
	BG2 = t.BG2
	ACCENT = t.ACCENT

	if UI.Main then UI.Main.BackgroundColor3 = BG end
	if UI.Sidebar then UI.Sidebar.BackgroundColor3 = BG2 end
	if UI.TitleBar then UI.TitleBar.BackgroundColor3 = BG2 end
	if UI.ShowBtn then UI.ShowBtn.BackgroundColor3 = BG2 end
	if UI.ContentArea then UI.ContentArea.BackgroundColor3 = BG end
	if UI.NewScriptBtn then UI.NewScriptBtn.BackgroundColor3 = ACCENT end
	if UI.AddExeTabBtn then UI.AddExeTabBtn.BackgroundColor3 = ACCENT end
	
	if UI.PageContents then
		for _, frame in pairs(UI.PageContents) do
			if frame:IsA("Frame") or frame:IsA("ScrollingFrame") then
				frame.BackgroundColor3 = BG
			end
		end
	end
	
	if UI.PageBtns then
		for pName, btn in pairs(UI.PageBtns) do
			if pName == UI.ActivePage then
				btn.BackgroundColor3 = ACCENT
			else
				btn.BackgroundColor3 = BG2
			end
		end
	end
	Funcs.SaveSettings()
end

function Funcs.LoadSettings()
	if not IsFile("Lucid/Settings.json") then return end
	local content = ReadFile("Lucid/Settings.json")
	if not content or content=="" then return end
	local ok, data = pcall(function() return HttpService:JSONDecode(content) end)
	if ok and data then
		if data.ThemePreset and Themes[data.ThemePreset] then
			Funcs.ApplyTheme(data.ThemePreset)
		else
			if data.AccentColor then Settings.AccentColor = Color3.fromRGB(data.AccentColor.R or 0, data.AccentColor.G or 102, data.AccentColor.B or 204) end
			if data.BGColor then Settings.BGColor = Color3.fromRGB(data.BGColor.R or 28, data.BGColor.G or 28, data.BGColor.B or 28) end
			if data.BG2Color then Settings.BG2Color = Color3.fromRGB(data.BG2Color.R or 40, data.BG2Color.G or 40, data.BG2Color.B or 40) end
			ACCENT = Settings.AccentColor
			BG = Settings.BGColor
			BG2 = Settings.BG2Color
		end
	end
end

function Funcs.SaveSettings()
	if not IsFolder("Lucid") then MakeFolder("Lucid") end
	local acc = Settings.AccentColor
	local k = 0.65
	local data = {
		ThemePreset = Settings.ThemePreset,
		AccentColor = {R=math.floor(acc.R*255), G=math.floor(acc.G*255), B=math.floor(acc.B*255)},
		SecondaryAccentColor = {R=math.floor(acc.R*255*k), G=math.floor(acc.G*255*k), B=math.floor(acc.B*255*k)},
		BGColor = {R=math.floor(Settings.BGColor.R*255), G=math.floor(Settings.BGColor.G*255), B=math.floor(Settings.BGColor.B*255)},
		BG2Color = {R=math.floor(Settings.BG2Color.R*255), G=math.floor(Settings.BG2Color.G*255), B=math.floor(Settings.BG2Color.B*255)},
	}
	local ok, existing = pcall(function()
		if not IsFile("Lucid/Settings.json") then return nil end
		return HttpService:JSONDecode(ReadFile("Lucid/Settings.json"))
	end)
	if ok and type(existing) == "table" then
		for key, val in pairs(existing) do
			if data[key] == nil then data[key] = val end
		end
	end
	WriteFile("Lucid/Settings.json", HttpService:JSONEncode(data))
	LCBackup.Touch("Lucid/Settings.json")
end

local Srcs = {"RScripts","ScriptBlox"}
local SrcIdx = 1
local Filters = {"All","Key","Keyless"}
local FilterIdx = 1
local CurrentScripts = {}

function Funcs.ScriptNeedsKey(data)
	local v = SrcIdx==2 and data.key or data.keySystem
	if type(v)=="boolean" then return v end
	if type(v)=="number" then return v~=0 end
	if type(v)=="string" then
		local n = v:lower()
		if n=="" or n=="false" or n=="0" or n=="none" or n=="n/a" then return false end
		if n:find("no key",1,true) or n:find("keyless",1,true) then return false end
		return true
	end
	return v~=nil and v~=false
end

function Funcs.PassesFilter(data)
	local f = Filters[FilterIdx]
	if f=="Key" then return Funcs.ScriptNeedsKey(data)
	elseif f=="Keyless" then return not Funcs.ScriptNeedsKey(data) end
	return true
end

function Funcs.ResolveImage(data)
	local raw = data.image or data.imageUrl or data.thumbnail or (data.game and (data.game.imageUrl or data.game.image)) or ""
	if raw=="" then return "" end
	if raw:match("^https?://") then return raw end
	if raw:sub(1,2)=="//" then return "https:"..raw end
	local base = SrcIdx==2 and "https://scriptblox.com" or "https://rscripts.net"
	if raw:sub(1,1)=="/" then return base..raw end
	return base.."/"..raw
end

function Funcs.FetchScripts(query, page)
	page = page or 1
	local url
	if SrcIdx==1 then
		url = "https://rscripts.net/api/v2/scripts?page="..page.."&orderBy=date&sort=desc"
		if query~="" then url=url.."&q="..HttpService:UrlEncode(query) end
	else
		if query~="" then url="https://scriptblox.com/api/script/search?q="..HttpService:UrlEncode(query).."&page="..page
		else url="https://scriptblox.com/api/script/fetch?page="..page end
	end
	local res = Funcs.HttpGet(url)
	if not res or not res.Body then return nil, nil end
	local ok, decoded = pcall(function() return HttpService:JSONDecode(res.Body) end)
	if not ok or not decoded then return nil, nil end
	local scripts, pages
	if SrcIdx==1 then
		scripts = decoded.scripts or {}
		pages = decoded.info and decoded.info.maxPages or 1
	else
		local r = decoded.result or {}
		scripts = r.scripts or {}
		pages = r.totalPages or 1
	end
	return scripts, pages
end

local ScriptsFolder = "Lucid/Scripts"
local BuiltInFolder = ScriptsFolder.."/BuiltIn"

local BuiltInScripts = {
	{
		Name        = "Dexium (Built-In)",
		File        = "Dexium.json",
		Description = "A fast instance viewer that lets you browse, inspect and search every object in the game in real time.",
		Source      = 'loadstring(game:HttpGet("https://rbxscriptz.pages.dev/scripts/dexium"))()'
	},
	{
		Name        = "Mobile Keyboard (Built-In)",
		File        = "Keyboard.json",
		Description = "An on-screen keyboard that lets mobile users send keyboard inputs by clicking the corresponding keys on the UI.",
		Source      = 'loadstring(game:HttpGet("https://rbxscriptz.pages.dev/scripts/deltakd"))()'
	},
	{
		Name        = "Cobalt (Built-In)",
		File        = "Cobalt.json",
		Description = "A remote spy that shows every remote you fire and every remote you receive.",
		Source      = 'loadstring(game:HttpGet("https://gitlab.com/upio/cobalt/-/releases/permalink/latest/downloads/Cobalt.luau"))()'
	},
	{
		Name        = "IY Reborn (Built-In)",
		File        = "IYReborn.json",
		Description = "Infinite Yield Reborn, an admin script packed with 500+ admin commands.",
		Source      = 'loadstring(game:HttpGet("https://rbxscriptz.pages.dev/scripts/infinite-yield-reborn"))()'
	},
	{
		Name        = "PShade Ultimate (Built-In)",
		File        = "PShadeUltimate.json",
		Description = "One of the best shader scripts you could find.",
		Source      = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/pshade-ultimate/main/src/cd.lua"))()'
	}
}
for _, sd in ipairs(BuiltInScripts) do
	sd.File = sd.File or sd.Name:gsub("[^%w]", "_")..".json"
end

local function EncodeScriptJSON(sd)
	return "{\n"
		..'    "Name": '..HttpService:JSONEncode(tostring(sd.Name or ""))..",\n"
		..'    "Description": '..HttpService:JSONEncode(tostring(sd.Description or ""))..",\n"
		..'    "Source": '..HttpService:JSONEncode(tostring(sd.Source or "")).."\n"
		.."}"
end

local function NormalizeScript(data)
	return {
		Name = tostring(data.Name or ""),
		Description = tostring(data.Description or ""),
		Source = tostring(data.Source or data.Code or data.Script or "")
	}
end

function Funcs.LoadSavedScripts()
	Funcs.InitDefaultScripts()
	local scripts = {}
	local function readFolder(folder, builtIn)
		if not IsFolder(folder) then return end
		for _, file in ipairs(ListFiles(folder) or {}) do
			local readOk, content = pcall(ReadFile, file)
			if readOk then
				local ok, data = pcall(function() return HttpService:JSONDecode(content) end)
				if ok and type(data) == "table" and data.Name then
					local sd = NormalizeScript(data)
					if builtIn then sd.BuiltIn = true end
					local encoded = EncodeScriptJSON(sd)
					if content ~= encoded then pcall(WriteFile, file, encoded) end
					table.insert(scripts, sd)
				end
			end
		end
	end
	readFolder(ScriptsFolder, false)
	readFolder(BuiltInFolder, true)
	return scripts
end

local function StripBuiltIn(name)
	name = tostring(name or "")
	name = name:gsub("%f[%a][Bb]uilt[%s%-_]*[Ii]n%f[%A]", "")
	name = name:gsub("%(%s*%)", "")
	name = name:gsub("%s+", " ")
	name = name:gsub("^%s+", ""):gsub("%s+$", "")
	return name ~= "" and name or "Untitled Script"
end

function Funcs.SaveScript(scriptData)
	if not IsFolder(ScriptsFolder) then MakeFolder(ScriptsFolder) end
	local sd = NormalizeScript(scriptData)
	sd.Name = StripBuiltIn(sd.Name)
	local outPath = ScriptsFolder.."/"..sd.Name:gsub("[^%w]", "_")..".json"
	WriteFile(outPath, EncodeScriptJSON(sd))
	LCBackup.Touch(outPath)
end

function Funcs.DeleteScript(scriptName)
	local fileName = ScriptsFolder.."/"..scriptName:gsub("[^%w]", "_")..".json"
	if IsFile(fileName) then DelFile(fileName) end
	LCBackup.Remove(fileName)
	for _, sd in ipairs(BuiltInScripts) do
		if sd.Name == scriptName then
			local path = BuiltInFolder.."/"..sd.File
			if IsFile(path) then DelFile(path) end
			LCBackup.Remove(path)
		end
	end
end

function Funcs.ClearCache()
	if IsFolder("Lucid/Cache") then
		local files = ListFiles("Lucid/Cache") or {}
		for _, f in ipairs(files) do pcall(function() DelFile(f) end) end
	end
end

function Funcs.InitDefaultScripts()
	if not IsFolder(ScriptsFolder) then MakeFolder(ScriptsFolder) end
	if not IsFolder(BuiltInFolder) then MakeFolder(BuiltInFolder) end
	for _, file in ipairs(ListFiles(ScriptsFolder) or {}) do
		local base = file:match("([^/\\]+)$") or file
		if base:find("_Built_In_%.json$") or base:find("Built%-In") then pcall(DelFile, file) end
	end
	for _, sd in ipairs(BuiltInScripts) do
		local path = BuiltInFolder.."/"..sd.File
		local expected = EncodeScriptJSON(sd)
		local readOk, content = pcall(ReadFile, path)
		if not readOk or content ~= expected then
			pcall(DelFile, path)
			WriteFile(path, expected)
			LCBackup.Touch(path)
		end
	end
end

function Funcs.ParseColor(input)
	if type(input)~="string" then return nil end
	local r,g,b = input:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")
	if r and g and b then return Color3.fromRGB(tonumber(r), tonumber(g), tonumber(b)) end
	return nil
end

function Funcs.GetMusicFiles()
	if not IsFolder("Lucid/Music") then MakeFolder("Lucid/Music") end
	local files = ListFiles("Lucid/Music") or {}
	local supported = {mp3=true,m4a=true,ogg=true,wav=true,flac=true,aiff=true}
	local result = {}
	for _, file in ipairs(files) do
		local ext = file:match("%.([^%.]+)$")
		if ext and supported[ext:lower()] then table.insert(result, file) end
	end
	return result
end

function Funcs.GetMusicDisplayName(path)
	local name = path:match("([^/\\]+)$") or path
	return name:gsub("%.[^%.]+$","")
end

function Funcs.FormatTime(seconds)
	if not seconds or seconds~=seconds then return "0:00" end
	seconds = math.floor(seconds)
	return string.format("%d:%02d", math.floor(seconds/60), seconds%60)
end

LCBackup.Start()
Funcs.LoadSettings()
LCInit.Run()

ACCENT = Settings.AccentColor
BG = Settings.BGColor
BG2 = Settings.BG2Color

local Screen = Instance.new("ScreenGui")
Screen.DisplayOrder = 2147483647
Screen.IgnoreGuiInset = true
Screen.Name = Funcs.UID()
Screen.ResetOnSpawn = false
Screen.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Screen.Parent = Hui
UI.Screen = Screen

local PAGES = {"Home","Executor","Console","Search","Scripts","Music","Settings"}
local PAGE_ICONS = {
	Home     = Funcs.GetAsset("Lucid/Assets/Lucid_Home.png"),
	Executor = Funcs.GetAsset("Lucid/Assets/Lucid_Controller.png"),
	Console  = Funcs.GetAsset("Lucid/Assets/Lucid_Console.png"),
	Search   = Funcs.GetAsset("Lucid/Assets/Lucid_Search.png"),
	Scripts  = Funcs.GetAsset("Lucid/Assets/Lucid_LocalFile.png"),
	Music    = Funcs.GetAsset("Lucid/Assets/Lucid_Music.png"),
	Settings = Funcs.GetAsset("Lucid/Assets/Lucid_Settings.png"),
}

local ShowBtn = Instance.new("ImageButton")
ShowBtn.BackgroundColor3 = BG2
ShowBtn.BackgroundTransparency = 0
ShowBtn.BorderSizePixel = 1
ShowBtn.BorderColor3 = BORDER
ShowBtn.Name = "ShowBtn"
ShowBtn.Position = UDim2.new(0, 16, 0, 60)
ShowBtn.Size = UDim2.new(0, 40, 0, 40)
ShowBtn.Visible = true
ShowBtn.ZIndex = 5
ShowBtn.Parent = Screen
UI.ShowBtn = ShowBtn
local ShowIcon = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Logo.png") or "", WHITE, ShowBtn)
ShowIcon.AnchorPoint = Vector2.new(0.5,0.5)
ShowIcon.Position = UDim2.new(0.5,0,0.5,0)
ShowIcon.Size = UDim2.new(0.7,0,0.7,0)

local Overlay = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,0,1,0), Screen)
Overlay.BackgroundTransparency = 0.5
Overlay.Name = "Overlay"
Overlay.Visible = false
Overlay.ZIndex = 1
UI.Overlay = Overlay

local Main = Instance.new("Frame")
Main.BackgroundColor3 = BG
Main.BackgroundTransparency = 0
Main.BorderSizePixel = 1
Main.BorderColor3 = BORDER
Main.Name = "Main"
Main.Size = UDim2.new(0, 680, 0, 360)
local vp = workspace.CurrentCamera.ViewportSize
Main.AnchorPoint = Vector2.new(0, 0)
Main.Position = UDim2.new(0, math.floor((vp.X - 680)/2), 0, math.floor((vp.Y - 360)/2))
Main.Visible = false
Main.ZIndex = 2
Main.Parent = Screen
UI.Main = Main

local TitleBar = MkFrame(BG2, UDim2.new(1, 0, 0, 26), Main)
TitleBar.Name = "TitleBar"
TitleBar.ZIndex = 3
UI.TitleBar = TitleBar

local TitleLogo = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Logo.png") or "", WHITE, TitleBar)
TitleLogo.Size = UDim2.new(0, 18, 0, 18)
TitleLogo.Position = UDim2.new(0, 4, 0.5, -9)

local TitleLbl = MkLabel(" Lucid", GothamBold, 11, TEXT, TitleBar)
TitleLbl.Size = UDim2.new(1, -50, 1, 0)
TitleLbl.Position = UDim2.new(0, 26, 0, 0)
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = MkBtn("X", GothamBold, 11, WHITE, Color3.fromRGB(180, 50, 50), TitleBar)
CloseBtn.Size = UDim2.new(0, 26, 0, 24)
CloseBtn.Position = UDim2.new(1, -26, 0, 1)
UI.CloseBtn = CloseBtn

local Sidebar = MkFrame(BG2, UDim2.new(0, 130, 1, -26), Main)
Sidebar.Position = UDim2.new(0, 0, 0, 26)
Sidebar.Name = "Sidebar"
Sidebar.ZIndex = 3
UI.Sidebar = Sidebar
local SidebarList = MkList(Enum.FillDirection.Vertical, 2, Sidebar)
MkPad(2, 2, 2, 2, Sidebar)

local ContentArea = MkFrame(BG, UDim2.new(1, -130, 1, -26), Main)
ContentArea.Position = UDim2.new(0, 130, 0, 26)
ContentArea.Name = "ContentArea"
ContentArea.ZIndex = 3
UI.ContentArea = ContentArea

local ActivePage = "Home"
UI.ActivePage = ActivePage
local PageContents = {}
UI.PageContents = PageContents
local PageBtns = {}
UI.PageBtns = PageBtns

local function MkPageContent(name)
	local frame = Instance.new("ScrollingFrame")
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Size = UDim2.new(1, 0, 1, 0)
	frame.ScrollBarThickness = 0
	frame.ScrollingDirection = Enum.ScrollingDirection.Y
	frame.CanvasSize = UDim2.new(0, 0, 0, 0)
	frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	frame.Visible = false
	frame.Name = name.."Content"
	frame.Parent = ContentArea
	PageContents[name] = frame
	return frame
end

for _, page in ipairs(PAGES) do
	MkPageContent(page)
end

local HomeContent = PageContents["Home"]
local ExeContent = PageContents["Executor"]
local ConsoleContent = PageContents["Console"]
local SearchContent = PageContents["Search"]
local ScriptsContent = PageContents["Scripts"]
local MusicContent = PageContents["Music"]
local SettingsContent = PageContents["Settings"]

local function SwitchPage(name)
	if ActivePage == name then return end
	local old = PageContents[ActivePage]
	local new = PageContents[name]
	if not new then return end
	if PageBtns[ActivePage] then
		PageBtns[ActivePage].BackgroundColor3 = BG2
	end
	if PageBtns[name] then
		PageBtns[name].BackgroundColor3 = ACCENT
	end
	if old then old.Visible = false end
	ActivePage = name
	UI.ActivePage = name
	new.Visible = true
	if name == "Home" then Funcs.UpdateStats() end
	if name == "Scripts" then Funcs.RefreshSavedScripts("") end
	if name == "Music" then Funcs.RefreshMusicList() end
	if name == "Console" then
		if UI.ConsoleScroll then
			task.defer(function()
				UI.ConsoleScroll.CanvasPosition = Vector2.new(0, math.max(0, UI.ConsoleScroll.AbsoluteCanvasSize.Y - UI.ConsoleScroll.AbsoluteSize.Y))
			end)
		end
	end
end
Funcs.SwitchPage = SwitchPage

for i, page in ipairs(PAGES) do
	local btn = MkBtn("", GothamMed, 11, TEXT, page=="Home" and ACCENT or BG2, Sidebar)
	btn.Size = UDim2.new(1, 0, 0, 30)
	btn.LayoutOrder = i

	local hl = Instance.new("UIListLayout")
	hl.FillDirection = Enum.FillDirection.Horizontal
	hl.VerticalAlignment = Enum.VerticalAlignment.Center
	hl.Padding = UDim.new(0, 6)
	hl.Parent = btn

	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingRight = UDim.new(0, 6)
	pad.Parent = btn

	local ico = MkImg(PAGE_ICONS[page], WHITE, btn)
	ico.Size = UDim2.new(0, 16, 0, 16)
	ico.LayoutOrder = 1

	local lbl = MkLabel(page, GothamMed, 11, TEXT, btn)
	lbl.Size = UDim2.new(1, -22, 1, 0)
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.LayoutOrder = 2

	PageBtns[page] = btn
	btn.MouseButton1Click:Connect(function()
		SwitchPage(page)
	end)
end

function Funcs.OpenUI()
	Overlay.Visible = true
	Main.Visible = true
	ShowBtn.Visible = false
end

function Funcs.CloseUI()
	Funcs.ClearCache()
	if UI.NewScriptPopup then UI.NewScriptPopup.Visible = false end
	Main.Visible = false
	Overlay.Visible = false
	ShowBtn.Visible = true
end

function Funcs.Dragify(obj)
    local dragging, dragStart, startPos = false, nil, nil

    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.AbsolutePosition
        end
    end)

    ShowBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = ShowBtn.AbsolutePosition
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local vp = workspace.CurrentCamera.ViewportSize
            local sz = Main.AbsoluteSize
            if obj == ShowBtn then sz = ShowBtn.AbsoluteSize end

            local nx = math.clamp(startPos.X + delta.X, 0, vp.X - sz.X)
            local ny = math.clamp(startPos.Y + delta.Y, 0, vp.Y - sz.Y)

            if obj == ShowBtn then
                ShowBtn.AnchorPoint = Vector2.new(0, 0)
                ShowBtn.Position = UDim2.new(0, nx, 0, ny)
            else
                Main.AnchorPoint = Vector2.new(0, 0)
                Main.Position = UDim2.new(0, nx, 0, ny)
            end
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end
Funcs.Dragify(Main)
Funcs.Dragify(ShowBtn)

do
	MkPad(8, 8, 8, 8, HomeContent)
	local hl = MkList(Enum.FillDirection.Vertical, 6, HomeContent)

	local topRow = MkFrame(BG2, UDim2.new(1,0,0,76), HomeContent)
	topRow.LayoutOrder = 1
	MkPad(6,6,6,6,topRow)
	local rowL = MkList(Enum.FillDirection.Horizontal, 8, topRow)

	local avatar = Instance.new("ImageLabel")
	avatar.BackgroundColor3 = BG3
	avatar.BorderSizePixel = 1
	avatar.BorderColor3 = BORDER
	avatar.Size = UDim2.new(0,64,0,64)
	avatar.LayoutOrder = 1
	avatar.Parent = topRow
	UI.Avatar = avatar

	local infoCol = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,-72,1,0), topRow)
	infoCol.BackgroundTransparency = 1
	infoCol.LayoutOrder = 2
	local ic = MkList(Enum.FillDirection.Vertical, 2, infoCol)

	local welcomeL = MkLabel("Welcome!", GothamBold, 14, WHITE, infoCol)
	welcomeL.Size = UDim2.new(1,0,0,20)
	welcomeL.TextXAlignment = Enum.TextXAlignment.Left
	UI.WelcomeLabel = welcomeL

	local statsL = MkLabel("Loading...", GothamMed, 11, SUBTEXT, infoCol)
	statsL.Size = UDim2.new(1,0,0,38)
	statsL.TextXAlignment = Enum.TextXAlignment.Left
	statsL.TextYAlignment = Enum.TextYAlignment.Top
	UI.StatsLabel = statsL

	local TeleportService = GetService("TeleportService")

	local function LeaveGame()
		pcall(function() game:Shutdown() end)
		pcall(function() Player:Kick("You left the game.") end)
	end

	local function RejoinServer()
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Player) end)
	end

	local function RespawnCharacter()
		local char = Player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.Health = 0
		else
			pcall(function() Player:LoadCharacter() end)
		end
	end

	local function ServerHop()
		pcall(function() TeleportService:Teleport(game.PlaceId, {Player}) end)
	end

	local qaRow = MkFrame(BG2, UDim2.new(1,0,0,28), HomeContent)
	qaRow.BackgroundTransparency = 1
	qaRow.BorderSizePixel = 0
	qaRow.LayoutOrder = 2
	MkPad(4,4,4,4,qaRow)
	MkList(Enum.FillDirection.Horizontal, 6, qaRow)

	local function MkQuickAction(text, order, callback)
		local b = MkBtn(text, GothamMed, 11, TEXT, BG3, qaRow)
		b.LayoutOrder = order
		b.Size = UDim2.new(0.25, -5, 1, 0)
		b.MouseButton1Click:Connect(callback)
		return b
	end

	UI.QuickLeave = MkQuickAction("Leave", 1, LeaveGame)
	UI.QuickRejoin = MkQuickAction("Rejoin", 2, RejoinServer)
	UI.QuickRespawn = MkQuickAction("Respawn", 3, RespawnCharacter)
	UI.QuickServerhop = MkQuickAction("Serverhop", 4, ServerHop)

	local infoBox = MkFrame(BG2, UDim2.new(1,0,0,0), HomeContent)
	infoBox.LayoutOrder = 3
	infoBox.AutomaticSize = Enum.AutomaticSize.Y
	MkPad(8,8,8,8,infoBox)

	local aboutL = Instance.new("TextLabel")
	aboutL.BackgroundTransparency = 1
	aboutL.BorderSizePixel = 0
	aboutL.FontFace = GothamMed
	aboutL.TextSize = 11
	aboutL.TextColor3 = SUBTEXT
	aboutL.Text = [[<b>Lucid</b>

<i>A better UI for your executor.</i>

Lucid is a custom executor UI designed to replace the default interface of your executor with a cleaner, more feature-rich experience.

Some executors offer powerful execution capabilities but have a UI that feels outdated, cluttered, or simply isn't enjoyable to use. <b>Lucid</b> was created to solve that.

<b>Version</b>

Classic

<i>The classic 2016 Roblox experience.</i>

<b>Executor</b>

Your main workspace for writing and executing scripts.

• <b>Multi-Tab Editor</b> — Work with multiple scripts at once.
• <b>Syntax Highlighting</b> — Easier-to-read Lua code.
• <b>Execute</b> — Run your current script.
• <b>Clear</b> — Quickly clear the editor.
• <b>Copy</b> — Copy your code with one click.

<b>Search</b>

Find scripts without leaving Lucid.

Search supported script sources such as <b>rscripts.net</b> and <b>ScriptBlox</b>, then filter results by:

• <b>All</b>
• <b>Key</b>
• <b>Keyless</b>

Found something useful? You can <b>execute</b> the script, <b>copy</b> its code, or <b>save</b> it directly to your Scripts library.

<b>Scripts</b>

Keep your scripts organized in one place.

Use the search bar to quickly find saved scripts, or create a new one with:

• <b>Title</b>
• <b>Description</b>
• <b>Source</b>

Saved scripts can be <b>executed</b> or <b>deleted</b> whenever you want.

<b>Music</b>

A built-in music player for your own audio collection.

Place your audio files in <b>Lucid/Music/</b> and play them directly through Lucid.

• <b>Song List</b>
• <b>Volume</b>
• <b>Playback Speed</b>
• <b>Loop</b>

<b>Settings</b>

Customize Lucid to your liking.

• <b>Theme Customization</b> — Switch between built-in themes.

<b>Credits</b>

<i>Designed and developed by JustSomeGuest</i>]]
	aboutL.Size = UDim2.new(1,0,0,0)
	aboutL.AutomaticSize = Enum.AutomaticSize.Y
	aboutL.TextWrapped = true
	aboutL.TextXAlignment = Enum.TextXAlignment.Left
	aboutL.TextYAlignment = Enum.TextYAlignment.Top
	aboutL.RichText = true
	aboutL.Parent = infoBox

	function Funcs.UpdateStats()
		local ok = pcall(function()
			local uid = Player.UserId
			UI.Avatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..uid.."&width=420&height=420&format=png"
			UI.WelcomeLabel.Text = "Welcome, "..Player.DisplayName.."!"
			local fps = math.floor(workspace:GetRealPhysicsFPS() or 0)
			local ping = math.floor((Player:GetNetworkPing() or 0)*1000)
			local mem = math.floor(collectgarbage("count")/1024)
			local pc = #Players:GetPlayers()
			local mx = Players.MaxPlayers
			UI.StatsLabel.Text = string.format("FPS: %d  |  Ping: %d ms  |  Mem: %d MB\nPlayers: %d/%d  |  PlaceId: %d", fps, ping, mem, pc, mx, game.PlaceId)
		end)
	end
end

local ExeTabs2 = {}
local ExeActiveTab2 = nil

do
	MkPad(6,6,6,6,ExeContent)
	local el = MkList(Enum.FillDirection.Vertical, 4, ExeContent)

	local tabBar = MkFrame(BG2, UDim2.new(1,0,0,32), ExeContent)
	tabBar.LayoutOrder = 1
	local tbScroll = Instance.new("ScrollingFrame")
	tbScroll.BackgroundTransparency = 1
	tbScroll.BorderSizePixel = 0
	tbScroll.ScrollBarThickness = 0
	tbScroll.ScrollingDirection = Enum.ScrollingDirection.X
	tbScroll.CanvasSize = UDim2.new(0,0,0,0)
	tbScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
	tbScroll.Size = UDim2.new(1,-32,1,0)
	tbScroll.Parent = tabBar
	local tbScrollL = MkList(Enum.FillDirection.Horizontal, 2, tbScroll)
	UI.ExeTabBarScroll = tbScroll

	local addTabBtn = MkBtn("", GothamBold, 14, WHITE, ACCENT, tabBar)
	addTabBtn.AnchorPoint = Vector2.new(1,0.5)
	addTabBtn.Position = UDim2.new(1,-2,0.5,0)
	addTabBtn.Size = UDim2.new(0,28,0,26)
	UI.AddExeTabBtn = addTabBtn
	local addTabIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_AddFile.png") or "", WHITE, addTabBtn)
	addTabIco.AnchorPoint = Vector2.new(0.5,0.5)
	addTabIco.Position = UDim2.new(0.5,0,0.5,0)
	addTabIco.Size = UDim2.new(0.6,0,0.6,0)

	local editorArea = MkFrame(BG2, UDim2.new(1,0,1,-70), ExeContent)
	editorArea.LayoutOrder = 2
	UI.ExeEditorArea = editorArea

	local bottomBar = MkFrame(BG2, UDim2.new(1,0,0,30), ExeContent)
	bottomBar.LayoutOrder = 3
	local bbL = MkList(Enum.FillDirection.Horizontal, 4, bottomBar)
	MkPad(4,4,3,3,bottomBar)
	UI.ExeBottomBar = bottomBar

	local function MkBottomBtn(labelText, iconPath, order)
		local btn = MkBtn("", GothamMed, 11, TEXT, BG3, bottomBar)
		btn.Size = UDim2.new(0,82,1,0)
		btn.LayoutOrder = order

		local hl = Instance.new("UIListLayout")
		hl.FillDirection = Enum.FillDirection.Horizontal
		hl.VerticalAlignment = Enum.VerticalAlignment.Center
		hl.HorizontalAlignment = Enum.HorizontalAlignment.Center
		hl.Padding = UDim.new(0, 4)
		hl.Parent = btn

		local ico = MkImg(Funcs.GetAsset(iconPath), TEXT, btn)
		ico.Size = UDim2.new(0, 14, 0, 14)
		ico.LayoutOrder = 1

		local lbl = MkLabel(labelText, GothamMed, 11, TEXT, btn)
		lbl.Size = UDim2.new(0, 0, 1, 0)
		lbl.AutomaticSize = Enum.AutomaticSize.X
		lbl.TextWrapped = false
		lbl.LayoutOrder = 2

		return btn
	end

	local ExeClick = MkBottomBtn("Execute", "Lucid/Assets/Lucid_Execute.png", 1) UI.ExeBtn = ExeClick
	local ClrClick = MkBottomBtn("Clear", "Lucid/Assets/Lucid_Clear.png", 2) UI.ClrBtn = ClrClick
	local CopyClick = MkBottomBtn("Copy", "Lucid/Assets/Lucid_Clipboard.png", 3) UI.CopyBtn = CopyClick
	local SaveClick = MkBottomBtn("Save", "Lucid/Assets/Lucid_Star.png", 4) UI.SaveBtn = SaveClick
	SaveClick.MouseButton1Click:Connect(function()
		if not ExeActiveTab2 or not UI.NewScriptPopup then return end
		if UI.NewScriptNameBox then UI.NewScriptNameBox.Text = "" end
		if UI.NewScriptDescBox then UI.NewScriptDescBox.Text = "" end
		if UI.NewScriptCodeBox then UI.NewScriptCodeBox.Text = ExeActiveTab2.inputBox.Text end
		UI.NewScriptPopup.Visible = true
	end)

	local function GetNextTabName()
		local existing = {}
		for _, t in ipairs(ExeTabs2) do
			local n = tonumber(t.name:match("^Tab (%d+)$"))
			if n then existing[n]=true end
		end
		local n = 1
		while existing[n] do n=n+1 end
		return "Tab "..n
	end

	local function SwitchExeTab(tabData)
		if ExeActiveTab2 and ExeActiveTab2~=tabData then
			ExeActiveTab2.inputFrame.Visible = false
			if ExeActiveTab2.tabBtn then ExeActiveTab2.tabBtn.BackgroundColor3 = BG3 end
		end
		ExeActiveTab2 = tabData
		tabData.inputFrame.Visible = true
		task.defer(function() if tabData.SyncBoxHeight then tabData.SyncBoxHeight() end end)
		if tabData.tabBtn then tabData.tabBtn.BackgroundColor3 = ACCENT end
	end
	UI.SwitchExeTab = SwitchExeTab

	local function CreateExeTab(name)
		local tabData = {}
		tabData.name = name or GetNextTabName()
		tabData.code = ""

		local tabBtn = MkBtn(tabData.name, GothamMed, 11, TEXT, BG3, tbScroll)
		tabBtn.AutomaticSize = Enum.AutomaticSize.X
		tabBtn.Size = UDim2.new(0,60,1,0)

		local inputFrame = Instance.new("ScrollingFrame")
		inputFrame.AutomaticCanvasSize = Enum.AutomaticSize.XY
		inputFrame.BackgroundTransparency = 1
		inputFrame.BorderSizePixel = 0
		inputFrame.CanvasSize = UDim2.new(0,0,0,0)
		inputFrame.ScrollBarThickness = 4
		inputFrame.ScrollBarImageColor3 = Color3.fromRGB(75,75,75)
		inputFrame.ScrollingDirection = Enum.ScrollingDirection.XY
		inputFrame.Size = UDim2.new(1,0,1,0)
		inputFrame.Visible = false
		inputFrame.Parent = editorArea
		MkPad(6,6,6,6,inputFrame)

		local highlight = Instance.new("TextLabel")
		highlight.AutomaticSize = Enum.AutomaticSize.XY
		highlight.BackgroundTransparency = 1
		highlight.FontFace = Inconsolata
		highlight.RichText = true
		highlight.Size = UDim2.new(1,0,0,0)
		highlight.Text = ""
		highlight.TextColor3 = WHITE
		highlight.TextSize = 13
		highlight.TextWrapped = false
		highlight.TextXAlignment = Enum.TextXAlignment.Left
		highlight.TextYAlignment = Enum.TextYAlignment.Top
		highlight.Active = false
		highlight.Selectable = false
		highlight.Parent = inputFrame

		local inputBox = Instance.new("TextBox")
		inputBox.BackgroundTransparency = 1
		inputBox.BorderSizePixel = 0
		inputBox.ClearTextOnFocus = false
		inputBox.FontFace = Inconsolata
		inputBox.MultiLine = true
		inputBox.PlaceholderColor3 = SUBTEXT
		inputBox.PlaceholderText = "-- Enter code here..."
		inputBox.Size = UDim2.new(1,0,0,0)
		inputBox.Text = ""
		inputBox.TextColor3 = Color3.fromRGB(0,0,0)
		inputBox.TextTransparency = 1
		inputBox.TextSize = 13
		inputBox.TextWrapped = false
		inputBox.TextXAlignment = Enum.TextXAlignment.Left
		inputBox.TextYAlignment = Enum.TextYAlignment.Top
		inputBox.AutomaticSize = Enum.AutomaticSize.None
		inputBox.Parent = inputFrame
		EnableBoxScroll(inputBox, inputFrame)

		local function SyncBoxSize()
			local fw = math.max(0, inputFrame.AbsoluteSize.X - 12)
			local fh = math.max(0, inputFrame.AbsoluteSize.Y - 12)
			local hw = highlight.AbsoluteSize.X
			local hh = highlight.AbsoluteSize.Y
			inputBox.Size = UDim2.new(0, math.max(hw, fw), 0, math.max(hh, fh))
		end
		tabData.SyncBoxHeight = SyncBoxSize
		highlight:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncBoxSize)
		inputFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncBoxSize)
		SyncBoxSize()

		inputBox:GetPropertyChangedSignal("Text"):Connect(function()
			tabData.code = inputBox.Text
			highlight.Text = Funcs.Highlight(inputBox.Text)
			SyncBoxSize()
		end)

		local function ScrollToCaret()
			local pos = inputBox.CursorPosition
			if not pos or pos < 1 then return end
			local before = string.sub(inputBox.Text, 1, pos - 1)
			local lineIdx = 0
			for i = 1, #before do
				if string.byte(before, i) == 10 then lineIdx = lineIdx + 1 end
			end
			local lines = 1
			local txt = inputBox.Text
			for i = 1, #txt do
				if string.byte(txt, i) == 10 then lines = lines + 1 end
			end
			local lh = lines > 0 and (highlight.AbsoluteSize.Y / lines) or inputBox.TextSize
			if lh <= 0 then return end
			local y = lineIdx * lh
			local cp = inputFrame.CanvasPosition
			local viewH = inputFrame.AbsoluteSize.Y - 12
			local ny = cp.Y
			if y < cp.Y then
				ny = y
			elseif y + lh > cp.Y + viewH then
				ny = y + lh - viewH
			end
			if ny ~= cp.Y then
				inputFrame.CanvasPosition = Vector2.new(cp.X, math.max(0, ny))
			end
		end
		inputBox:GetPropertyChangedSignal("CursorPosition"):Connect(ScrollToCaret)

		tabData.tabBtn = tabBtn
		tabData.inputFrame = inputFrame
		tabData.inputBox = inputBox
		tabData.highlight = highlight

		tabBtn.MouseButton1Click:Connect(function() SwitchExeTab(tabData) end)

		table.insert(ExeTabs2, tabData)
		SwitchExeTab(tabData)
		return tabData
	end
	Funcs.CreateExeTab = CreateExeTab

	addTabBtn.MouseButton1Click:Connect(function() CreateExeTab() end)

	UI.ExeBtn.MouseButton1Click:Connect(function()
		if ExeActiveTab2 and ExeActiveTab2.inputBox.Text~="" then
			pcall(loadstring(ExeActiveTab2.inputBox.Text))
		end
	end)
	UI.ClrBtn.MouseButton1Click:Connect(function()
		if ExeActiveTab2 then ExeActiveTab2.inputBox.Text="" end
	end)
	UI.CopyBtn.MouseButton1Click:Connect(function()
		if ExeActiveTab2 then SetClipboard(ExeActiveTab2.inputBox.Text) end
	end)

	CreateExeTab("Tab 1")
end

do
	MkPad(6,6,6,6,ConsoleContent)
	local cl = MkList(Enum.FillDirection.Vertical, 4, ConsoleContent)

	local consoleTopBar = MkFrame(BG2, UDim2.new(1,0,0,32), ConsoleContent)
	consoleTopBar.LayoutOrder = 1
	
	local consoleTitleIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Console.png") or "", SUBTEXT, consoleTopBar)
	consoleTitleIco.Size = UDim2.new(0,16,0,16)
	consoleTitleIco.Position = UDim2.new(0,6,0.5,-8)

	local consoleTitleL = MkLabel("Console Output", GothamBold, 12, TEXT, consoleTopBar)
	consoleTitleL.Size = UDim2.new(1,-60,1,0)
	consoleTitleL.Position = UDim2.new(0,26,0,0)
	consoleTitleL.TextXAlignment = Enum.TextXAlignment.Left

	local consoleClearBtn = MkBtn("", GothamMed, 11, TEXT, BG3, consoleTopBar)
	consoleClearBtn.Size = UDim2.new(0,54,0,22)
	consoleClearBtn.Position = UDim2.new(1,-58,0,5)
	local clrIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Clear.png") or "", TEXT, consoleClearBtn)
	clrIco.Size = UDim2.new(0,12,0,12)
	clrIco.Position = UDim2.new(0,4,0.5,-6)
	local clrLbl = MkLabel("Clear", GothamMed, 11, TEXT, consoleClearBtn)
	clrLbl.Size = UDim2.new(1,-18,1,0)
	clrLbl.Position = UDim2.new(0,18,0,0)

	local consoleScroll = Instance.new("ScrollingFrame")
	consoleScroll.BackgroundColor3 = BG2
	consoleScroll.BorderSizePixel = 1
	consoleScroll.BorderColor3 = BORDER
	consoleScroll.ScrollBarThickness = 0
	consoleScroll.ScrollingDirection = Enum.ScrollingDirection.Y
	consoleScroll.CanvasSize = UDim2.new(0,0,0,0)
	consoleScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	consoleScroll.Size = UDim2.new(1,0,1,-32)
	consoleScroll.LayoutOrder = 2
	consoleScroll.Parent = ConsoleContent
	MkPad(4,4,4,4,consoleScroll)
	local consoleList = MkList(Enum.FillDirection.Vertical, 2, consoleScroll)
	UI.ConsoleScroll = consoleScroll
	UI.ConsoleList = consoleList

	local ConsoleEntries = {}

	local function AddConsoleEntry(kind, msg)
		local col = kind=="warn" and Color3.fromRGB(255,200,60)
			or kind=="error" and Color3.fromRGB(255,80,80)
			or Color3.fromRGB(220,220,220)
		local prefix = kind=="warn" and "[WARN] " or kind=="error" and "[ERROR] " or "[INFO] "
		local entry = Instance.new("TextLabel")
		entry.BackgroundTransparency = 1
		entry.BorderSizePixel = 0
		entry.FontFace = Inconsolata
		entry.TextSize = 11
		entry.TextColor3 = col
		entry.Text = prefix..tostring(msg)
		entry.Size = UDim2.new(1,0,0,0)
		entry.AutomaticSize = Enum.AutomaticSize.Y
		entry.TextWrapped = true
		entry.TextXAlignment = Enum.TextXAlignment.Left
		entry.TextYAlignment = Enum.TextYAlignment.Top
		entry.Parent = consoleScroll
		table.insert(ConsoleEntries, entry)
		task.defer(function()
			consoleScroll.CanvasPosition = Vector2.new(0, math.max(0, consoleScroll.AbsoluteCanvasSize.Y - consoleScroll.AbsoluteSize.Y))
		end)
		if #ConsoleEntries > 200 then
			local old = table.remove(ConsoleEntries, 1)
			if old and old.Parent then old:Destroy() end
		end
	end
	UI.AddConsoleEntry = AddConsoleEntry
	Funcs.AddConsoleEntry = AddConsoleEntry

	local _print = print
	local _warn = warn
	print = function(...)
		local args = {...}
		local parts = {}
		for _, v in ipairs(args) do table.insert(parts, tostring(v)) end
		local msg = table.concat(parts, "\t")
		_print(...)
		pcall(function() if ConsoleContent and ConsoleContent.Parent then AddConsoleEntry("print", msg) end end)
	end
	warn = function(...)
		local args = {...}
		local parts = {}
		for _, v in ipairs(args) do table.insert(parts, tostring(v)) end
		local msg = table.concat(parts, "\t")
		_warn(...)
		pcall(function() if ConsoleContent and ConsoleContent.Parent then AddConsoleEntry("warn", msg) end end)
	end

	consoleClearBtn.MouseButton1Click:Connect(function()
		for _, e in ipairs(ConsoleEntries) do if e and e.Parent then e:Destroy() end end
		ConsoleEntries = {}
	end)
	AddConsoleEntry("print", "Console ready.")
end

local SearchPrevBtn, SearchNextBtn
do
	MkPad(6,6,6,6,SearchContent)
	local sl = MkList(Enum.FillDirection.Vertical, 4, SearchContent)

	local searchBar = MkFrame(BG2, UDim2.new(1,0,0,32), SearchContent)
	searchBar.LayoutOrder = 1
	local sbl = MkList(Enum.FillDirection.Horizontal, 4, searchBar)
	MkPad(4,4,3,3,searchBar)

	local srcBtn = MkBtn("RScripts", GothamMed, 11, Color3.fromRGB(80,220,120), BG3, searchBar)
	srcBtn.Size = UDim2.new(0,80,1,0)
	UI.SourceBtn = srcBtn

	local sbox = Instance.new("TextBox")
	sbox.BackgroundTransparency = 1
	sbox.BorderSizePixel = 0
	sbox.FontFace = GothamMed
	sbox.TextSize = 11
	sbox.PlaceholderColor3 = SUBTEXT
	sbox.PlaceholderText = "Search scripts..."
	sbox.TextColor3 = TEXT
	sbox.Text = ""
	sbox.TextXAlignment = Enum.TextXAlignment.Left
	sbox.Size = UDim2.new(1,-154,1,0)
	sbox.Parent = searchBar
	UI.SearchBox = sbox

	local filterBtn = MkBtn("", GothamMed, 11, SUBTEXT, BG3, searchBar)
	filterBtn.Size = UDim2.new(0,64,1,0)
	filterBtn.Position = UDim2.new(1,-64,0,0)
	UI.FilterBtn = filterBtn
	local filterIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Filter.png") or "", SUBTEXT, filterBtn)
	filterIco.Size = UDim2.new(0,12,0,12)
	filterIco.Position = UDim2.new(0,4,0.5,-6)
	local filterLbl = MkLabel("All", GothamMed, 11, SUBTEXT, filterBtn)
	filterLbl.Size = UDim2.new(1,-16,1,0)
	filterLbl.Position = UDim2.new(0,16,0,0)
	UI.FilterLabel = filterLbl

	local resultsScroll = MkScroll(Enum.ScrollingDirection.Y, SearchContent)
	resultsScroll.LayoutOrder = 2
	resultsScroll.Size = UDim2.new(1,0,1,-70)
	local rsl = MkList(Enum.FillDirection.Vertical, 4, resultsScroll)
	UI.SearchResults = resultsScroll
	UI.SearchResultsLayout = rsl

	local noResultsL = MkLabel("No scripts found.", GothamMed, 12, SUBTEXT, resultsScroll)
	noResultsL.Size = UDim2.new(1,0,0,30)
	noResultsL.Visible = false
	UI.NoResultsLabel = noResultsL

	local pageRow = MkFrame(BG2, UDim2.new(1,0,0,30), SearchContent)
	pageRow.LayoutOrder = 3
	local prevBtn = MkBtn("< Prev", GothamMed, 11, TEXT, BG3, pageRow)
	prevBtn.Size = UDim2.new(0,60,0,24)
	prevBtn.Position = UDim2.new(0,4,0,3)
	prevBtn.Visible = false
	SearchPrevBtn = prevBtn
	UI.PrevBtn = prevBtn

	local nextBtn = MkBtn("Next >", GothamMed, 11, TEXT, BG3, pageRow)
	nextBtn.Size = UDim2.new(0,60,0,24)
	nextBtn.Position = UDim2.new(1,-64,0,3)
	nextBtn.Visible = false
	SearchNextBtn = nextBtn
	UI.NextBtn = nextBtn

	local SRTemplate = Instance.new("Frame")
	SRTemplate.BackgroundColor3 = BG2
	SRTemplate.BorderSizePixel = 1
	SRTemplate.BorderColor3 = BORDER
	SRTemplate.Size = UDim2.new(1,0,0,58)
	SRTemplate.Visible = false
	SRTemplate.Parent = resultsScroll
	UI.SRTemplate = SRTemplate

	local srtImg = Instance.new("ImageLabel")
	srtImg.BackgroundColor3 = BG3
	srtImg.BorderSizePixel = 0
	srtImg.Name = "SRImg"
	srtImg.Size = UDim2.new(0,58,1,0)
	srtImg.ScaleType = Enum.ScaleType.Crop
	srtImg.Parent = SRTemplate

	local srtInfo = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,-58,1,0), SRTemplate)
	srtInfo.Position = UDim2.new(0,58,0,0)
	srtInfo.BackgroundTransparency = 1
	srtInfo.Name = "SRInfo"
	MkPad(6,6,4,4,srtInfo)

	local srtName = MkLabel("Script Name", GothamBold, 12, WHITE, srtInfo)
	srtName.Size = UDim2.new(1,0,0,16)
	srtName.TextXAlignment = Enum.TextXAlignment.Left
	srtName.Name = "SRName"

	local srtKey = MkLabel("Keyless", GothamMed, 10, Color3.fromRGB(80,200,120), srtInfo)
	srtKey.Position = UDim2.new(0,0,0,16)
	srtKey.Size = UDim2.new(1,0,0,12)
	srtKey.TextXAlignment = Enum.TextXAlignment.Left
	srtKey.Name = "SRKey"

	local srtActions = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,0,0,20), srtInfo)
	srtActions.Position = UDim2.new(0,0,0,30)
	srtActions.BackgroundTransparency = 1
	srtActions.Name = "SRActions"

	local function MkSRBtn(text, iconPath, order, parent)
		local b = MkBtn("", GothamMed, 10, TEXT, BG3, parent)
		b.Size = UDim2.new(0,58,1,0)
		b.Position = UDim2.new(0, (order-1)*62, 0, 0)

		local ico = MkImg(Funcs.GetAsset(iconPath), TEXT, b)
		ico.Size = UDim2.new(0,12,0,12)
		ico.Position = UDim2.new(0,4,0.5,-6)

		local lbl = MkLabel(text, GothamMed, 10, TEXT, b)
		lbl.Size = UDim2.new(1,-16,1,0)
		lbl.Position = UDim2.new(0,16,0,0)
		lbl.TextXAlignment = Enum.TextXAlignment.Center

		return b
	end
	local srtRun = MkSRBtn("Run", "Lucid/Assets/Lucid_Execute.png", 1, srtActions) srtRun.Name = "SRRun"
	local srtCopy = MkSRBtn("Copy", "Lucid/Assets/Lucid_Clipboard.png", 2, srtActions) srtCopy.Name = "SRCopy"
	local srtSave = MkSRBtn("Save", "Lucid/Assets/Lucid_Star.png", 3, srtActions) srtSave.Name = "SRSave"

	function Funcs.CreateResultCard(data, parent)
		local title = data.title or data.name or "Untitled Script"
		local isSB = SrcIdx==2
		local rawScript = isSB and (data.script or "") or (data.rawScript or data.raw or "")
		local clone = SRTemplate:Clone()
		clone.Name = Funcs.SanitizeName(title)
		clone.Visible = true
		clone.Parent = parent
		local img = clone:FindFirstChild("SRImg")
		if img then
			local rawUrl = Funcs.ResolveImage(data)
			if rawUrl ~= "" then
				coroutine.wrap(function()
					local safeName = "Lucid/Cache/"..HttpService:GenerateGUID(false):sub(1,12)..".png"
					if not IsFolder("Lucid/Cache") then MakeFolder("Lucid/Cache") end
					local ok, res = pcall(function()
						local f = (syn and syn.request) or request or http_request
						return f and f({Url=rawUrl, Method="GET"})
					end)
					if ok and res and res.Body and #res.Body > 0 then
						pcall(function() WriteFile(safeName, res.Body) end)
						local asset = pcall(LoadAsset, safeName) and LoadAsset(safeName)
						if asset and img and img.Parent then img.Image = asset end
					end
				end)()
			end
		end
		local info = clone:FindFirstChild("SRInfo")
		if info then
			local nm = info:FindFirstChild("SRName")
			if nm then nm.Text = title end
			local key = info:FindFirstChild("SRKey")
			if key then
				if Funcs.ScriptNeedsKey(data) then
					key.Text = "Key Required"
					key.TextColor3 = Color3.fromRGB(230,160,60)
				else
					key.Text = "Keyless"
					key.TextColor3 = Color3.fromRGB(80,200,120)
				end
			end
			local acts = info:FindFirstChild("SRActions")
			if acts then
				local function ResolveCode()
					if rawScript=="" then return nil end
					if isSB then return rawScript end
					local ok, content = pcall(function() return game:HttpGet(rawScript) end)
					return ok and content or nil
				end
				local runB = acts:FindFirstChild("SRRun")
				local copyB = acts:FindFirstChild("SRCopy")
				local saveB = acts:FindFirstChild("SRSave")
				if runB then runB.MouseButton1Click:Connect(function()
					local code = ResolveCode()
					if code then pcall(loadstring(code)) end
				end) end
				if copyB then copyB.MouseButton1Click:Connect(function()
					local code = ResolveCode()
					if code then
						SetClipboard(code)
						local lbl = copyB:FindFirstChildOfClass("TextLabel")
						if lbl then lbl.Text="Copied" task.delay(1.5,function() lbl.Text="Copy" end) end
					end
				end) end
				if saveB then saveB.MouseButton1Click:Connect(function()
					local code = ResolveCode()
					if code then
						Funcs.SaveScript({Name=title, Description=data.description or "", Source=code})
						local lbl = saveB:FindFirstChildOfClass("TextLabel")
						if lbl then lbl.Text="Saved" task.delay(1.5,function() lbl.Text="Save" end) end
					end
				end) end
			end
		end
	end

	function Funcs.RenderSearchResults()
		for _, child in ipairs(resultsScroll:GetChildren()) do
			if child~=UI.NoResultsLabel and child~=SRTemplate and not child:IsA("UIListLayout") then
				child:Destroy()
			end
		end
		local shown = 0
		for _, data in ipairs(CurrentScripts) do
			if Funcs.PassesFilter(data) then
				shown = shown + 1
				Funcs.CreateResultCard(data, resultsScroll)
			end
		end
		UI.NoResultsLabel.Visible = shown==0
	end

	function Funcs.PerformSearch(query, page)
		page = page or 1
		currentQuery = query
		currentPage = page
		UI.NoResultsLabel.Visible = false
		prevBtn.Visible = false
		nextBtn.Visible = false
		local scripts, pages = Funcs.FetchScripts(query, page)
		if not scripts then
			CurrentScripts = {}
			Funcs.RenderSearchResults()
			UI.NoResultsLabel.Visible = true
			UI.NoResultsLabel.Text = "Failed to fetch. Check connection."
			return
		end
		totalPages = pages or 1
		CurrentScripts = scripts
		prevBtn.Visible = page>1
		nextBtn.Visible = page<totalPages
		Funcs.RenderSearchResults()
	end

	sbox:GetPropertyChangedSignal("Text"):Connect(function()
		local q = sbox.Text
		if q~="" then Funcs.PerformSearch(q,1)
		elseif SrcIdx==2 then Funcs.PerformSearch("",1)
		else CurrentScripts={} Funcs.RenderSearchResults() UI.NoResultsLabel.Visible=false end
	end)
	prevBtn.MouseButton1Click:Connect(function() if currentPage>1 then Funcs.PerformSearch(currentQuery, currentPage-1) end end)
	nextBtn.MouseButton1Click:Connect(function() if currentPage<totalPages then Funcs.PerformSearch(currentQuery, currentPage+1) end end)
	srcBtn.MouseButton1Click:Connect(function()
		SrcIdx = SrcIdx%#Srcs+1
		if SrcIdx==1 then srcBtn.Text="RScripts" srcBtn.TextColor3=Color3.fromRGB(80,220,120)
		else srcBtn.Text="ScriptBlox" srcBtn.TextColor3=Color3.fromRGB(230,160,60) end
		Funcs.PerformSearch(sbox.Text,1)
	end)
	filterBtn.MouseButton1Click:Connect(function()
		FilterIdx = FilterIdx%#Filters+1
		filterLbl.Text = Filters[FilterIdx]
		Funcs.RenderSearchResults()
	end)
end

do
	MkPad(6,6,6,6,ScriptsContent)
	local sl = MkList(Enum.FillDirection.Vertical, 4, ScriptsContent)

	local searchBar = MkFrame(BG2, UDim2.new(1,0,0,32), ScriptsContent)
	searchBar.LayoutOrder = 1
	local sbox2 = Instance.new("TextBox")
	sbox2.BackgroundTransparency = 1
	sbox2.BorderSizePixel = 0
	sbox2.FontFace = GothamMed
	sbox2.TextSize = 11
	sbox2.PlaceholderColor3 = SUBTEXT
	sbox2.PlaceholderText = "Search saved scripts..."
	sbox2.TextColor3 = TEXT
	sbox2.Text = ""
	sbox2.TextXAlignment = Enum.TextXAlignment.Left
	sbox2.Size = UDim2.new(1,-38,1,0)
	sbox2.Position = UDim2.new(0,6,0,0)
	sbox2.Parent = searchBar
	UI.SavedSearchBox = sbox2

	local newScriptBtn = MkBtn("", GothamBold, 14, WHITE, ACCENT, searchBar)
	newScriptBtn.Size = UDim2.new(0,28,0,26)
	newScriptBtn.Position = UDim2.new(1,-30,0,3)
	UI.NewScriptBtn = newScriptBtn
	local newScrIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_AddFile.png") or "", WHITE, newScriptBtn)
	newScrIco.AnchorPoint = Vector2.new(0.5,0.5)
	newScrIco.Position = UDim2.new(0.5,0,0.5,0)
	newScrIco.Size = UDim2.new(0.6,0,0.6,0)

	local savedScroll = MkScroll(Enum.ScrollingDirection.Y, ScriptsContent)
	savedScroll.LayoutOrder = 2
	savedScroll.Size = UDim2.new(1,0,1,-36)
	local ssl = MkList(Enum.FillDirection.Vertical, 4, savedScroll)
	UI.SavedScriptsScroll = savedScroll

	local noSavedL = MkLabel("No saved scripts.", GothamMed, 11, SUBTEXT, savedScroll)
	noSavedL.Size = UDim2.new(1,0,0,30)
	noSavedL.Visible = false
	UI.NoSavedLabel = noSavedL

	function Funcs.RefreshSavedScripts(query)
		for _, child in ipairs(savedScroll:GetChildren()) do
			if child~=UI.NoSavedLabel and not child:IsA("UIListLayout") then
				child:Destroy()
			end
		end
		local scripts = Funcs.LoadSavedScripts()
		if query and query~="" then
			local q = query:lower()
			local filtered = {}
			for _, sd in ipairs(scripts) do
				if (sd.Name or ""):lower():find(q) or (sd.Description or ""):lower():find(q) then
					table.insert(filtered, sd)
				end
			end
			scripts = filtered
		end
		if #scripts==0 then
			UI.NoSavedLabel.Visible = true
			return
		end
		UI.NoSavedLabel.Visible = false

		for _, sd in ipairs(scripts) do
			local card = MkFrame(BG2, UDim2.new(1,0,0,0), savedScroll)
			card.AutomaticSize = Enum.AutomaticSize.Y
			MkPad(6,6,4,4,card)
			local nameLbl = MkLabel(sd.Name or "Unknown", GothamBold, 12, WHITE, card)
			nameLbl.Size = UDim2.new(1,-118,0,18)
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left

			local desc = sd.Description
			local descLbl = MkLabel((desc and desc ~= "") and desc or "No description.", GothamMed, 10, SUBTEXT, card)
			descLbl.Position = UDim2.new(0,0,0,19)
			descLbl.Size = UDim2.new(1,-118,0,0)
			descLbl.AutomaticSize = Enum.AutomaticSize.Y
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextYAlignment = Enum.TextYAlignment.Top
			descLbl.TextWrapped = true
			descLbl.ClipsDescendants = true
			local descMax = Instance.new("UISizeConstraint")
			descMax.MaxSize = Vector2.new(100000, 46)
			descMax.Parent = descLbl

			local runBtn = MkBtn("", GothamMed, 10, TEXT, BG3, card)
			runBtn.Size = UDim2.new(0,54,0,22)
			runBtn.Position = UDim2.new(1,-110,0,12)
			local rIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Execute.png"), TEXT, runBtn)
			rIco.Size = UDim2.new(0,12,0,12) rIco.Position = UDim2.new(0,4,0.5,-6)
			local rLbl = MkLabel("Run", GothamMed, 10, TEXT, runBtn)
			rLbl.Size = UDim2.new(1,-16,1,0) rLbl.Position = UDim2.new(0,16,0,0) rLbl.TextXAlignment = Enum.TextXAlignment.Center

			local delBtn = MkBtn("", GothamMed, 10, Color3.fromRGB(220,80,80), BG3, card)
			delBtn.Size = UDim2.new(0,54,0,22)
			delBtn.Position = UDim2.new(1,-52,0,12)
			local dIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Clear.png"), Color3.fromRGB(220,80,80), delBtn)
			dIco.Size = UDim2.new(0,12,0,12) dIco.Position = UDim2.new(0,4,0.5,-6)
			local dLbl = MkLabel("Delete", GothamMed, 10, Color3.fromRGB(220,80,80), delBtn)
			dLbl.Size = UDim2.new(1,-16,1,0) dLbl.Position = UDim2.new(0,16,0,0) dLbl.TextXAlignment = Enum.TextXAlignment.Center

			runBtn.MouseButton1Click:Connect(function()
				local code = sd.Source
				if code and code ~= "" then pcall(loadstring(code)) end
			end)
			delBtn.MouseButton1Click:Connect(function()
				Funcs.DeleteScript(sd.Name)
				Funcs.RefreshSavedScripts(sbox2.Text)
			end)
		end
	end

	sbox2:GetPropertyChangedSignal("Text"):Connect(function() Funcs.RefreshSavedScripts(sbox2.Text) end)

	local NewScriptPopup = Instance.new("Frame")
	NewScriptPopup.AnchorPoint = Vector2.new(0.5,0.5)
	NewScriptPopup.BackgroundColor3 = BG2
	NewScriptPopup.BorderSizePixel = 1
	NewScriptPopup.BorderColor3 = BORDER
	NewScriptPopup.Position = UDim2.new(0.5,0,0.5,0)
	NewScriptPopup.Size = UDim2.new(0,320,0,260)
	NewScriptPopup.Visible = false
	NewScriptPopup.ZIndex = 10
	NewScriptPopup.Parent = Screen
	UI.NewScriptPopup = NewScriptPopup

	MkPad(8,8,8,8,NewScriptPopup)
	local nsl = MkList(Enum.FillDirection.Vertical, 4, NewScriptPopup)

	local function MkInputField(placeholder, multiline)
		local box = Instance.new("TextBox")
		local parent = NewScriptPopup
		box.BackgroundColor3 = BG3
		box.BorderSizePixel = 1
		box.BorderColor3 = BORDER
		box.FontFace = multiline and Inconsolata or GothamMed
		box.TextSize = 11
		box.PlaceholderColor3 = SUBTEXT
		box.PlaceholderText = placeholder
		box.TextColor3 = TEXT
		box.Text = ""
		box.TextXAlignment = Enum.TextXAlignment.Left
		if multiline then
			box.MultiLine = true
			box.TextWrapped = true
			box.TextYAlignment = Enum.TextYAlignment.Top
			box.Size = UDim2.new(1,0,0,0)
			box.AutomaticSize = Enum.AutomaticSize.Y

			local scroll = Instance.new("ScrollingFrame")
			scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
			scroll.BackgroundTransparency = 1
			scroll.BorderSizePixel = 0
			scroll.CanvasSize = UDim2.new(0,0,0,0)
			scroll.ScrollBarThickness = 4
			scroll.ScrollBarImageColor3 = BORDER
			scroll.Size = UDim2.new(1,0,0,140)
			scroll.LayoutOrder = 3
			scroll.Parent = NewScriptPopup
			parent = scroll
		else
			box.Size = UDim2.new(1,0,0,26)
		end
		box.Parent = parent
		return box
	end

	local nameBox3 = MkInputField("Script name...", false)
	local descBox3 = MkInputField("Description...", false)
	local codeBox3 = MkInputField("-- Source here...", true)

	UI.NewScriptNameBox = nameBox3
	UI.NewScriptDescBox = descBox3
	UI.NewScriptCodeBox = codeBox3

	local popupBtns = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,0,0,28), NewScriptPopup)
	popupBtns.BackgroundTransparency = 1
	local savePopupBtn = MkBtn("Save", GothamMed, 11, WHITE, ACCENT, popupBtns)
	savePopupBtn.Size = UDim2.new(0,60,1,0)
	savePopupBtn.Position = UDim2.new(1,-124,0,0)
	local cancelPopupBtn = MkBtn("Cancel", GothamMed, 11, TEXT, BG3, popupBtns)
	cancelPopupBtn.Size = UDim2.new(0,60,1,0)
	cancelPopupBtn.Position = UDim2.new(1,-60,0,0)

	newScriptBtn.MouseButton1Click:Connect(function()
		nameBox3.Text="" descBox3.Text="" codeBox3.Text=""
		NewScriptPopup.Visible = true
	end)
	cancelPopupBtn.MouseButton1Click:Connect(function() NewScriptPopup.Visible=false end)
	savePopupBtn.MouseButton1Click:Connect(function()
		if nameBox3.Text=="" then return end
		Funcs.SaveScript({Name=nameBox3.Text, Description=descBox3.Text, Source=codeBox3.Text})
		NewScriptPopup.Visible=false
		Funcs.RefreshSavedScripts(sbox2.Text)
	end)
end

do
	MkPad(6,6,6,6,MusicContent)
	local ml = MkList(Enum.FillDirection.Vertical, 6, MusicContent)

	local controlsHolder = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,0,0,130), MusicContent)
	controlsHolder.BackgroundTransparency = 1
	local chl = MkList(Enum.FillDirection.Vertical, 4, controlsHolder)

	local nowPlayingBox = MkFrame(BG2, UDim2.new(1,0,0,44), controlsHolder)
	MkPad(6,6,4,4,nowPlayingBox)
	local npTitle = MkLabel("No song playing", GothamBold, 12, WHITE, nowPlayingBox)
	npTitle.Size = UDim2.new(1,0,0,16)
	npTitle.TextXAlignment = Enum.TextXAlignment.Center
	UI.NowPlayingLabel = npTitle

	local npSub = MkLabel("Place audio files in Lucid/Music/", GothamMed, 10, SUBTEXT, nowPlayingBox)
	npSub.Position = UDim2.new(0,0,0,16)
	npSub.Size = UDim2.new(1,0,0,14)
	npSub.TextXAlignment = Enum.TextXAlignment.Center
	UI.NowPlayingSubLabel = npSub

	local sliderBar = MkFrame(BG3, UDim2.new(1,0,0,6), controlsHolder)
	sliderBar.Name = "SliderBar"
	UI.MusicSliderBar = sliderBar
	local sliderFill = MkFrame(ACCENT, UDim2.new(0,0,1,0), sliderBar)
	sliderFill.Name = "SliderFill"
	UI.MusicSliderFill = sliderFill

	local controlsRow = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,0,0,30), controlsHolder)
	controlsRow.BackgroundTransparency = 1

	local function MkCtrlBtn(iconPath, order)
		local b = MkBtn("", GothamBold, 11, TEXT, BG2, controlsRow)
		b.Size = UDim2.new(0,36,1,0)
		b.Position = UDim2.new(0, (order-1)*40, 0, 0)
		local ico = MkImg(Funcs.GetAsset(iconPath), TEXT, b)
		ico.Size = UDim2.new(0,14,0,14) ico.AnchorPoint = Vector2.new(0.5,0.5) ico.Position = UDim2.new(0.5,0,0.5,0)
		return b
	end
	local prevMusicBtn = MkCtrlBtn("Lucid/Assets/Lucid_Previous.png", 1) UI.MusicPrevBtn = prevMusicBtn
	local playMusicBtn = MkCtrlBtn("Lucid/Assets/Lucid_Play.png", 2) UI.MusicPlayBtn = playMusicBtn UI.MusicPlayIcon = playMusicBtn:FindFirstChildOfClass("ImageLabel")
	local nextMusicBtn = MkCtrlBtn("Lucid/Assets/Lucid_Next.png", 3) UI.MusicNextBtn = nextMusicBtn

	local musicListScroll = MkFrame(Color3.fromRGB(0,0,0), UDim2.new(1,0,1,-140), MusicContent)
	musicListScroll.BackgroundTransparency = 1
	local mll = MkList(Enum.FillDirection.Vertical, 3, musicListScroll)
	UI.MusicListScroll = musicListScroll

	local noMusicL = MkLabel("No music found.\nPlace files in Lucid/Music/", GothamMed, 11, SUBTEXT, musicListScroll)
	noMusicL.Size = UDim2.new(1,0,0,30)
	noMusicL.Visible = false
	UI.NoMusicLabel = noMusicL

	local volBox = Instance.new("TextBox") volBox.Text = "1" UI.MusicVolumeBox = volBox
	local spdBox = Instance.new("TextBox") spdBox.Text = "1" UI.MusicSpeedBox = spdBox
	local loopTog = Instance.new("TextButton") UI.MusicLoopToggle = loopTog
	local knob = Instance.new("Frame") UI.MusicSliderKnob = knob
	local curTime = MkLabel("0:00", GothamMed, 10, SUBTEXT, controlsHolder) UI.MusicTimeCurrent = curTime
	local durTime = MkLabel("0:00", GothamMed, 10, SUBTEXT, controlsHolder) UI.MusicTimeDuration = durTime

	function Funcs.UpdateMusicSlider()
		if not MusicSound or not MusicSound.Parent then return end
		local dur = MusicSound.TimeLength
		local pos = MusicSound.TimePosition
		if dur and dur>0 and not MusicSliderDragging then
			local frac = math.clamp(pos/dur, 0, 1)
			sliderFill.Size = UDim2.new(frac, 0, 1, 0)
		end
	end

	function Funcs.LoadAndPlayMusic(index)
		if not MusicFiles or #MusicFiles==0 then return end
		index = ((index-1)%#MusicFiles)+1
		MusicIndex = index
		local filePath = MusicFiles[index]
		if MusicSound then MusicSound:Stop() MusicSound:Destroy() MusicSound=nil end
		local assetId = pcall(LoadAsset, filePath) and LoadAsset(filePath)
		if not assetId then
			UI.NowPlayingLabel.Text = "Load failed"
			return
		end
		MusicSound = Instance.new("Sound")
		MusicSound.SoundId = assetId
		MusicSound.Volume = 1
		MusicSound.PlaybackSpeed = 1
		MusicSound.Parent = Workspace
		MusicSound:Play()
		MusicPlaying = true
		if UI.MusicPlayIcon then UI.MusicPlayIcon.Image = Funcs.GetAsset("Lucid/Assets/Lucid_Pause.png") or "" end
		UI.NowPlayingLabel.Text = Funcs.GetMusicDisplayName(filePath)
		MusicSound.Ended:Connect(function()
			Funcs.LoadAndPlayMusic(MusicIndex+1)
		end)
		Funcs.RefreshMusicList()
	end

	function Funcs.DeleteMusicFile(path)
		if type(path) ~= "string" or path == "" then return end
		if IsFile(path) then DelFile(path) end
		LCBackup.Remove(path)
		if MusicFiles[MusicIndex] == path and MusicSound then
			pcall(function() MusicSound:Stop() MusicSound:Destroy() end)
			MusicSound = nil
			MusicPlaying = false
		end
		Funcs.RefreshMusicList()
		if MusicIndex > #MusicFiles then MusicIndex = math.max(#MusicFiles, 1) end
	end

	function Funcs.RefreshMusicList()
		MusicFiles = Funcs.GetMusicFiles()
		for _, child in ipairs(musicListScroll:GetChildren()) do
			if child~=UI.NoMusicLabel and not child:IsA("UIListLayout") then child:Destroy() end
		end
		if #MusicFiles==0 then
			UI.NoMusicLabel.Visible=true
			return
		end
		UI.NoMusicLabel.Visible = false
		for i, filePath in ipairs(MusicFiles) do
			local dn = Funcs.GetMusicDisplayName(filePath)
			local row = MkBtn("", GothamMed, 11, TEXT, BG2, musicListScroll)
			row.Size = UDim2.new(1,0,0,28)
			MkPad(6,0,0,0,row)
			local ico = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Music.png"), TEXT, row)
			ico.Size = UDim2.new(0,14,0,14) ico.Position = UDim2.new(0,4,0.5,-7)
			local lbl = MkLabel(dn, GothamMed, 11, TEXT, row)
			lbl.Size = UDim2.new(1,-48,1,0) lbl.Position = UDim2.new(0,22,0,0) lbl.TextXAlignment = Enum.TextXAlignment.Left

			local ci = i
			local delPressed = false
			local delB = MkBtn("X", GothamMed, 10, SUBTEXT, BG3, row)
			delB.Name = "MusicDel"
			delB.Position = UDim2.new(1,-24,0.5,-9)
			delB.Size = UDim2.new(0,18,0,18)
			delB.MouseButton1Click:Connect(function()
				delPressed = true
				Funcs.DeleteMusicFile(filePath)
			end)
			row.MouseButton1Click:Connect(function()
				if delPressed then delPressed = false return end
				Funcs.LoadAndPlayMusic(ci)
			end)
		end
	end

	playMusicBtn.MouseButton1Click:Connect(function()
		if not MusicSound or not MusicSound.Parent then
			MusicFiles = Funcs.GetMusicFiles()
			if #MusicFiles>0 then Funcs.LoadAndPlayMusic(MusicIndex) end
			return
		end
		if MusicPlaying then
			MusicSound:Pause()
			MusicPlaying = false
			if UI.MusicPlayIcon then UI.MusicPlayIcon.Image = Funcs.GetAsset("Lucid/Assets/Lucid_Play.png") or "" end
		else
			MusicSound:Resume()
			MusicPlaying = true
			if UI.MusicPlayIcon then UI.MusicPlayIcon.Image = Funcs.GetAsset("Lucid/Assets/Lucid_Pause.png") or "" end
		end
	end)
	prevMusicBtn.MouseButton1Click:Connect(function()
		MusicFiles=Funcs.GetMusicFiles()
		if #MusicFiles>0 then Funcs.LoadAndPlayMusic(MusicIndex-1) end
	end)
	nextMusicBtn.MouseButton1Click:Connect(function()
		MusicFiles=Funcs.GetMusicFiles()
		if #MusicFiles>0 then Funcs.LoadAndPlayMusic(MusicIndex+1) end
	end)
end

do
	MkPad(6,6,6,6,SettingsContent)
	local sl = MkList(Enum.FillDirection.Vertical, 4, SettingsContent)

	local discordRow = MkFrame(BG2, UDim2.new(1,0,0,32), SettingsContent)
	local dIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Discord.png"), WHITE, discordRow)
	dIco.Size = UDim2.new(0,16,0,16) dIco.Position = UDim2.new(0,8,0.5,-8)

	local dLbl = MkLabel("Discord Server", GothamMed, 11, TEXT, discordRow)
	dLbl.Size = UDim2.new(1,-120,1,0) dLbl.Position = UDim2.new(0,30,0,0) dLbl.TextXAlignment = Enum.TextXAlignment.Left

	local discordBtn = MkBtn("", GothamMed, 11, TEXT, BG3, discordRow)
	discordBtn.Size = UDim2.new(0,80,0,24)
	discordBtn.Position = UDim2.new(1,-84,0,4)
	local clipIco = MkImg(Funcs.GetAsset("Lucid/Assets/Lucid_Clipboard.png"), TEXT, discordBtn)
	clipIco.Size = UDim2.new(0,12,0,12) clipIco.Position = UDim2.new(0,4,0.5,-6)
	local clipLbl = MkLabel("Copy", GothamMed, 11, TEXT, discordBtn)
	clipLbl.Size = UDim2.new(1,-16,1,0) clipLbl.Position = UDim2.new(0,16,0,0) clipLbl.TextXAlignment = Enum.TextXAlignment.Center
	discordBtn.MouseButton1Click:Connect(function()
		SetClipboard("https://discord.gg/KS8dBeQm9q")
		clipLbl.Text = "Copied"
		task.delay(1.5, function() clipLbl.Text = "Copy" end)
	end)

	local function MkSettingRow(label, callbackText, callback)
		local row = MkFrame(BG2, UDim2.new(1,0,0,32), SettingsContent)
		local lbl = MkLabel("  "..label, GothamMed, 11, TEXT, row)
		lbl.Size = UDim2.new(1,-90,1,0)
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		local btn = MkBtn(callbackText, GothamMed, 11, TEXT, BG3, row)
		btn.Size = UDim2.new(0,80,0,24)
		btn.Position = UDim2.new(1,-84,0,4)
		btn.MouseButton1Click:Connect(callback)
		return row
	end

	local themes = {"Default Classic", "Midnight", "Amethyst", "Crimson", "Emerald", "Ocean"}
	local themeRow = MkFrame(BG2, UDim2.new(1,0,0,32), SettingsContent)
	local themeLbl = MkLabel("  Theme Preset", GothamMed, 11, TEXT, themeRow)
	themeLbl.Size = UDim2.new(1,-120,1,0)
	themeLbl.TextXAlignment = Enum.TextXAlignment.Left
	local themeBtn = MkBtn(Settings.ThemePreset or "Default Classic", GothamMed, 11, TEXT, BG3, themeRow)
	themeBtn.Size = UDim2.new(0,110,0,24)
	themeBtn.Position = UDim2.new(1,-114,0,4)
	local tIdx = 1
	themeBtn.MouseButton1Click:Connect(function()
		tIdx = tIdx % #themes + 1
		local preset = themes[tIdx]
		themeBtn.Text = preset
		Funcs.ApplyTheme(preset)
	end)

	MkSettingRow("Destroy UI", "Destroy", function()
		LucidLoaded = false
		if MusicSound then pcall(function() MusicSound:Stop() MusicSound:Destroy() end) end
		pcall(function() Screen:Destroy() end)
		pcall(function() ShowBtn:Destroy() end)
		pcall(function() Overlay:Destroy() end)
	end)
end

ShowBtn.MouseButton1Click:Connect(function() Funcs.OpenUI() end)
CloseBtn.MouseButton1Click:Connect(function() Funcs.CloseUI() end)

PageBtns["Home"].BackgroundColor3 = ACCENT
PageContents["Home"].Visible = true

Funcs.InitDefaultScripts()
Funcs.UpdateStats()

coroutine.wrap(function()
	while Screen and Screen.Parent do
		pcall(Funcs.UpdateStats)
		pcall(Funcs.UpdateMusicSlider)
		task.wait(1)
	end
end)()

Players.PlayerRemoving:Connect(function(player)
	if player==Player then
		if MusicSound then MusicSound:Stop() MusicSound:Destroy() end
		Funcs.ClearCache()
	end
end)
pcall(function()
	game:BindToClose(function()
		Funcs.ClearCache()
	end)
end)