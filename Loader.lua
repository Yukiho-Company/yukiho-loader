-- Yukiho Hub online loader. No preinstalled application or key is required.
assert(game.GameId==3183403065,"Yukiho Hub: open Anime Adventures")
local env=getgenv()
local boot=env.__YUKIHO_BOOT or env.__CHASED_BOOT or env.__LS_AA_BOOT or {}
local current=env.__YUKIHO or env.__CHASED or env.__LS_AA
if current and current.productName=="Yukiho Hub"and not boot.replace then return current end
local ok,source=pcall(function()return game:HttpGet("https://raw.githubusercontent.com/Yukiho-Company/yukiho-loader/main/releases/64c8be85383a14c1/Yukiho.luau")end)
assert(ok and type(source)=="string"and #source>0,"Yukiho Hub: download unavailable; try again later")
assert(#source<=16*1024*1024,"Yukiho Hub: invalid download size")
local chunk=loadstring(source,"@Yukiho/online")
assert(type(chunk)=="function","Yukiho Hub: invalid download")
local started,result=pcall(chunk)
assert(started,"Yukiho Hub: application could not start; use a supported executor")
return result
