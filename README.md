# Chased loader

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/LS-Corporation/chased-loader/main/Loader.lua"))()
```

This public repository contains only a generic bootstrap. The Chased application, development sources, credentials and account state are not included.

The private application must already be installed at `Chased/Chased.luau` inside the executor workspace. The host supplies that file through its private installation process. This URL alone does not install or update the application on a new PC. The bootstrap performs no secondary download and sends no account data.

Loading Chased uses its normal profile/boot behavior; this loader does not add a key/license system.
