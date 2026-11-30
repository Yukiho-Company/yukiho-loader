-- Public Chased bootstrap. The application must already be installed locally.
local bundlePath = "Chased/Chased.luau"
assert(type(isfile) == "function" and type(readfile) == "function", "Chased: local file support is required")
assert(type(loadstring) == "function", "Chased: compilation is unavailable")
assert(isfile(bundlePath), "Chased: install the private build at workspace/Chased/Chased.luau first")
local source = readfile(bundlePath)
assert(type(source) == "string" and #source > 0 and #source <= 16 * 1024 * 1024, "Chased: invalid local build")
assert(source:find("-- Generated from src; do not edit this bundle.", 1, true), "Chased: expected the installed application bundle")
local run, reason = loadstring(source, "@Chased/local")
assert(run, "Chased: local build could not be compiled: " .. tostring(reason))
return run()
