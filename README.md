# Project Zomboid Dedicated Server (Windows)

This folder is separate from the Minecraft server in `26.3`.

## Install and start

1. Run `scripts\install-server.cmd`. It downloads SteamCMD if needed and installs/updates dedicated server app `380870` into `server\`.
2. Run `scripts\start-server.cmd` once to create the default config, then type `quit` in the server console to stop cleanly.
3. Edit `%USERPROFILE%\Zomboid\Server\servertest.ini` for the server name, password, player limit, and other settings. Change `server-name.txt` and the matching INI filename if you want a different server name.
4. Add mods in `mods.txt`, then run `scripts\apply-mods.cmd` while the server is stopped.
5. Start again. The server downloads the listed Workshop items and enables the matching Mod IDs.

## Adding mods

Each non-comment line in `mods.txt` must use:

```text
WorkshopID|ModID
```

Get the numeric Workshop ID from the item's URL. Get the exact `ModID` from the mod's `mod.info` file. For mods with multiple `mod.info` folders/build variants, add one line for each Mod ID while keeping the Workshop ID the same. Dependencies and map mods also need their IDs listed. Every player must use compatible mods and the same game build as the server.

`apply-mods.cmd` writes both `WorkshopItems=` and `Mods=` in the server INI and creates a `.bak` copy before editing. An empty `mods.txt` clears the enabled mod lists.

## Network

Allow/forward UDP `16261` and the following port(s) for the configured player limit (commonly `16262` onward). Configure the matching ports in the server INI and Windows Firewall/router. Do not expose RCON unless you set a strong password and need remote console access.

## Update

Stop the server cleanly, then run `scripts\update-server.cmd`.
