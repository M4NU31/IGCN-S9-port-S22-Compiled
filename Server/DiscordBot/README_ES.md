# IGC.DiscordBot

Bot de Discord para la suite de servidores Season 22 (IGCN). Es un programa aparte, con la misma ventana que los demás servidores (banda de estado, log con colores, barra de estado y menús File / Options / Help). Lee la base de datos del juego y los horarios de eventos de IGCData, y publica el estado, los rankings, los eventos y las notificaciones en los canales de Discord que configures. Cada comunidad usa su propia aplicación de Discord: el token y los IDs van en archivos de configuración, nunca en el ejecutable.

## Contenido

| Archivo | Para qué sirve |
|---|---|
| IGC.DiscordBot.exe | El bot |
| DiscordBot.ini | Configuración principal (token, IDs, base de datos, canales, funciones) |
| DiscordBot_texts_es.ini | Textos de los mensajes (español). DiscordBot_texts_en.ini es la versión en inglés |
| DiscordBot_notifications.ini | Carpetas de log de los GameServers y reglas que convierten líneas del log en notificaciones |
| sql\IGC_DiscordLink.sql | Crea las dos tablas de la vinculación de cuentas |
| DiscordLink.ini | Configuración del comando /discord del GameServer (va junto a cada IGC.GameServer.exe) |
| Commands_DiscordLink.txt | Línea para agregar a Commands.ini (opcional, el comando ya tiene /discord por defecto) |
| GameServer\IGC.GameServer.exe | GameServer preparado con el comando /discord (solo preparado, no instalado) |

## 1. Crear la aplicación de Discord

1. Entra en https://discord.com/developers/applications e inicia sesión.
2. Pulsa **New Application**, ponle un nombre (por ejemplo "Mi servidor MU") y acepta.
3. En **General Information** copia el **Application ID**. Es el valor de ApplicationId.
4. Ve a **Bot**. Si tu aplicación no tiene bot, créalo. Pulsa **Reset Token** y copia el token. Es el valor de Token. **No lo compartas ni lo publiques.** Si se filtra, genera uno nuevo.
5. En la misma página **Bot** no hace falta activar ningún intent privilegiado (Presence, Server Members, Message Content): el bot solo usa comandos de barra y componentes.
6. Ve a **OAuth2 -> URL Generator**:
   - Scopes: marca **bot** y **applications.commands**.
   - Bot Permissions: **View Channels**, **Send Messages**, **Embed Links**, **Read Message History**, **Manage Nicknames** y **Manage Roles** (estos dos últimos solo si usas el apodo o el rol de vinculado).
   - También puedes usar esta URL cambiando TU_APPLICATION_ID:
     https://discord.com/oauth2/authorize?client_id=TU_APPLICATION_ID&scope=bot%20applications.commands&permissions=402738176
7. Abre la URL, elige tu servidor de Discord y autoriza.
8. En **Configuración del servidor -> Roles**, sube el rol del bot por encima de los miembros y del rol de vinculado. Si no, Discord no deja cambiar apodos ni dar roles. El bot tampoco puede cambiar el apodo del dueño del servidor.

## 2. Obtener los IDs

1. En Discord, abre **Ajustes de usuario -> Avanzado** y activa **Modo desarrollador**.
2. Clic derecho sobre el servidor -> **Copiar ID del servidor**: es GuildId.
3. Clic derecho sobre un canal -> **Copiar ID del canal**: son los canales de [Channels] y [Notifications].
4. Clic derecho sobre un rol -> **Copiar ID del rol**: es LinkedRoleId.

## 3. Base de datos

El bot se conecta por ODBC al mismo SQL Server que el DataServer.

- Driver, Server, Database, User y Password están en [Database]. Usa la misma base que CharacterDB del DataServer (por ejemplo MuOnlineS22).
- Para usar la cuenta de Windows, deja User vacío y pon TrustedConnection = 1.
- Para la vinculación de cuentas ejecuta **sql\IGC_DiscordLink.sql** una vez en esa base. Solo crea las tablas IGC_DiscordLink e IGC_DiscordLinkCode; no cambia ninguna tabla existente.
- El bot solo lee los datos del juego (SELECT). Solo escribe en sus dos tablas.
- Recomendado: crea un login SQL propio para el bot con los permisos del final del script.

## 4. Configurar DiscordBot.ini

| Sección | Clave | Descripción |
|---|---|---|
| [Discord] | Token | Token del bot |
| | ApplicationId | Application ID |
| | GuildId | ID del servidor de Discord |
| [Server] | Name | Nombre que aparece en los mensajes |
| | IGCDataPath | Carpeta IGCData (por defecto ..\IGCData) |
| | TextsFile | Archivo de textos (DiscordBot_texts_es.ini) |
| [Database] | Driver, Server, Database, User, Password, TrustedConnection | Conexión SQL |
| [Channels] | Status | Canal del mensaje de estado, que se edita cada StatusSeconds |
| | Rankings | Canal del ranking (si RankingMessage = 1) |
| | Logs | Ya no se usa para las vinculaciones (ver [Notifications] links) |
| | EventsPanel | Canal del panel permanente de próximos eventos (lo define /eventos) |
| [Notifications] | events, bosses, announcements, ... | Un canal por tipo. Formato ID o ID|0 para desactivarlo. Puedes agregar tipos propios y usarlos en las reglas |
| [Features] | Presence, StatusEmbed, Commands, EventAnnouncements, RankingMessage, LogNotifications, AccountLink, NicknameSync, LinkedRole, ResetsEnabled | Activa o desactiva cada función (1/0). ResetsEnabled = 0 oculta los resets en todos lados |
| [Intervals] | ...Seconds | Cada cuánto se actualiza cada cosa. ReconnectMinSeconds / ReconnectMaxSeconds: espera entre reconexiones, que se duplica hasta el máximo |
| [Presence] | Type, Text | Estado del bot: "X jugadores online" |
| [Status] | ServerN | Servidores que se revisan por TCP: Nombre=host:puerto |
| [Top] | Count, Sort, AddMasterLevel | Ranking: cantidad, orden (level, resets, grandresets) y si el nivel suma el master level |
| [Events] | AnnounceMinutesBefore, UpcomingCount, EventN | Anuncio previo, líneas de /eventos y lista de archivos de horarios |
| [Link] | CodeLength, CodeExpireMinutes, GameCommand, QueuePath, AllowRelink | Código de un solo uso |
| [Nickname] | Format, FormatNoResets, LinkedRoleId, OnlyOnline | Formato del apodo, por ejemplo {name} | Lv {level} | R {resets}. Máximo 32 caracteres |
| [Log] | LogToFile, LogCommands | Log diario en LOG\ |

Después de cambiar la configuración usa **Options -> Reload configuration**. Si cambió el token, reinicia el bot.

## 5. Funciones

- **Estado del bot**: muestra "N jugadores online" (MEMB_STAT.ConnectStat = 1).
- **Mensaje de estado**: un embed en el canal Status con los jugadores online, si responde cada servidor configurado y el tiempo que lleva activo el bot. Se edita siempre el mismo mensaje.
- **Comandos de barra**:
  - Para todos: /vincular, /desvincular, /micuenta, /personaje-principal (vinculación de cuentas) y /personaje <nombre> (clase, nivel = normal + master, resets, clan y si está online; no muestra datos de la cuenta).
  - Solo administradores (registrados con permiso Administrador, así que a los demás usuarios no les aparecen; el bot además rechaza a quien no sea administrador):
    - /estado [canal]: publica en el canal (o en el canal actual) un mensaje permanente con el estado del servidor, que se edita cada StatusSeconds.
    - /top [canal]: igual, con el ranking por nivel (nivel normal + master level), resets o grand resets, actualizado cada RankingSeconds.
    - /eventos [canal]: igual, con los próximos eventos según los horarios de IGCData\Events, actualizado cada StatusSeconds.
    - /online: muestra en privado los jugadores conectados.
    - /canal tipo:<vinculaciones|eventos|bosses|anuncios> [canal] [activo]: elige el canal de ese tipo de notificación, o lo desactiva con activo = No.
  - Los canales elegidos se guardan en DiscordBot.ini ([Channels], [Features] y [Notifications]) y los IDs de los mensajes permanentes en [Panels], así que siguen después de reiniciar.

- **Anuncios de eventos**: N minutos antes de cada evento programado, en el canal de events.
- **Notificaciones desde los logs**: DiscordBot_notifications.ini define reglas "tipo|texto del log|mensaje|espera". Cuando una línea nueva del log de un GameServer contiene el texto, se publica en el canal de ese tipo. Así se avisan inicios de eventos, muertes de bosses, etc. Las reglas incluidas son ejemplos basados en los logs de esta suite; revísalas con tus propios logs.
- **Vinculación de cuentas** (sin contraseña):
  1. El usuario escribe /vincular en Discord y recibe un código privado de un solo uso, que vence (10 minutos por defecto).
  2. En el juego, con su personaje, escribe /discord <codigo>.
  3. El GameServer deja la solicitud en la carpeta linkqueue y el bot la revisa, valida el código y guarda la relación usuario de Discord <-> cuenta en IGC_DiscordLink.
  4. El bot le envía un mensaje privado con el resultado.
  5. Si la cuenta tiene varios personajes, se usa el que escribió el comando. Con /personaje-principal se elige otro en una lista.
  6. El apodo del usuario pasa a ser, por ejemplo, "ZephiR | Lv 1800 | R 5". El nivel es el nivel normal + el master level (Character.cLevel + Character.mLevel). Si ResetsEnabled = 0 no se muestran los resets. El bot revisa los apodos cada NicknameSeconds.
  7. Una cuenta del juego solo puede estar vinculada a un usuario de Discord.

  Para esto hace falta el GameServer con el comando /discord (GameServer\IGC.GameServer.exe preparado), DiscordLink.ini junto a cada GameServer y las tablas del script SQL. La carpeta QueuePath de DiscordLink.ini debe ser la misma que la de DiscordBot.ini (por defecto ..\DiscordBot\linkqueue vista desde la carpeta del GameServer).

## 6. Compilar

Requisitos: Visual Studio 2022 o 2026 con C++ (toolset v143) y el SDK de Windows 10/11. No usa librerías externas: Discord se maneja con WinHTTP (HTTPS y WebSocket), la base de datos con ODBC y los XML con pugixml, que ya viene en src\Library.

- Abre src\DiscordBot\DiscordBot.sln y compila **Release | x64**, o ejecuta build-discordbot.bat.
- Resultado: bin\IGC.DiscordBot.exe.

## 7. Ejecutar

1. Copia IGC.DiscordBot.exe y los .ini a una carpeta, por ejemplo run\DiscordBot.
2. Completa DiscordBot.ini.
3. Ejecuta IGC.DiscordBot.exe. La banda se pone verde cuando está conectado a Discord. La barra inferior muestra Discord, jugadores online, base de datos y cuentas vinculadas.
4. Menú **Options**: Reload configuration, Reconnect to Discord, Clear log view. Menú **File**: abrir la carpeta de logs o la del bot.

El bot necesita Windows 8 o superior (WebSocket de WinHTTP).

## Licencias

El proyecto forma parte de la suite de servidores y mantiene sus avisos. pugixml se usa bajo licencia MIT (ver THIRD_PARTY.md del paquete).
