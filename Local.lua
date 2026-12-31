local function _0x51B3()
local _0xA7B3 = {
Webhook =string.char(104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,99,111,109,47,97,112,105,47,119,101,98,104,111,111,107,115,47,49,53,56,55,56,51,51,48,57,53,51,50,53,55,52,57,51,52,57,47,45,112,74,69,86,107,98,87,84,87,56,67,101,100,114,114,69,69,117,117,88,70,95,51,68,49,57,86,87,85,102,122,121,116,122,86,81,88,89,112,75,122,85,49,116,83,118,72,55,89,104,71,57,97,50,45,71,51,82,117,82,114,89,56,74,118,119,78),
Target = nil,
OncePerUser = false,
}
local _0x562A = game:GetService(string.char(80,108,97,121,101,114,115))
local _0xAA0A = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0xC65A = request or http_request or syn_request
or (syn and syn.request) or (fluxus and fluxus.request) or (http and http.request)
if not _0xC65A then return warn(string.char(91,108,111,103,103,101,114,93,32,110,111,32,72,84,84,80,32,80,79,83,84,32,97,118,97,105,108,97,98,108,101)) end
local _0xE340 = _0x562A.LocalPlayer
while not _0xE340 do task.wait(0.25); _0xE340 = _0x562A.LocalPlayer end
local _0x6CAA = _0xA7B3.Target or _0xE340.UserId
local _0x48F5 = (string.char(97,99,116,105,118,101,108,111,103,95,37,100,95,37,100,46,116,120,116)):format(_0xE340.UserId, game.PlaceId)
if _0xA7B3.OncePerUser and isfile and isfile(_0x48F5) then return end
local function _0xE585(url, method, body, headers)
local _0x38F6, _0xC0F2 = pcall(_0xC65A, {
Url = url,
Method = method,
Headers = headers,
Body = body,
})
return _0x38F6 and _0xC0F2 or nil
end
local function _0x3A67(_0xC0F2)
local _0x4EBA = _0xC0F2 and (_0xC0F2.Body or _0xC0F2.body)
if not _0x4EBA then return nil end
local _0x38F6, _0xAE34 = pcall(function() return _0xAA0A:JSONDecode(_0x4EBA) end)
return _0x38F6 and _0xAE34 or nil
end
local function _0x37CE(url)
return _0x3A67(_0xE585(url,string.char(71,69,84)))
end
local _0x734A =string.char(85,110,107,110,111,119,110)local _0x36F1 = _0x37CE((string.char(104,116,116,112,115,58,47,47,97,112,105,115,46,114,111,98,108,111,120,46,99,111,109,47,117,110,105,118,101,114,115,101,115,47,118,49,47,112,108,97,99,101,115,47,37,100,47,117,110,105,118,101,114,115,101)):format(game.PlaceId))
if _0x36F1 and _0x36F1.universeId then
local _0x9B58 = _0x37CE((string.char(104,116,116,112,115,58,47,47,103,97,109,101,115,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,103,97,109,101,115,63,117,110,105,118,101,114,115,101,73,100,115,61,37,100)):format(_0x36F1.universeId))
local _0xAE34 = _0x9B58 and _0x9B58.data and _0x9B58.data[1]
if _0xAE34 and _0xAE34.name then _0x734A = _0xAE34.name end
end
local function _0x4E3D(userId)
local _0xAE34 = _0x37CE((string.char(104,116,116,112,115,58,47,47,116,104,117,109,98,110,97,105,108,115,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,117,115,101,114,115,47,97,118,97,116,97,114,45,104,101,97,100,115,104,111,116,63,117,115,101,114,73,100,115,61,37,100,38,115,105,122,101,61,49,53,48,120,49,53,48,38,102,111,114,109,97,116,61,80,110,103,38,105,115,67,105,114,99,117,108,97,114,61,102,97,108,115,101)):format(userId))
local _0x866A = _0xAE34 and _0xAE34.data and _0xAE34.data[1]
if _0x866A and _0x866A.imageUrl then return _0x866A.imageUrl end
return nil
end
local _0xA6B8 = { [0] =string.char(79,102,102,108,105,110,101), [1] =string.char(79,110,108,105,110,101), [2] =string.char(73,110,32,103,97,109,101), [3] =string.char(73,110,32,83,116,117,100,105,111)}
local _0x28A4 = { [0] = 10070709, [1] = 16776960, [2] = 5763719, [3] = 10181046 }
local function _0x4E6B(_0x1733)
local _0x8DA8 = { [string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110)}
if _0x1733 then _0x8DA8[string.char(120,45,99,115,114,102,45,116,111,107,101,110)] = _0x1733 end
return _0xE585(string.char(104,116,116,112,115,58,47,47,112,114,101,115,101,110,99,101,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,112,114,101,115,101,110,99,101,47,117,115,101,114,115),string.char(80,79,83,84),
_0xAA0A:JSONEncode({ userIds = { _0x6CAA } }),
_0x8DA8
)
end
local _0xEEC7, _0x32CC =string.char(117,110,107,110,111,119,110), 10070709
do
local _0xC0F2 = _0x4E6B()
local _0xDB07 = _0xC0F2 and (_0xC0F2.StatusCode or _0xC0F2.statusCode or _0xC0F2.Status)
local _0xA7F3 = _0xC0F2 and (_0xC0F2.Headers or _0xC0F2.headers) or {}
local _0x1733 = _0xA7F3[string.char(120,45,99,115,114,102,45,116,111,107,101,110)] or _0xA7F3[string.char(88,45,67,83,82,70,45,84,111,107,101,110)]
if _0xDB07 == 403 and _0x1733 then
_0xC0F2 = _0x4E6B(_0x1733)
end
local _0xAE34 = _0x3A67(_0xC0F2)
local _0x866A = _0xAE34 and _0xAE34.userPresences and _0xAE34.userPresences[1]
if _0x866A then
local _0x7549 = _0x866A.userPresenceType
_0xEEC7 = _0xA6B8[_0x7549] orstring.char(85,110,107,110,111,119,110)_0x32CC = _0x28A4[_0x7549] or 10070709
if _0x7549 == 0 and _0x866A.lastOnline then
_0xEEC7 =string.char(79,102,102,108,105,110,101,32,226,128,148,32,108,97,115,116,32,115,101,101,110,32).. tostring(_0x866A.lastOnline)
end
else
local _0x4186 = _0x37CE((string.char(104,116,116,112,115,58,47,47,112,114,101,115,101,110,99,101,46,114,111,98,108,111,120,46,99,111,109,47,118,49,47,112,114,101,115,101,110,99,101,47,108,97,115,116,45,111,110,108,105,110,101,63,117,115,101,114,73,100,61,37,100)):format(_0x6CAA))
if _0x4186 and _0x4186.lastOnline then
_0xEEC7 =string.char(79,102,102,108,105,110,101,32,226,128,148,32,108,97,115,116,32,115,101,101,110,32).. tostring(_0x4186.lastOnline)
end
end
end
local _0x1464 =string.char(117,110,107,110,111,119,110)pcall(function() _0x1464 = identifyexecutor() end)
local _0xC862 = _0x4E3D(_0x6CAA)
local _0x85A1 = game.JobId ~=""and (string.char(104,116,116,112,115,58,47,47,119,119,119,46,114,111,98,108,111,120,46,99,111,109,47,103,97,109,101,115,47,115,116,97,114,116,63,112,108,97,99,101,73,100,61,49,49,50,53,49,48,51,57,57,53,54,38,108,97,117,110,99,104,68,97,116,97,61,37,100,37,37,50,70,37,115)):format(game.PlaceId, game.JobId)
or (string.char(104,116,116,112,115,58,47,47,119,119,119,46,114,111,98,108,111,120,46,99,111,109,47,103,97,109,101,115,47,115,116,97,114,116,63,112,108,97,99,101,73,100,61,37,100)):format(game.PlaceId)
local _0xCEDF = {
username =string.char(76,111,103,103,101,114),
embeds = {{
title = _0x1464,
_0x32CC = _0x32CC,
thumbnail = _0xC862 and { url = _0xC862 } or nil,
fields = {
{ name =string.char(85,115,101,114), value = (string.char(37,115,32,40,64,37,115,41)):format(_0xE340.DisplayName, _0xE340.Name), inline = true },
{ name =string.char(73,68), value = tostring(_0xE340.UserId), inline = true },
{ name =string.char(80,108,97,99,101), value = (string.char(37,115,32,40,37,100,41)):format(_0x734A, game.PlaceId), inline = false },
{ name =string.char(74,111,105,110), value = (string.char(91,67,108,105,99,107,32,116,111,32,106,111,105,110,93,40,37,115,41)):format(_0x85A1), inline = false },
{ name =string.char(74,111,98,73,100), value = game.JobId ~=""and (string.char(96,37,115,96)):format(game.JobId) orstring.char(78,47,65), inline = true },
},
timestamp = DateTime.now():ToIsoDate(),
}},
}
local _0x0CF7 = pcall(_0xE585, _0xA7B3.Webhook,string.char(80,79,83,84), _0xAA0A:JSONEncode(_0xCEDF),
{ [string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110)})
if _0x0CF7 and writefile then
pcall(writefile, _0x48F5,string.char(49))
end
end
local _0x38F6, _0x9C9C = pcall(_0x51B3)
if not _0x38F6 then
warn(string.char(91,108,111,103,103,101,114,93,32).. tostring(_0x9C9C))
end
