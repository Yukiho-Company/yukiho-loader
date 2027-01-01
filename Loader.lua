-- Yukiho Hub online multi-game loader.
-- Detects game.GameId, reuses already-open menu, verifies per-file integrity, and rolls back on error.
if not game:IsLoaded() then game.Loaded:Wait() end
local BASE = "https://raw.githubusercontent.com/Yukiho-Company/yukiho-loader/main/"
local ROUTES = {
 [3183403065] = {
  id = "anime-adventures",
  name = "Anime Adventures",
  version = "8e915a58b1e24669",
  primary = BASE .. "releases/8e915a58b1e24669/Yukiho.luau",
  fallback = BASE .. "releases/8e915a58b1e24669/Yukiho.luau",
  localFile = "protected/Yukiho.luau",
  expectedBytes = 2069794,
  expectedMarker = "-- Yukiho Hub. Obfuscated keyless application.",
 },
 [7660436108] = {
  id = "anime-crusaders-x",
  name = "Anime Crusaders X",
  version = "98f5442bcc0be87b",
  primary = BASE .. "releases/98f5442bcc0be87b/AnimeCrusadersX.luau",
  fallback = BASE .. "releases/prev/AnimeCrusadersX.luau",
  localFile = "protected/AnimeCrusadersX.luau",
  expectedBytes = 613430,
  expectedMarker = "-- Yukiho Hub. Obfuscated keyless application.",
 },
 [10773435967] = {
  id = "shinobi-origins",
  name = "Shinobi Origins",
  version = "82e6c3f3b91283e5",
  primary = BASE .. "releases/82e6c3f3b91283e5/ShinobiOrigins.luau",
  fallback = BASE .. "releases/prev/ShinobiOrigins.luau",
  localFile = "protected/ShinobiOrigins.luau",
  expectedBytes = 533308,
  expectedMarker = "-- Yukiho Hub. Obfuscated keyless application.",
 },
 [10774764208] = {
  id = "anime-pixel-legends",
  name = "Anime Pixel Legends",
  version = "0e78e154c4290a64",
  primary = BASE .. "releases/0e78e154c4290a64/AnimePixelLegends.luau",
  fallback = BASE .. "releases/prev/AnimePixelLegends.luau",
  localFile = "protected/AnimePixelLegends.luau",
  expectedBytes = 570004,
  expectedMarker = "-- Yukiho Hub. Obfuscated keyless application.",
 },
}
local route = ROUTES[game.GameId]
if not route then
 if type(warn) == "function" then
  warn("[Yukiho Hub] Jogo nao suportado (GameId " .. tostring(game.GameId) .. "). Suportados: Anime Adventures, Anime Crusaders X, Shinobi Origins, Anime Pixel Legends.")
 end
 return nil, "unsupported_game:" .. tostring(game.GameId)
end
local env = (type(getgenv) == "function" and getgenv()) or _G
local boot = env.__YUKIHO_BOOT or env.__CHASED_BOOT or env.__LS_AA_BOOT or {}
if not boot.replace then
 local instances = env.__YUKIHO_GAME_INSTANCES
 if type(instances) == "table" and instances[route.id] then
  return instances[route.id]
 end
 if route.id == "anime-adventures" then
  local current = env.__YUKIHO or env.__CHASED or env.__LS_AA
  if current and current.productName == "Yukiho Hub" then return current end
 end
end
local function verifySource(src, expectedBytes, expectedMarker)
 if type(src) ~= "string" or #src == 0 or #src > 16 * 1024 * 1024 then return nil, "invalid_size" end
 if expectedBytes and expectedBytes > 0 and #src ~= expectedBytes then return nil, "byte_mismatch" end
 if type(expectedMarker) == "string" and expectedMarker ~= "" and not string.find(src, expectedMarker, 1, true) then
  return nil, "marker_missing"
 end
 local chunk, err = loadstring(src, "@Yukiho/" .. route.id)
 if type(chunk) ~= "function" then return nil, "compile_failed:" .. tostring(err) end
 return chunk, nil
end
local function fetchSource(urlOrLocal, isLocal)
 if isLocal then
  if type(readfile) ~= "function" then return false, "readfile_unavailable" end
  return pcall(readfile, urlOrLocal)
 end
 return pcall(function() return game:HttpGet(urlOrLocal) end)
end
local chunk, failErr = nil, nil
if type(boot.localBaseDir) == "string" and boot.localBaseDir ~= "" then
 local okL, srcL = fetchSource(boot.localBaseDir .. route.localFile, true)
 if okL then chunk, failErr = verifySource(srcL, route.expectedBytes, route.expectedMarker) else failErr = tostring(srcL) end
else
 local okP, srcP = fetchSource(route.primary, false)
 if okP then chunk, failErr = verifySource(srcP, route.expectedBytes, route.expectedMarker) else failErr = tostring(srcP) end
 if not chunk and type(route.fallback) == "string" and route.fallback ~= "" and route.fallback ~= route.primary then
  local okF, srcF = fetchSource(route.fallback, false)
  if okF then chunk, failErr = verifySource(srcF, 0, route.expectedMarker) else failErr = tostring(srcF) end
 end
end
assert(type(chunk) == "function", "Yukiho Hub (" .. route.name .. "): " .. tostring(failErr or "download_unavailable"))
local started, result = pcall(chunk)
assert(started, "Yukiho Hub (" .. route.name .. "): application could not start (" .. tostring(result) .. ")")
if type(result) == "table" then
 env.__YUKIHO_GAME_INSTANCES = type(env.__YUKIHO_GAME_INSTANCES) == "table" and env.__YUKIHO_GAME_INSTANCES or {}
 env.__YUKIHO_GAME_INSTANCES[route.id] = result
end
return result
