-- IGC_DiscordLink.sql
-- Tables used by IGC.DiscordBot for the Discord <-> game account linking.
-- Run it once on the game database (the one named in DiscordBot.ini [Database] Database, e.g. MuOnlineS22).
-- It only creates new tables. Existing tables are not changed.
--
-- To remove the feature later: DROP TABLE dbo.IGC_DiscordLinkCode; DROP TABLE dbo.IGC_DiscordLink;

SET NOCOUNT ON;

IF OBJECT_ID('dbo.IGC_DiscordLink', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.IGC_DiscordLink
    (
        DiscordId     VARCHAR(20)  NOT NULL CONSTRAINT PK_IGC_DiscordLink PRIMARY KEY,
        AccountID     VARCHAR(10)  NOT NULL,
        MainCharacter VARCHAR(10)  NULL,
        LastNick      NVARCHAR(32) NULL,
        LinkedAt      DATETIME     NOT NULL CONSTRAINT DF_IGC_DiscordLink_LinkedAt DEFAULT (GETDATE()),
        UpdatedAt     DATETIME     NOT NULL CONSTRAINT DF_IGC_DiscordLink_UpdatedAt DEFAULT (GETDATE())
    );
    CREATE UNIQUE INDEX UX_IGC_DiscordLink_AccountID ON dbo.IGC_DiscordLink (AccountID);
    PRINT 'IGC_DiscordLink created';
END
ELSE
    PRINT 'IGC_DiscordLink already exists';

IF OBJECT_ID('dbo.IGC_DiscordLinkCode', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.IGC_DiscordLinkCode
    (
        Code          VARCHAR(12) NOT NULL CONSTRAINT PK_IGC_DiscordLinkCode PRIMARY KEY,
        DiscordId     VARCHAR(20) NOT NULL,
        CreatedAt     DATETIME    NOT NULL CONSTRAINT DF_IGC_DiscordLinkCode_CreatedAt DEFAULT (GETDATE()),
        ExpiresAt     DATETIME    NOT NULL,
        UsedAt        DATETIME    NULL,
        AccountID     VARCHAR(10) NULL,
        CharacterName VARCHAR(10) NULL,
        Result        VARCHAR(16) NULL
    );
    PRINT 'IGC_DiscordLinkCode created';
END
ELSE
    PRINT 'IGC_DiscordLinkCode already exists';
GO

-- Optional: a read-only SQL login for the bot (recommended for communities).
-- It needs SELECT on the game tables and SELECT/INSERT/UPDATE/DELETE only on the two tables above.
-- Change the password before running, and put the same login in DiscordBot.ini [Database].
--
-- CREATE LOGIN discordbot WITH PASSWORD = 'CHANGE_ME_STRONG_PASSWORD', CHECK_POLICY = ON;
-- CREATE USER discordbot FOR LOGIN discordbot;
-- GRANT SELECT ON dbo.MEMB_STAT TO discordbot;
-- GRANT SELECT ON dbo.AccountCharacter TO discordbot;
-- GRANT SELECT ON dbo.Character TO discordbot;
-- GRANT SELECT ON dbo.GuildMember TO discordbot;
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.IGC_DiscordLink TO discordbot;
-- GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.IGC_DiscordLinkCode TO discordbot;
