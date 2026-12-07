@echo off
rem Starts the servers in order: DataServer, ConnectServer, ChatServer, then the four GameServers
cd /d "%~dp0"
start "DataServer" /d "%~dp01. DataServer" "%~dp01. DataServer\IGC.DataServer.exe"
timeout /t 5 /nobreak >nul
start "ConnectServer" /d "%~dp02. ConnectServer" "%~dp02. ConnectServer\IGC.ConnectServer.exe"
start "ChatServer" /d "%~dp03. ChatServer" "%~dp03. ChatServer\IGC.ChatServer.exe"
timeout /t 3 /nobreak >nul
start "GameServer Regular" /d "%~dp04. GameServer_Regular" "%~dp04. GameServer_Regular\IGC.GameServer.exe"
start "GameServer Siege" /d "%~dp05. GameServer_Siege" "%~dp05. GameServer_Siege\IGC.GameServer.exe"
start "GameServer Market" /d "%~dp06. GameServer_Market" "%~dp06. GameServer_Market\IGC.GameServer.exe"
start "GameServer Instance" /d "%~dp07. GameServer_Instance" "%~dp07. GameServer_Instance\IGC.GameServer.exe"