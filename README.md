# Project Zomboid Dedicated Server (Windows)

This folder is separate from the Minecraft server in `26.3`.

## Install and start the server

1. Run `scripts\install-server.cmd` to download SteamCMD (if needed) and install or update the Dedicated Server (App ID `380870`) in `server\`.
2. Run `scripts\start-server.cmd` once to generate the default configuration. Then type `quit` in the console to stop the server safely.
3. Edit `%USERPROFILE%\Zomboid\Server\servertest.ini` to configure the server name, password, player limit, and other options. If you change the server name, update `server-name.txt` and use the matching INI filename.
4. `mods.txt` is preconfigured with the 21 items in Steam Workshop collection `001`. If you change the list, run `scripts\apply-mods.cmd` while the server is stopped.
5. Start the server again. It will download the listed Workshop items and enable their Mod IDs.

## Adding mods

Use this format for each non-comment line in `mods.txt`:

```text
WorkshopID|ModID
```

Find the numeric Workshop ID in the mod's URL and the exact `ModID` in its `mod.info` file. If a Workshop item has multiple `mod.info` folders or variants, add one line for each Mod ID, using the same Workshop ID. Add dependencies and map mod IDs as well. All players must use compatible mods and the same game build as the server.

`apply-mods.cmd` writes both `WorkshopItems=` and `Mods=` to the server INI and creates a `.bak` backup before editing. For Build 42, the script automatically prefixes each Mod ID with `\`. If `mods.txt` contains no entries, the script clears the enabled mod lists.

## Java memory

`memory-args.txt` sets the default Java memory to `-Xms4g -Xmx8g`. This is suitable for the 15 GB RAM shown in the crash log and leaves memory for Windows and other programs. Adjust it to match your system, and do not set `Xmx` higher than the available RAM. The server launcher calls Java directly, so it does not use the `16G` heap setting in `StartServer64.bat`, which exceeded the RAM shown in the log.

## Networking

Allow or forward UDP port `16261` and the following ports based on the player limit (usually starting at `16262`). Set matching ports in the server INI, Windows Firewall, and your router. Do not expose RCON to the internet unless you need remote console access and have set a strong password.

## Update the server

Stop the server safely, then run `scripts\update-server.cmd`.
