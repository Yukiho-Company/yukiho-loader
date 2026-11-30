# Chased

Open Anime Adventures in a compatible executor, then run:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/LS-Corporation/chased-loader/main/Loader.lua"))()
```

No key, subscription or manually copied application file is required for this release. The entry downloads the obfuscated application from this repository. Internet access is required; Potassium was used for validation. Local settings and macro files are created by Chased as needed and are separate from the downloaded application.

Anyone with the loader URL can execute this build. No keys or friend-only access controls. The original source, account data and credentials are excluded; the obfuscated executable is downloadable and can be analyzed. Obfuscation is not a guarantee against copying.

Based on Prometheus by Elias Oelschner, https://github.com/prometheus-lua/Prometheus

Locally built with pinned revision a98c50165f2a53f6d765a82eee60dfea53803445.

## Updates and future licensing

The entry URL stays the same when a new application release is published. Re-execute it in a fresh game session to load an update; executing it while Chased is already loaded reuses the active instance.

Luarmor is not enabled. A future migration can replace the loader's destination after subscription setup and testing, and may require a user key. Such a migration cannot revoke copies of this freely distributed release.

## Validation

The obfuscated modules passed 72 native suites containing 1,556 cases and ten loader failure/success fixtures. HTTP initialization and UI creation passed with local application-file reads blocked, followed by restoration of the original build. See release.json for the status of public HTTP, teleport and second-computer verification.
