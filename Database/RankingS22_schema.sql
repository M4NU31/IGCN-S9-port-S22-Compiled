USE [RankingS22] -- 22.1.1.0 T
GO
/****** Object:  Table [dbo].[IGC_ArcaBattleKillRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_ArcaBattleKillRanking](
	[Server] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[GuildName] [varchar](8) NOT NULL,
	[Class] [int] NOT NULL,
	[KillCount] [int] NOT NULL,
	[DeathCount] [int] NOT NULL,
 CONSTRAINT [PK_IGC_ArcaBattleKillRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_BloodCastleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_BloodCastleRanking](
	[Server] [tinyint] NOT NULL,
	[BridgeNumber] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[Class] [tinyint] NOT NULL,
	[Point] [bigint] NOT NULL,
	[PlayCount] [int] NOT NULL,
	[SumLeftTime] [int] NOT NULL,
	[MinLeftTime] [int] NOT NULL,
	[RegDate] [smalldatetime] NOT NULL,
	[AlivePartyCount] [int] NOT NULL,
	[MaxPointLeftTime] [int] NOT NULL,
 CONSTRAINT [PK_IGC_BloodCastleRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[BridgeNumber] ASC,
	[AccountID] ASC,
	[Name] ASC,
	[RegDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_CastleSiegeKillRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_CastleSiegeKillRanking](
	[Server] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[GuildName] [varchar](8) NOT NULL,
	[Class] [int] NOT NULL,
	[KillCount] [int] NOT NULL,
	[DeathCount] [int] NOT NULL,
 CONSTRAINT [PK_IGC_CastleSiegeKillRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_CastleSiegeTimeRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_CastleSiegeTimeRanking](
	[Server] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[GuildName] [varchar](8) NOT NULL,
	[Class] [int] NOT NULL,
	[SwitchTime] [bigint] NOT NULL,
	[CrownTime] [bigint] NOT NULL,
 CONSTRAINT [PK_IGC_CastleSiegeTimeRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_ChaosCastleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_ChaosCastleRanking](
	[Server] [tinyint] NOT NULL,
	[CastleNumber] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[Class] [int] NULL,
	[PKillCount] [int] NULL,
	[MKillCount] [int] NULL,
	[Experience] [bigint] NULL,
	[Wins] [int] NULL,
 CONSTRAINT [PK_IGC_ChaosCastleRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[CastleNumber] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_Config]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_Config](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[param_name] [varchar](50) NULL,
	[param_value] [varchar](50) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_DevilSquareRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_DevilSquareRanking](
	[Server] [smallint] NOT NULL,
	[SquareNumber] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[Class] [tinyint] NOT NULL,
	[Point] [bigint] NOT NULL,
 CONSTRAINT [PK_IGC_DevilSquareRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[SquareNumber] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_IllusionTempleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_IllusionTempleRanking](
	[Server] [tinyint] NOT NULL,
	[TempleNumber] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[TotalScore] [bigint] NULL,
	[KillCount] [int] NULL,
	[RelicsGivenCount] [int] NULL,
	[StatueDestroyCount] [int] NULL,
	[StorageStealCount] [int] NULL,
	[isWinner] [tinyint] NULL,
	[PlayCount] [smallint] NOT NULL,
	[Class] [int] NULL,
 CONSTRAINT [PK_IGC_IllusionTempleRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[TempleNumber] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[IGC_LastManStandingRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IGC_LastManStandingRanking](
	[Server] [tinyint] NOT NULL,
	[AccountID] [varchar](10) NOT NULL,
	[Name] [varchar](10) NOT NULL,
	[Class] [int] NULL,
	[KillCount] [int] NULL,
	[DeathCount] [int] NULL,
	[Wins] [int] NULL,
	[Loses] [int] NULL,
 CONSTRAINT [PK_IGC_LastManStandingRanking] PRIMARY KEY CLUSTERED 
(
	[Server] ASC,
	[AccountID] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[IGC_Config] ON 
GO
INSERT [dbo].[IGC_Config] ([id], [param_name], [param_value]) VALUES (1, N'db_version', N'2.5.0')
GO
SET IDENTITY_INSERT [dbo].[IGC_Config] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__IGC_Conf__71F4BD71795894B8]    Script Date: 05-Mar-25 4:53:11 PM ******/
ALTER TABLE [dbo].[IGC_Config] ADD UNIQUE NONCLUSTERED 
(
	[param_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[IGC_BloodCastleRanking] ADD  CONSTRAINT [DF_IGC_BloodCastleRanking_SumLeftTime]  DEFAULT ((0)) FOR [SumLeftTime]
GO
ALTER TABLE [dbo].[IGC_BloodCastleRanking] ADD  CONSTRAINT [DF_IGC_BloodCastleRanking_MinLeftTime]  DEFAULT ((0)) FOR [MinLeftTime]
GO
ALTER TABLE [dbo].[IGC_BloodCastleRanking] ADD  CONSTRAINT [DF_EIGC_BloodCastleRanking_MaxPointLeftTime]  DEFAULT ((0)) FOR [MaxPointLeftTime]
GO
ALTER TABLE [dbo].[IGC_IllusionTempleRanking] ADD  CONSTRAINT [DF_IGC_IllusionTempleRanking_PlayCount]  DEFAULT ((0)) FOR [PlayCount]
GO
/****** Object:  StoredProcedure [dbo].[IGC_DBVersionUpdate]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[IGC_DBVersionUpdate]
	@updateVersion varchar(50),
	@nextVersion varchar(50)
AS
BEGIN

	SET NOCOUNT ON;
	BEGIN TRANSACTION;

	IF NOT EXISTS ( SELECT param_value FROM IGC_Config  WITH ( READUNCOMMITTED ) WHERE param_name = 'db_version' and param_value = @updateVersion )
	BEGIN 
		RAISERROR ('The script executed does not match expected version. Scripts must be executed in proper order', 16, 1);
	END 

	ELSE
	BEGIN
		UPDATE IGC_Config SET param_value = @nextVersion WHERE param_name = 'db_version';
	END
 
	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE 
		COMMIT TRANSACTION
	SET NOCOUNT OFF 
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetArcaBattleKillRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetArcaBattleKillRanking]
	@Server	tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, GuildName, Class, KillCount, DeathCount FROM IGC_ArcaBattleKillRanking WHERE Server = @Server ORDER BY KillCount DESC, DeathCount ASC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetBloodCastleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetBloodCastleRanking]
	@Server	tinyint,
	@BridgeNumber tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, Class, Point, PlayCount FROM IGC_BloodCastleRanking WHERE Server = @Server AND BridgeNumber = @BridgeNumber ORDER BY Point DESC, PlayCount DESC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetCastleSiegeKillRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetCastleSiegeKillRanking]
	@Server	tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, GuildName, Class, KillCount, DeathCount FROM IGC_CastleSiegeKillRanking WHERE Server = @Server ORDER BY KillCount DESC, DeathCount ASC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetCastleSiegeTimeRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetCastleSiegeTimeRanking]
	@Server	tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, GuildName, Class, CrownTime, SwitchTime FROM IGC_CastleSiegeTimeRanking WHERE Server = @Server ORDER BY CrownTime DESC, SwitchTime DESC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetChaosCastleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetChaosCastleRanking]
	@Server	tinyint,
	@CastleNumber tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, Class, PKillCount, MKillCount, Experience, Wins FROM IGC_ChaosCastleRanking WHERE Server = @Server AND CastleNumber = @CastleNumber ORDER BY Wins DESC, PKillCount DESC, MKillCount DESC, Experience DESC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetDevilSquareRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetDevilSquareRanking]
	@Server	tinyint,
	@SquareNumber tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, Class, Point FROM IGC_DevilSquareRanking WHERE Server = @Server AND SquareNumber = @SquareNumber ORDER BY Point DESC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetIllusionTempleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetIllusionTempleRanking]
	@Server	tinyint,
	@TempleNumber tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, Class, TotalScore, KillCount, RelicsGivenCount, StatueDestroyCount, StorageStealCount, isWinner, PlayCount FROM IGC_IllusionTempleRanking WHERE Server = @Server AND TempleNumber = @TempleNumber
	ORDER BY isWinner DESC, TotalScore DESC, KillCount DESC, RelicsGivenCount DESC, StorageStealCount DESC, StatueDestroyCount DESC, PlayCount DESC 

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_GetLastManStandingRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_GetLastManStandingRanking]
	@Server	tinyint
AS
BEGIN
	SET NOCOUNT ON	

	SELECT TOP 100 Name, Class, Wins, Loses, KillCount, DeathCount FROM IGC_LastManStandingRanking WHERE Server = @Server
	ORDER BY Wins DESC, Loses ASC, KillCount DESC, DeathCount ASC

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveArcaBattleKillRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_SaveArcaBattleKillRanking]
	@Server	tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@GuildName varchar(8),
	@Class int,
	@KillCount int,
	@DeathCount int
AS
BEGIN
	BEGIN TRANSACTION
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_ArcaBattleKillRanking WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
	BEGIN			
		UPDATE IGC_ArcaBattleKillRanking SET Class = @Class, GuildName = @GuildName, KillCount = KillCount + @KillCount, DeathCount = DeathCount + @DeathCount WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name
	END
	ELSE
	BEGIN
		INSERT INTO IGC_ArcaBattleKillRanking (Server, AccountID, Name, GuildName, Class, KillCount, DeathCount) VALUES (@Server, @AccountID, @Name, @GuildName, @Class, @KillCount, @DeathCount)
	END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveBloodCastleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE PROCEDURE [dbo].[IGC_SaveBloodCastleRanking]
	@Server smallint,
	@BridgeNumber tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@Class tinyint,
	@Point int,
	@LeftTime int,
	@AlivePartyCount int
AS
BEGIN	
	BEGIN TRANSACTION
	SET NOCOUNT ON

	DECLARE @RegDate smalldatetime
	SET @RegDate = DATEADD(second, 0, DATEADD(minute, 0, DATEADD(hour, 0, DATEADD(day, DATEPART(day, GETDATE()) - 1, DATEADD(month, DATEPART(month, GETDATE()) - 1, DATEADD(Year, DATEPART(year, GETDATE()) - 1900, 0))))))

	IF EXISTS (SELECT Name FROM IGC_BloodCastleRanking WHERE RegDate = @RegDate AND Server = @Server AND AccountID = @AccountID AND Name = @Name)
		BEGIN			
			DECLARE @iiiPoint int
			DECLARE @iMinLeftTime int
			DECLARE @iAlivePartyCount int
			DECLARE @iMaxPointLeftTime int

			SELECT @iiiPoint = Point, @iMinLeftTime = MinLeftTime, @iAlivePartyCount = AlivePartyCount, @iMaxPointLeftTime = MaxPointLeftTime FROM IGC_BloodCastleRanking WHERE RegDate = @RegDate AND Server = @Server AND AccountID = @AccountID AND Name = @Name

			IF (@iiiPoint < @Point)
			BEGIN
				IF (@Point > 0)
				BEGIN
					SET @iiiPoint = @Point
					SET @iMaxPointLeftTime = @LeftTime
				END
			END

			IF (@iiiPoint = @Point)
			BEGIN
				IF (@Point > 0)
				BEGIN
					IF (@iMaxPointLeftTime < @LeftTime)
					BEGIN
						SET @iMaxPointLeftTime = @LeftTime
					END
				END
			END

			IF (@iAlivePartyCount <= @AlivePartyCount)
			BEGIN
				IF (@iMinLeftTime < @LeftTime)
				BEGIN
					IF (@Point > 0)
					BEGIN
						SET @iMinLeftTime = @LeftTime
					END
				END
				SET @iAlivePartyCount = @AlivePartyCount
			END

			IF (@iiiPoint < 0)
			BEGIN
				UPDATE IGC_BloodCastleRanking SET Class = @Class, Point = 0, BridgeNumber = @BridgeNumber, PlayCount = PlayCount + 1, SumLeftTime = SumLeftTime + @LeftTime, MinLeftTime = @iMinLeftTime, AlivePartyCount = @iAlivePartyCount, MaxPointLeftTime = @iMaxPointLeftTime WHERE RegDate = @RegDate AND Server = @Server  AND AccountID = @AccountID AND Name = @Name	
			END	
			ELSE
			BEGIN
				UPDATE IGC_BloodCastleRanking SET Class = @Class, Point = @iiiPoint, BridgeNumber = @BridgeNumber, PlayCount = PlayCount + 1, SumLeftTime = SumLeftTime + @LeftTime, MinLeftTime = @iMinLeftTime, AlivePartyCount = @iAlivePartyCount, MaxPointLeftTime = @iMaxPointLeftTime WHERE RegDate = @RegDate AND Server = @Server  AND AccountID = @AccountID AND Name = @Name	
			END
		END
	ELSE
		BEGIN
			IF (@Point < 0)
			BEGIN
				INSERT INTO IGC_BloodCastleRanking (Server, BridgeNumber, AccountID, Name, Class, Point, PlayCount, SumLeftTime, MinLeftTime, RegDate, AlivePartyCount, MaxPointLeftTime) VALUES (@Server, @BridgeNumber, @AccountID, @Name, @Class, 0, 1, 0, 0, @RegDate, 0, 0)
			END
			ELSE
			BEGIN
				INSERT INTO IGC_BloodCastleRanking (Server, BridgeNumber, AccountID, Name, Class, Point, PlayCount, SumLeftTime, MinLeftTime, RegDate, AlivePartyCount, MaxPointLeftTime) VALUES (@Server, @BridgeNumber, @AccountID, @Name, @Class, @Point, 1, @LeftTime, @LeftTime, @RegDate, @AlivePartyCount, @LeftTime)
			END

		END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveCastleSiegeKillRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_SaveCastleSiegeKillRanking]
	@Server	tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@GuildName varchar(8),
	@Class int,
	@KillCount int,
	@DeathCount int
AS
BEGIN
	BEGIN TRANSACTION
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_CastleSiegeKillRanking WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
	BEGIN			
		UPDATE IGC_CastleSiegeKillRanking SET Class = @Class, GuildName = @GuildName, KillCount = KillCount + @KillCount, DeathCount = DeathCount + @DeathCount WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name
	END
	ELSE
	BEGIN
		INSERT INTO IGC_CastleSiegeKillRanking (Server, AccountID, Name, GuildName, Class, KillCount, DeathCount) VALUES (@Server, @AccountID, @Name, @GuildName, @Class, @KillCount, @DeathCount)
	END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveCastleSiegeTimeRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_SaveCastleSiegeTimeRanking]
	@Server	tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@GuildName varchar(8),
	@Class int,
	@SwitchTime bigint,
	@CrownTime bigint
AS
BEGIN
	BEGIN TRANSACTION
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_CastleSiegeTimeRanking WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
	BEGIN			
		UPDATE IGC_CastleSiegeTimeRanking SET Class = @Class, GuildName = @GuildName, SwitchTime = SwitchTime + @SwitchTime, CrownTime = CrownTime + @CrownTime WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name
	END
	ELSE
	BEGIN
		INSERT INTO IGC_CastleSiegeTimeRanking (Server, AccountID, Name, GuildName, Class, SwitchTime, CrownTime) VALUES (@Server, @AccountID, @Name, @GuildName, @Class, @SwitchTime, @CrownTime)
	END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveChaosCastleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_SaveChaosCastleRanking]
	@Server	tinyint,
	@CastleNumber tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@Class int,
	@PKillCount smallint,
	@MKillCount smallint,
	@Experience bigint,
	@isWinner tinyint
AS
BEGIN
	BEGIN TRANSACTION
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_ChaosCastleRanking WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
	BEGIN			
		UPDATE IGC_ChaosCastleRanking SET Class = @Class, CastleNumber = @CastleNumber, PKillCount = PKillCount + @PKillCount, MKillCount = MKillCount + @MKillCount, Experience = Experience + @Experience, Wins = Wins + @isWinner WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name
	END
	ELSE
	BEGIN
		INSERT INTO IGC_ChaosCastleRanking (Server, CastleNumber, AccountID, Name, Class, PKillCount, MKillCount, Experience, Wins) VALUES (@Server, @CastleNumber, @AccountID, @Name, @Class, @PKillCount, @MKillCount, @Experience, @isWinner)
	END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveDevilSquareRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_SaveDevilSquareRanking]
	@Server smallint,
	@SquareNumber tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@Class tinyint,
	@Point int
AS
BEGIN	
	BEGIN TRANSACTION	
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_DevilSquareRanking WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
		BEGIN	
			UPDATE IGC_DevilSquareRanking SET Class = @Class, Point = Point + @Point, SquareNumber = @SquareNumber WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name		
		END
	ELSE
		BEGIN
			INSERT INTO IGC_DevilSquareRanking (Server, SquareNumber, AccountID, Name, Class, Point) VALUES (@Server, @SquareNumber, @AccountID, @Name, @Class, @Point)	
		END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveIllusionTempleRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[IGC_SaveIllusionTempleRanking]
	@Server	tinyint,
	@TempleNumber tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@Class int,
	@TotalScore bigint,
	@KillCount smallint,
	@RelicsGivenCount smallint,
	@StatueDestroyCount smallint,
	@StorageStealCount smallint,
	@isWinner tinyint
AS
BEGIN	
	BEGIN TRANSACTION
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_IllusionTempleRanking WITH (READUNCOMMITTED) WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
	BEGIN			
		UPDATE IGC_IllusionTempleRanking SET Class = @Class, TotalScore = TotalScore + @TotalScore, TempleNumber = @TempleNumber, KillCount = KillCount + @KillCount, PlayCount = PlayCount + 1, RelicsGivenCount = RelicsGivenCount + @RelicsGivenCount,  StatueDestroyCount = StatueDestroyCount + @StatueDestroyCount, StorageStealCount = StorageStealCount + @StorageStealCount, isWinner = @isWinner WHERE Server = @Server  AND AccountID = @AccountID AND Name = @Name
	END
	ELSE
	BEGIN
		INSERT INTO IGC_IllusionTempleRanking (Server, TempleNumber, AccountID, Name, Class, TotalScore, KillCount, RelicsGivenCount, StatueDestroyCount, StorageStealCount, isWinner, PlayCount) VALUES (@Server, @TempleNumber, @AccountID, @Name, @Class, @TotalScore, @KillCount, @RelicsGivenCount, @StatueDestroyCount, @StorageStealCount, @isWinner, 1)
	END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
End



GO
/****** Object:  StoredProcedure [dbo].[IGC_SaveLastManStandingRanking]    Script Date: 05-Mar-25 4:53:11 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[IGC_SaveLastManStandingRanking]
	@Server	tinyint,
	@AccountID varchar(10),
	@Name varchar(10),
	@Class int,
	@KillCount smallint,
	@DeathCount smallint,
	@isWinner tinyint
AS
BEGIN
	BEGIN TRANSACTION
	SET NOCOUNT ON	

	IF EXISTS (SELECT Name FROM IGC_LastManStandingRanking WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name)
	BEGIN
		IF (@isWinner = 1)
		BEGIN
			UPDATE IGC_LastManStandingRanking SET Class = @Class, KillCount = KillCount + @KillCount, DeathCount = DeathCount + @DeathCount, Wins = Wins + 1 WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name
		END
		ELSE
		BEGIN
			UPDATE IGC_LastManStandingRanking SET Class = @Class, KillCount = KillCount + @KillCount, DeathCount = DeathCount + @DeathCount, Loses = Loses + 1 WHERE Server = @Server AND AccountID = @AccountID AND Name = @Name
		END
	END
	ELSE
	BEGIN
		IF (@isWinner = 1)
		BEGIN
			INSERT INTO IGC_LastManStandingRanking (Server, AccountID, Name, Class, KillCount, DeathCount, Wins, Loses) VALUES (@Server, @AccountID, @Name, @Class, @KillCount, @DeathCount, 1, 0)
		END
		ELSE
		BEGIN
			INSERT INTO IGC_LastManStandingRanking (Server, AccountID, Name, Class, KillCount, DeathCount, Wins, Loses) VALUES (@Server, @AccountID, @Name, @Class, @KillCount, @DeathCount, 0, 1)
		END
	END

	IF(@@Error <> 0 )
		ROLLBACK TRANSACTION
	ELSE	
		COMMIT TRANSACTION

	SET NOCOUNT OFF	
END
GO
