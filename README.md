# Yukiho Hub

![Yukiho Hub](assets/yukiho-icon.png)

Yukiho Hub brings account presets, unit management, macros and gameplay controls together in a clean interface for several Roblox anime games.

## Supported games

- Anime Adventures
- Anime Crusaders X
- Shinobi Origins
- Anime Pixel Legends

The same loader detects the current game and opens the matching menu.

## Features

- Organized navigation for Macro, Auto Play, Join, Priority, Game, Lobby, Webhook, Misc and Settings.
- Configurable account goals, automatic team preparation and path-based placement.
- Saved profiles, appearance settings and a draggable circular launcher.
- Hub integration and configurable Discord notifications.

## Quick start

Open one of the supported games in Potassium and execute:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Yukiho-Company/yukiho-loader/main/Loader.lua"))()
```

The online loader downloads the application. No key or manually copied application file is required. Restart the Roblox session before testing an updated release if Yukiho is already loaded.

## Local use

An existing local installation remains supported: run **Yukiho.luau** in Potassium's Scripts list to load `Yukiho/Yukiho.luau` from the executor workspace.

The application and development documentation are maintained in the private [Yukiho Hub repository](https://github.com/Yukiho-Company/yukiho-hub).

## Repository notes

Earlier packaged releases are retained here for version history. Technical information about the packaging tool is separated into [third-party tooling notices](docs/THIRD-PARTY-TOOLS.md).
