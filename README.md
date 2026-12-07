# IGCN S9 port S22: ready to run

A ready-to-run MU Online server for testing: the Season 9 server files (IGCN) ported to Season 22. Everything is already built; you only set up the database and start it.

The source code is in [M4NU31-IGCN-S9-port-S22](https://github.com/M4NU31/M4NU31-IGCN-S9-port-S22). What changed in each release is in [CHANGELOG.md](CHANGELOG.md).

## What is here

| Folder | What |
|---|---|
| `Server` | The servers, their settings (`IGCData`) and `StartServers.bat` |
| `Database` | The scripts that create the database tables |

## Downloads

The game client and the client editor are too big for GitHub, so they are on Google Drive:

- **Game client** (Season 22, ready to play): https://drive.google.com/file/d/1Z-5lIkRX8leXwRhQb7kf95M_N2ZcoiTg/view?usp=sharing
- **Sephirot Core Client Editor** (sets the server IP and the client settings): https://drive.google.com/file/d/18t5eR_dZZRGpVEYsnNMWFIAY0a2U_aId/view?usp=sharing

## What you need

- Windows 10 or 11.
- Microsoft SQL Server (the free Express edition is enough) and SQL Server Management Studio.
- The Microsoft Visual C++ Redistributable 2015-2022, both the **x64** version (servers) and the **x86** version (game).
- The game client and the client editor (see Downloads).

## Setup

### 1. Database

1. In SQL Server Management Studio, create four empty databases: `MuOnlineS22`, `EventsS22`, `RankingS22` and `BattleCoreS22`.
2. Open each script in `Database` and run it: `MuOnlineS22_schema.sql`, `EventsS22_schema.sql`, `RankingS22_schema.sql`, `BattleCoreS22_schema.sql`.
3. Create a SQL login with access to the four databases.
4. Open `Server\1. DataServer\config.ini` and put that login in `User` and `Pass` (the file says `YOUR_SQL_PASSWORD`). If SQL Server is not on the same PC, or uses a named instance such as `.\SQLEXPRESS`, change `SQLServerName` too.

### 2. Start the servers

Run `Server\StartServers.bat`. It opens the DataServer, ConnectServer, ChatServer and the four game servers (Regular, Siege, Market, Instance). Keep all of them open while you play.

### 3. Game client

1. Download the game client (see Downloads) and unzip it anywhere.
2. Start the game with `main.exe`. It already connects to `127.0.0.1` on port `44406`, which is right when the server runs on the same PC.

That's it for playing on the same PC as the server.

### Client editor

Use the Sephirot Core Client Editor to change the client without touching its files by hand:

1. Download it (see Downloads) and start `SephirotCoreClientEditor.exe`. Nothing to install.
2. On **Home**, pick the game client folder (the one with `main.exe`).
3. **Connection & Identity**: the server IP and port the client connects to.
4. **Client Settings**: window size, language, font and the other client options.

Close the game before saving: it reads these files only when it starts.

## Playing from other PCs

Everything is set to `127.0.0.1`, which only works when the game runs on the server's own PC. For players on other PCs, put the server's network IP (LAN, or public for players over the internet) in these places:

| Where | What to change |
|---|---|
| `Server\IGCData\MapServerInfo.xml` | `IP="..."` on every `<Server Code=...>` line (Regular, Market, Arca, Siege, Instance, BattleCore) |
| `Server\2. ConnectServer\ServerList.xml` | `IP="..."` on every `<Server Code=...>` line |
| `Server\1. DataServer\config.ini` | `ChatServerIP` |
| The game client | the server IP, with the client editor (Connection & Identity) |

**Leave these at `127.0.0.1`.** They are how the servers talk to each other, and they all run on the same PC:

- `GameServer.ini` in each GameServer folder: `JoinServerIP`, `DataServerIP`, `ExDBIP`, `ConnectServerIP`.
- `Server\3. ChatServer\ChatServer.ini`: `IP` under `[ExDB]`. Also leave `ListenIP = 0.0.0.0` as it is (it means "listen on every network card").
- `Server\1. DataServer\AllowedIPList.xml`.

Then allow these TCP ports in Windows Firewall: 44406, 57900, 57912, 57914, 57915 and 57980. For players over the internet, forward the same ports on your router to the server's PC. Restart the servers after any change.

## Community

Questions, bug reports and news: [Discord](https://discord.sephirotcore.com).

## Legal

Unofficial project, not affiliated with Webzen or IGCN. See [NOTICE.md](NOTICE.md).
