-- Chased online keyless loader. No local application file is required.
assert(game.GameId==3183403065,"Chased: open Anime Adventures")
local env=getgenv()
local boot=env.__CHASED_BOOT or env.__LS_AA_BOOT or {}
if env.__CHASED and not boot.replace then return env.__CHASED end
local ok,source=pcall(function()return game:HttpGet("https://raw.githubusercontent.com/LS-Corporation/chased-loader/main/releases/27ba0c2c3dc97f0d/Chased.luau")end)
assert(ok and type(source)=="string"and #source>0,"Chased: download unavailable; try again later")
assert(#source<=16*1024*1024,"Chased: invalid download size")
local chunk=loadstring(source,"@Chased/online")
assert(type(chunk)=="function","Chased: invalid download")
local started,result=pcall(chunk)
assert(started,"Chased: application could not start; use a supported executor")
return result
