# IGCN S9 port S22: ready to run

A ready-to-run MU Online Season 22 server for testing. Everything is already built; you only set up the database and start it.

The source code is in [IGCN-S9-port-S22](https://github.com/M4NU31/IGCN-S9-port-S22). What changed in each release is in [CHANGELOG.md](CHANGELOG.md).

## What is here

| Folder | What |
|---|---|
| `Server` | The servers, their settings (`IGCData`) and `StartServers.bat` |
| `Database` | The scripts that create the database tables |
| `Client` | `IGC.dll`, the file that goes into your Season 22 game folder |

The game client itself is not included: you need your own Season 22 client.

## What you need

- Windows 10 or 11.
- Microsoft SQL Server (the free Express edition is enough) and SQL Server Management Studio.
- The Microsoft Visual C++ Redistributable 2015-2022, both the **x64** version (servers) and the **x86** version (game).
- A Season 22 game client.

## Setup

### 1. Database

1. In SQL Server Management Studio, create four empty databases: `MuOnlineS22`, `EventsS22`, `RankingS22` and `BattleCoreS22`.
2. Open each script in `Database` and run it: `MuOnlineS22_schema.sql`, `EventsS22_schema.sql`, `RankingS22_schema.sql`, `BattleCoreS22_schema.sql`.
3. Create a SQL login with access to the four databases.
4. Open `Server\1. DataServer\config.ini` and put that login in `User` and `Pass` (the file says `YOUR_SQL_PASSWORD`). If SQL Server is not on the same PC, or uses a named instance such as `.\SQLEXPRESS`, change `SQLServerName` too.

### 2. Start the servers

Run `Server\StartServers.bat`. It opens the DataServer, ConnectServer, ChatServer and the four game servers (Regular, Siege, Market, Instance). Keep all of them open while you play.

### 3. Game client

1. Copy `Client\IGC.dll` into your game folder, replacing the old one.
2. Set the client to connect to `127.0.0.1` on port `44406`.

That's it for playing on the same PC as the server.

## Playing from other PCs

The package is set to `127.0.0.1`, which only works on the server's own PC. For other players, replace `127.0.0.1` with the server's network IP (LAN or public) in:

- `Server\IGCData\MapServerInfo.xml`: every `<Server ... IP="...">` line.
- `Server\2. ConnectServer\ServerList.xml`: every `<Server ... IP="...">` line.
- `Server\1. DataServer\config.ini`: `ChatServerIP`.
- The game client: the address it connects to.

Then allow these TCP ports in Windows Firewall: 44406, 57900, 57912, 57914, 57915 and 57980. Restart the servers after any change.

## Legal

Unofficial project, not affiliated with Webzen or IGCN. See [NOTICE.md](NOTICE.md).
