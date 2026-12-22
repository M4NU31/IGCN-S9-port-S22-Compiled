# IGC.DiscordBot

Discord bot for the Season 22 (IGCN) server suite. It is a separate program with the same window as the other servers (state band, colored log, status bar and File / Options / Help menus). It reads the game database and the event schedules in IGCData and posts status, rankings, events and notifications to the Discord channels you configure. Every community uses its own Discord application: the token and the IDs are in configuration files, never in the executable.

The Spanish README (README_ES.md) is the primary one.

## Files

| File | Purpose |
|---|---|
| IGC.DiscordBot.exe | The bot |
| DiscordBot.ini | Main configuration (token, IDs, database, channels, features) |
| DiscordBot_texts_es.ini | Message texts (Spanish). DiscordBot_texts_en.ini is the English version |
| DiscordBot_notifications.ini | GameServer log folders and rules that turn log lines into notifications |
| sql\IGC_DiscordLink.sql | Creates the two tables used for account linking |
| DiscordLink.ini | Settings of the GameServer command /discord (goes next to each IGC.GameServer.exe) |
| Commands_DiscordLink.txt | Line to add to Commands.ini (optional, the default command is already /discord) |
| GameServer\IGC.GameServer.exe | GameServer built with the /discord command (staged only, not installed) |

## 1. Create the Discord application

1. Open https://discord.com/developers/applications and sign in.
2. Click **New Application**, give it a name and accept.
3. In **General Information** copy the **Application ID** (ApplicationId).
4. Go to **Bot**, click **Reset Token** and copy the token (Token). **Keep it private.** If it leaks, generate a new one.
5. No privileged intent (Presence, Server Members, Message Content) is needed: the bot only uses slash commands and components.
6. Go to **OAuth2 -> URL Generator**:
   - Scopes: **bot** and **applications.commands**.
   - Bot Permissions: **View Channels**, **Send Messages**, **Embed Links**, **Read Message History**, **Manage Nicknames** and **Manage Roles** (the last two only for the nickname / linked role).
   - Or use this URL with your Application ID:
     https://discord.com/oauth2/authorize?client_id=YOUR_APPLICATION_ID&scope=bot%20applications.commands&permissions=402738176
7. Open the URL, choose your Discord server and authorize.
8. In **Server Settings -> Roles**, move the bot role above the members and above the linked role, otherwise Discord refuses nickname and role changes. The bot cannot change the server owner's nickname.

## 2. Get the IDs

1. In Discord open **User Settings -> Advanced** and enable **Developer Mode**.
2. Right click the server -> **Copy Server ID**: GuildId.
3. Right click a channel -> **Copy Channel ID**: the channels in [Channels] and [Notifications].
4. Right click a role -> **Copy Role ID**: LinkedRoleId.

## 3. Database

The bot connects through ODBC to the same SQL Server as the DataServer.

- Driver, Server, Database, User and Password are in [Database]. Use the same database as the DataServer's CharacterDB (for example MuOnlineS22).
- For Windows authentication leave User empty and set TrustedConnection = 1.
- For account linking run **sql\IGC_DiscordLink.sql** once on that database. It only creates IGC_DiscordLink and IGC_DiscordLinkCode.
- Game data is only read (SELECT). The bot only writes to its own two tables.
- Recommended: create a dedicated SQL login for the bot with the permissions at the end of the script.

## 4. DiscordBot.ini

| Section | Key | Description |
|---|---|---|
| [Discord] | Token, ApplicationId, GuildId | Your Discord application |
| [Server] | Name, IGCDataPath, TextsFile | Server name, data folder (default ..\IGCData), texts file |
| [Database] | Driver, Server, Database, User, Password, TrustedConnection | SQL connection |
| [Channels] | Status, Rankings, EventsPanel, Logs | Status embed (edited in place), ranking message, upcoming events panel (all set with /estado, /top, /eventos); Logs is no longer used for link updates (see [Notifications] links) |
| [Notifications] | events, bosses, announcements, ... | One channel per type. ID or ID|0 to disable. You can add your own types and use them in the rules |
| [Features] | Presence, StatusEmbed, Commands, EventAnnouncements, RankingMessage, LogNotifications, AccountLink, NicknameSync, LinkedRole, ResetsEnabled | Enable each feature (1/0). ResetsEnabled = 0 hides resets everywhere |
| [Intervals] | ...Seconds | Refresh intervals. ReconnectMinSeconds / ReconnectMaxSeconds: reconnect backoff |
| [Presence] | Type, Text | Bot status "N players online" |
| [Status] | ServerN | Servers checked by TCP: Name=host:port |
| [Top] | Count, Sort, AddMasterLevel | Ranking size, sort (level, resets, grandresets), add master level |
| [Events] | AnnounceMinutesBefore, UpcomingCount, EventN | Announcements, /eventos lines, schedule files |
| [Link] | CodeLength, CodeExpireMinutes, GameCommand, QueuePath, AllowRelink | One-time code |
| [Nickname] | Format, FormatNoResets, LinkedRoleId, OnlyOnline | Nickname format, e.g. {name} | Lv {level} | R {resets}. Max 32 characters |
| [Log] | LogToFile, LogCommands | Daily log in LOG\ |

After editing the configuration use **Options -> Reload configuration**. If the token changed, restart the bot.

To use English messages set TextsFile = DiscordBot_texts_en.ini. The slash command names stay in Spanish (/vincular, /personaje, ...).

## 5. Features

- **Presence**: "N players online" (MEMB_STAT.ConnectStat = 1).
- **Status message**: embed in the Status channel with players online, whether each configured server answers, and bot uptime. The same message is edited.
- **Slash commands**:
  - Everyone: /vincular, /desvincular, /micuenta, /personaje-principal (account linking) and /personaje <name> (class, level = normal + master, resets, guild, online; no account data).
  - Administrators only (registered with the Administrator permission, so other members do not see them; the bot also rejects non-administrators):
    - /estado [canal]: posts a permanent, self-updating status message in that channel (or the current one), edited every StatusSeconds.
    - /top [canal]: same with the ranking by level (normal + master level), resets or grand resets, updated every RankingSeconds.
    - /eventos [canal]: same with the upcoming events from the IGCData\Events schedules, updated every StatusSeconds.
    - /online: shows the online player count privately.
    - /canal tipo:<vinculaciones|eventos|bosses|anuncios> [canal] [activo]: sets the channel of that notification type, or disables it with activo = No.
  - Chosen channels are saved in DiscordBot.ini ([Channels], [Features], [Notifications]) and the permanent message IDs in [Panels], so they survive restarts.

- **Event announcements**: N minutes before each scheduled event, in the events channel.
- **Log notifications**: rules in DiscordBot_notifications.ini ("type|log text|message|cooldown"). A new GameServer log line containing the text is posted to the channel of that type. The included rules are examples based on this suite's logs.
- **Account linking** (no password):
  1. The user types /vincular in Discord and gets a private one-time code that expires (10 minutes by default).
  2. In game, with their character, they type /discord <code>.
  3. The GameServer writes the request to the linkqueue folder; the bot validates the code and stores the Discord user <-> account link in IGC_DiscordLink.
  4. The bot sends the user a direct message with the result.
  5. If the account has several characters, the one that typed the command is used; /personaje-principal lets the user choose another from a list.
  6. The nickname becomes e.g. "ZephiR | Lv 1800 | R 5". Level = normal level + master level (Character.cLevel + Character.mLevel). Resets are hidden when ResetsEnabled = 0. Nicknames are refreshed every NicknameSeconds.
  7. One game account can be linked to only one Discord user.

  This needs the GameServer with the /discord command (staged GameServer\IGC.GameServer.exe), DiscordLink.ini next to each GameServer, and the SQL tables. QueuePath in DiscordLink.ini must point to the same folder as in DiscordBot.ini.

## 6. Build

Visual Studio 2022 or 2026 with C++ (v143 toolset) and the Windows 10/11 SDK. No external libraries: WinHTTP (HTTPS and WebSocket) for Discord, ODBC for the database, and pugixml (already in src\Library) for XML.

- Open src\DiscordBot\DiscordBot.sln and build **Release | x64**, or run build-discordbot.bat.
- Output: bin\IGC.DiscordBot.exe.

## 7. Run

1. Copy IGC.DiscordBot.exe and the .ini files to a folder, e.g. run\DiscordBot.
2. Fill in DiscordBot.ini.
3. Start IGC.DiscordBot.exe. The band turns green when connected to Discord.
4. **Options** menu: Reload configuration, Reconnect to Discord, Clear log view.

Requires Windows 8 or later (WinHTTP WebSocket).

## Licenses

Part of the server suite; its notices apply. pugixml is MIT licensed (see THIRD_PARTY.md of the pack).
