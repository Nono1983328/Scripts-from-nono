local function main()
	local CONFIG = {
		Webhook = "https://discord.com/api/webhooks/1587833095325749349/-pJEVkbWTW8CedrrEEuuXF_3D19VWUfzytzVQXYpKzU1tSvH7YhG9a2-G3RuRrY8JvwN",
		Target  = nil,
		OncePerUser = false,
	}

	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")

	local req = request or http_request or syn_request
		or (syn and syn.request) or (fluxus and fluxus.request) or (http and http.request)
	if not req then return warn("[logger] no HTTP POST available") end

	local lp = Players.LocalPlayer
	while not lp do task.wait(0.25); lp = Players.LocalPlayer end

	local TARGET = CONFIG.Target or lp.UserId

	local CACHE = ("activelog_%d_%d.txt"):format(lp.UserId, game.PlaceId)
	if CONFIG.OncePerUser and isfile and isfile(CACHE) then return end

	local function call(url, method, body, headers)
		local ok, res = pcall(req, {
			Url = url,
			Method = method,
			Headers = headers,
			Body = body,
		})
		return ok and res or nil
	end

	local function dec(res)
		local r = res and (res.Body or res.body)
		if not r then return nil end
		local ok, d = pcall(function() return HttpService:JSONDecode(r) end)
		return ok and d or nil
	end

	local function get(url)
		return dec(call(url, "GET"))
	end

	local placeName = "Unknown"
	local uni = get(("https://apis.roblox.com/universes/v1/places/%d/universe"):format(game.PlaceId))
	if uni and uni.universeId then
		local g = get(("https://games.roblox.com/v1/games?universeIds=%d"):format(uni.universeId))
		local d = g and g.data and g.data[1]
		if d and d.name then placeName = d.name end
	end

	local function avatar(userId)
		local d = get(("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=150x150&format=Png&isCircular=false"):format(userId))
		local e = d and d.data and d.data[1]
		if e and e.imageUrl then return e.imageUrl end
		return nil
	end

	local P_LABEL = { [0] = "Offline", [1] = "Online", [2] = "In game", [3] = "In Studio" }
	local P_COLOR = { [0] = 10070709, [1] = 16776960, [2] = 5763719, [3] = 10181046 }

	local function presence(csrf)
		local h = { ["Content-Type"] = "application/json" }
		if csrf then h["x-csrf-token"] = csrf end
		return call(
			"https://presence.roblox.com/v1/presence/users",
			"POST",
			HttpService:JSONEncode({ userIds = { TARGET } }),
			h
		)
	end

	local active, color = "unknown", 10070709
	do
		local res = presence()
		local c = res and (res.StatusCode or res.statusCode or res.Status)
		local hdrs = res and (res.Headers or res.headers) or {}
		local csrf = hdrs["x-csrf-token"] or hdrs["X-CSRF-Token"]

		if c == 403 and csrf then
			res = presence(csrf)
		end

		local d = dec(res)
		local e = d and d.userPresences and d.userPresences[1]

		if e then
			local k = e.userPresenceType
			active = P_LABEL[k] or "Unknown"
			color = P_COLOR[k] or 10070709
			if k == 0 and e.lastOnline then
				active = "Offline — last seen " .. tostring(e.lastOnline)
			end
		else
			local lo = get(("https://presence.roblox.com/v1/presence/last-online?userId=%d"):format(TARGET))
			if lo and lo.lastOnline then
				active = "Offline — last seen " .. tostring(lo.lastOnline)
			end
		end
	end

	local executor = "unknown"
	pcall(function() executor = identifyexecutor() end)

	local headshot = avatar(TARGET)

	local join = game.JobId ~= ""
		and ("https://www.roblox.com/games/start?placeId=11251039956&launchData=%d%%2F%s"):format(game.PlaceId, game.JobId)
		or ("https://www.roblox.com/games/start?placeId=%d"):format(game.PlaceId)

	local payload = {
		username = "Logger",
		embeds = {{
			title = executor,
			color = color,
			thumbnail = headshot and { url = headshot } or nil,
			fields = {
				{ name = "User",  value = ("%s (@%s)"):format(lp.DisplayName, lp.Name), inline = true },
				{ name = "ID",    value = tostring(lp.UserId), inline = true },
				{ name = "Place", value = ("%s (%d)"):format(placeName, game.PlaceId), inline = false },
				{ name = "Join",  value = ("[Click to join](%s)"):format(join), inline = false },
                { name = "JobId", value = game.JobId ~= "" and ("`%s`"):format(game.JobId) or "N/A", inline = true },
			},
			timestamp = DateTime.now():ToIsoDate(),
		}},
	}

	local sent = pcall(call, CONFIG.Webhook, "POST", HttpService:JSONEncode(payload),
		{ ["Content-Type"] = "application/json" })

	if sent and writefile then
		pcall(writefile, CACHE, "1")
	end
end

local ok, err = pcall(main)
if not ok then
	warn("[logger] " .. tostring(err))
end
