USE [master]
GO
/****** Object:  Database [HydrologicaDB]    Script Date: 03.06.2026 19:27:41 ******/
CREATE DATABASE [HydrologicaDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'HydrologicaDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.DIE\MSSQL\DATA\HydrologicaDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'HydrologicaDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.DIE\MSSQL\DATA\HydrologicaDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [HydrologicaDB] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [HydrologicaDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [HydrologicaDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [HydrologicaDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [HydrologicaDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [HydrologicaDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [HydrologicaDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [HydrologicaDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [HydrologicaDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [HydrologicaDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [HydrologicaDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [HydrologicaDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [HydrologicaDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [HydrologicaDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [HydrologicaDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [HydrologicaDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [HydrologicaDB] SET  ENABLE_BROKER 
GO
ALTER DATABASE [HydrologicaDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [HydrologicaDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [HydrologicaDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [HydrologicaDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [HydrologicaDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [HydrologicaDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [HydrologicaDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [HydrologicaDB] SET RECOVERY FULL 
GO
ALTER DATABASE [HydrologicaDB] SET  MULTI_USER 
GO
ALTER DATABASE [HydrologicaDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [HydrologicaDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [HydrologicaDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [HydrologicaDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [HydrologicaDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [HydrologicaDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [HydrologicaDB] SET OPTIMIZED_LOCKING = OFF 
GO
EXEC sys.sp_db_vardecimal_storage_format N'HydrologicaDB', N'ON'
GO
ALTER DATABASE [HydrologicaDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [HydrologicaDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [HydrologicaDB]
GO
/****** Object:  Table [dbo].[Measurements]    Script Date: 03.06.2026 19:27:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Measurements](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[WaterObjectId] [int] NOT NULL,
	[PostId] [int] NOT NULL,
	[MeasurementType] [nvarchar](100) NOT NULL,
	[Value] [decimal](10, 2) NOT NULL,
	[MeasureDate] [datetime] NOT NULL,
	[UserId] [int] NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Posts]    Script Date: 03.06.2026 19:27:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Posts](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[WaterObjectId] [int] NOT NULL,
	[Code] [nvarchar](20) NULL,
	[Latitude] [decimal](9, 6) NULL,
	[Longitude] [decimal](9, 6) NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 03.06.2026 19:27:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Login] [nvarchar](50) NOT NULL,
	[Password] [nvarchar](255) NOT NULL,
	[Role] [nvarchar](20) NOT NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[WaterObjects]    Script Date: 03.06.2026 19:27:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WaterObjects](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Type] [nvarchar](50) NOT NULL,
	[Latitude] [decimal](9, 6) NULL,
	[Longitude] [decimal](9, 6) NULL,
	[Description] [nvarchar](500) NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Measurements] ON 
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1, 6, 12, N'Уровень воды', CAST(5.06 AS Decimal(10, 2)), CAST(N'2025-01-01T14:48:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.163' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (2, 7, 14, N'Температура воды', CAST(11.66 AS Decimal(10, 2)), CAST(N'2025-01-01T08:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.163' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (3, 6, 12, N'Скорость течения', CAST(1.13 AS Decimal(10, 2)), CAST(N'2025-01-01T12:04:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.167' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (4, 1, 1, N'Мутность', CAST(161.00 AS Decimal(10, 2)), CAST(N'2025-01-01T12:49:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.167' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (5, 6, 11, N'Расход воды', CAST(900.00 AS Decimal(10, 2)), CAST(N'2025-01-01T15:22:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (6, 2, 5, N'Химический состав', CAST(3.48 AS Decimal(10, 2)), CAST(N'2025-01-01T15:52:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (7, 7, 14, N'Уровень воды', CAST(6.07 AS Decimal(10, 2)), CAST(N'2025-01-02T19:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (8, 6, 11, N'Температура воды', CAST(11.25 AS Decimal(10, 2)), CAST(N'2025-01-02T14:53:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (9, 7, 13, N'Скорость течения', CAST(1.87 AS Decimal(10, 2)), CAST(N'2025-01-02T19:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (10, 6, 11, N'Мутность', CAST(162.00 AS Decimal(10, 2)), CAST(N'2025-01-02T10:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (11, 4, 9, N'Расход воды', CAST(1621.00 AS Decimal(10, 2)), CAST(N'2025-01-02T13:37:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (12, 7, 13, N'Химический состав', CAST(3.04 AS Decimal(10, 2)), CAST(N'2025-01-02T11:48:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (13, 5, 10, N'Уровень воды', CAST(5.38 AS Decimal(10, 2)), CAST(N'2025-01-03T14:22:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (14, 1, 2, N'Температура воды', CAST(10.31 AS Decimal(10, 2)), CAST(N'2025-01-03T19:34:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.170' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (15, 7, 13, N'Скорость течения', CAST(2.05 AS Decimal(10, 2)), CAST(N'2025-01-03T18:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (16, 4, 9, N'Мутность', CAST(121.00 AS Decimal(10, 2)), CAST(N'2025-01-03T17:22:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (17, 4, 8, N'Расход воды', CAST(1166.00 AS Decimal(10, 2)), CAST(N'2025-01-03T10:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (18, 4, 9, N'Химический состав', CAST(4.25 AS Decimal(10, 2)), CAST(N'2025-01-03T09:15:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (19, 1, 1, N'Уровень воды', CAST(5.37 AS Decimal(10, 2)), CAST(N'2025-01-04T18:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (20, 6, 12, N'Температура воды', CAST(13.86 AS Decimal(10, 2)), CAST(N'2025-01-04T08:48:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (21, 4, 8, N'Скорость течения', CAST(1.25 AS Decimal(10, 2)), CAST(N'2025-01-04T11:08:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (22, 7, 14, N'Мутность', CAST(121.00 AS Decimal(10, 2)), CAST(N'2025-01-04T18:36:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (23, 4, 9, N'Расход воды', CAST(996.00 AS Decimal(10, 2)), CAST(N'2025-01-04T09:05:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (24, 5, 10, N'Химический состав', CAST(2.49 AS Decimal(10, 2)), CAST(N'2025-01-04T12:28:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (25, 1, 3, N'Уровень воды', CAST(3.73 AS Decimal(10, 2)), CAST(N'2025-01-05T09:24:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (26, 7, 14, N'Температура воды', CAST(12.59 AS Decimal(10, 2)), CAST(N'2025-01-05T10:17:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (27, 3, 7, N'Скорость течения', CAST(1.50 AS Decimal(10, 2)), CAST(N'2025-01-05T12:29:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (28, 3, 7, N'Мутность', CAST(158.00 AS Decimal(10, 2)), CAST(N'2025-01-05T17:54:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.173' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (29, 4, 9, N'Расход воды', CAST(724.00 AS Decimal(10, 2)), CAST(N'2025-01-05T15:31:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (30, 6, 12, N'Химический состав', CAST(5.45 AS Decimal(10, 2)), CAST(N'2025-01-05T13:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (31, 5, 10, N'Уровень воды', CAST(5.41 AS Decimal(10, 2)), CAST(N'2025-01-06T20:20:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (32, 2, 4, N'Температура воды', CAST(9.02 AS Decimal(10, 2)), CAST(N'2025-01-06T15:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (33, 1, 3, N'Скорость течения', CAST(1.61 AS Decimal(10, 2)), CAST(N'2025-01-06T10:47:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (34, 7, 13, N'Мутность', CAST(170.00 AS Decimal(10, 2)), CAST(N'2025-01-06T18:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (35, 7, 14, N'Расход воды', CAST(1685.00 AS Decimal(10, 2)), CAST(N'2025-01-06T16:40:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (36, 6, 11, N'Химический состав', CAST(3.92 AS Decimal(10, 2)), CAST(N'2025-01-06T09:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (37, 4, 8, N'Уровень воды', CAST(4.24 AS Decimal(10, 2)), CAST(N'2025-01-07T14:40:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (38, 4, 8, N'Температура воды', CAST(13.26 AS Decimal(10, 2)), CAST(N'2025-01-07T16:38:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (39, 4, 9, N'Скорость течения', CAST(2.07 AS Decimal(10, 2)), CAST(N'2025-01-07T17:21:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (40, 6, 11, N'Мутность', CAST(192.00 AS Decimal(10, 2)), CAST(N'2025-01-07T08:29:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (41, 5, 10, N'Расход воды', CAST(1140.00 AS Decimal(10, 2)), CAST(N'2025-01-07T11:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (42, 2, 4, N'Химический состав', CAST(7.77 AS Decimal(10, 2)), CAST(N'2025-01-07T08:01:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (43, 1, 3, N'Уровень воды', CAST(5.76 AS Decimal(10, 2)), CAST(N'2025-01-08T15:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (44, 7, 14, N'Температура воды', CAST(12.83 AS Decimal(10, 2)), CAST(N'2025-01-08T17:20:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (45, 3, 7, N'Скорость течения', CAST(2.36 AS Decimal(10, 2)), CAST(N'2025-01-08T18:02:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.177' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (46, 4, 8, N'Мутность', CAST(199.00 AS Decimal(10, 2)), CAST(N'2025-01-08T13:21:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (47, 5, 10, N'Расход воды', CAST(1291.00 AS Decimal(10, 2)), CAST(N'2025-01-08T10:14:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (48, 7, 13, N'Химический состав', CAST(4.84 AS Decimal(10, 2)), CAST(N'2025-01-08T08:07:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (49, 7, 14, N'Уровень воды', CAST(4.05 AS Decimal(10, 2)), CAST(N'2025-01-09T20:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (50, 1, 1, N'Температура воды', CAST(9.16 AS Decimal(10, 2)), CAST(N'2025-01-09T19:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (51, 1, 3, N'Скорость течения', CAST(1.76 AS Decimal(10, 2)), CAST(N'2025-01-09T14:48:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (52, 2, 4, N'Мутность', CAST(189.00 AS Decimal(10, 2)), CAST(N'2025-01-09T17:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (53, 7, 14, N'Расход воды', CAST(1108.00 AS Decimal(10, 2)), CAST(N'2025-01-09T19:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (54, 1, 1, N'Химический состав', CAST(8.00 AS Decimal(10, 2)), CAST(N'2025-01-09T20:49:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (55, 1, 1, N'Уровень воды', CAST(6.37 AS Decimal(10, 2)), CAST(N'2025-01-10T13:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (56, 6, 11, N'Температура воды', CAST(12.95 AS Decimal(10, 2)), CAST(N'2025-01-10T10:42:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.180' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (57, 5, 10, N'Скорость течения', CAST(1.81 AS Decimal(10, 2)), CAST(N'2025-01-10T19:47:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (58, 6, 12, N'Мутность', CAST(149.00 AS Decimal(10, 2)), CAST(N'2025-01-10T11:25:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (59, 7, 14, N'Расход воды', CAST(908.00 AS Decimal(10, 2)), CAST(N'2025-01-10T19:05:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (60, 3, 6, N'Химический состав', CAST(5.57 AS Decimal(10, 2)), CAST(N'2025-01-10T09:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (61, 7, 13, N'Уровень воды', CAST(4.63 AS Decimal(10, 2)), CAST(N'2025-01-11T11:27:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (62, 4, 8, N'Температура воды', CAST(9.73 AS Decimal(10, 2)), CAST(N'2025-01-11T09:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (63, 1, 3, N'Скорость течения', CAST(1.32 AS Decimal(10, 2)), CAST(N'2025-01-11T11:07:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (64, 4, 9, N'Мутность', CAST(129.00 AS Decimal(10, 2)), CAST(N'2025-01-11T18:23:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (65, 2, 4, N'Расход воды', CAST(1473.00 AS Decimal(10, 2)), CAST(N'2025-01-11T10:47:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (66, 7, 13, N'Химический состав', CAST(7.50 AS Decimal(10, 2)), CAST(N'2025-01-11T08:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (67, 1, 2, N'Уровень воды', CAST(5.07 AS Decimal(10, 2)), CAST(N'2025-01-12T20:49:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.183' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (68, 1, 3, N'Температура воды', CAST(13.28 AS Decimal(10, 2)), CAST(N'2025-01-12T13:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (69, 6, 12, N'Скорость течения', CAST(1.84 AS Decimal(10, 2)), CAST(N'2025-01-12T18:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (70, 4, 8, N'Мутность', CAST(181.00 AS Decimal(10, 2)), CAST(N'2025-01-12T09:29:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (71, 3, 6, N'Расход воды', CAST(1655.00 AS Decimal(10, 2)), CAST(N'2025-01-12T15:38:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (72, 1, 2, N'Химический состав', CAST(3.08 AS Decimal(10, 2)), CAST(N'2025-01-12T18:46:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (73, 3, 6, N'Уровень воды', CAST(4.97 AS Decimal(10, 2)), CAST(N'2025-01-13T18:37:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (74, 3, 7, N'Температура воды', CAST(10.53 AS Decimal(10, 2)), CAST(N'2025-01-13T08:58:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (75, 2, 5, N'Скорость течения', CAST(2.18 AS Decimal(10, 2)), CAST(N'2025-01-13T12:04:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (76, 1, 3, N'Мутность', CAST(138.00 AS Decimal(10, 2)), CAST(N'2025-01-13T18:20:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (77, 6, 11, N'Расход воды', CAST(1517.00 AS Decimal(10, 2)), CAST(N'2025-01-13T11:07:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (78, 3, 6, N'Химический состав', CAST(4.21 AS Decimal(10, 2)), CAST(N'2025-01-13T19:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (79, 4, 9, N'Уровень воды', CAST(5.59 AS Decimal(10, 2)), CAST(N'2025-01-14T13:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.187' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (80, 2, 5, N'Температура воды', CAST(10.96 AS Decimal(10, 2)), CAST(N'2025-01-14T13:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (81, 5, 10, N'Скорость течения', CAST(1.35 AS Decimal(10, 2)), CAST(N'2025-01-14T13:41:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (82, 1, 1, N'Мутность', CAST(188.00 AS Decimal(10, 2)), CAST(N'2025-01-14T08:31:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (83, 3, 7, N'Расход воды', CAST(1500.00 AS Decimal(10, 2)), CAST(N'2025-01-14T09:47:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (84, 3, 6, N'Химический состав', CAST(2.47 AS Decimal(10, 2)), CAST(N'2025-01-14T11:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (85, 1, 3, N'Уровень воды', CAST(4.33 AS Decimal(10, 2)), CAST(N'2025-01-15T19:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (86, 7, 13, N'Температура воды', CAST(12.37 AS Decimal(10, 2)), CAST(N'2025-01-15T12:02:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (87, 4, 8, N'Скорость течения', CAST(1.49 AS Decimal(10, 2)), CAST(N'2025-01-15T08:46:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (88, 7, 13, N'Мутность', CAST(120.00 AS Decimal(10, 2)), CAST(N'2025-01-15T16:54:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (89, 2, 5, N'Расход воды', CAST(1108.00 AS Decimal(10, 2)), CAST(N'2025-01-15T12:01:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (90, 7, 13, N'Химический состав', CAST(2.65 AS Decimal(10, 2)), CAST(N'2025-01-15T11:57:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (91, 6, 12, N'Уровень воды', CAST(5.90 AS Decimal(10, 2)), CAST(N'2025-01-16T16:37:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (92, 2, 4, N'Температура воды', CAST(9.50 AS Decimal(10, 2)), CAST(N'2025-01-16T10:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (93, 3, 6, N'Скорость течения', CAST(1.56 AS Decimal(10, 2)), CAST(N'2025-01-16T18:05:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (94, 3, 7, N'Мутность', CAST(122.00 AS Decimal(10, 2)), CAST(N'2025-01-16T08:01:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (95, 6, 12, N'Расход воды', CAST(1081.00 AS Decimal(10, 2)), CAST(N'2025-01-16T09:46:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (96, 6, 11, N'Химический состав', CAST(3.43 AS Decimal(10, 2)), CAST(N'2025-01-16T16:21:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (97, 1, 3, N'Уровень воды', CAST(4.29 AS Decimal(10, 2)), CAST(N'2025-01-17T14:58:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (98, 5, 10, N'Температура воды', CAST(10.38 AS Decimal(10, 2)), CAST(N'2025-01-17T11:02:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.190' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (99, 7, 14, N'Скорость течения', CAST(2.54 AS Decimal(10, 2)), CAST(N'2025-01-17T14:07:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:31.193' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (101, 1, 2, N'Уровень воды', CAST(4.99 AS Decimal(10, 2)), CAST(N'2025-01-01T13:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.133' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (102, 2, 5, N'Температура воды', CAST(11.79 AS Decimal(10, 2)), CAST(N'2025-01-01T13:09:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.133' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (103, 3, 6, N'Скорость течения', CAST(1.64 AS Decimal(10, 2)), CAST(N'2025-01-01T10:28:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.133' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (104, 7, 14, N'Мутность', CAST(163.00 AS Decimal(10, 2)), CAST(N'2025-01-01T10:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (105, 1, 3, N'Расход воды', CAST(1005.00 AS Decimal(10, 2)), CAST(N'2025-01-01T14:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (106, 4, 9, N'Химический состав', CAST(3.31 AS Decimal(10, 2)), CAST(N'2025-01-01T18:04:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (107, 1, 1, N'Уровень воды', CAST(5.78 AS Decimal(10, 2)), CAST(N'2025-01-02T09:31:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (108, 4, 9, N'Температура воды', CAST(13.59 AS Decimal(10, 2)), CAST(N'2025-01-02T08:03:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (109, 4, 9, N'Скорость течения', CAST(2.08 AS Decimal(10, 2)), CAST(N'2025-01-02T17:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (110, 6, 12, N'Мутность', CAST(113.00 AS Decimal(10, 2)), CAST(N'2025-01-02T08:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (111, 6, 12, N'Расход воды', CAST(1036.00 AS Decimal(10, 2)), CAST(N'2025-01-02T15:20:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.137' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (112, 1, 1, N'Химический состав', CAST(6.58 AS Decimal(10, 2)), CAST(N'2025-01-02T08:24:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (113, 6, 11, N'Уровень воды', CAST(6.42 AS Decimal(10, 2)), CAST(N'2025-01-03T20:42:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (114, 2, 4, N'Температура воды', CAST(13.02 AS Decimal(10, 2)), CAST(N'2025-01-03T19:51:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (115, 4, 9, N'Скорость течения', CAST(1.60 AS Decimal(10, 2)), CAST(N'2025-01-03T14:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (116, 3, 6, N'Мутность', CAST(200.00 AS Decimal(10, 2)), CAST(N'2025-01-03T15:27:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (117, 2, 5, N'Расход воды', CAST(853.00 AS Decimal(10, 2)), CAST(N'2025-01-03T19:19:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (118, 6, 12, N'Химический состав', CAST(7.26 AS Decimal(10, 2)), CAST(N'2025-01-03T17:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (119, 2, 4, N'Уровень воды', CAST(6.20 AS Decimal(10, 2)), CAST(N'2025-01-04T10:15:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (120, 4, 9, N'Температура воды', CAST(11.51 AS Decimal(10, 2)), CAST(N'2025-01-04T08:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (121, 5, 10, N'Скорость течения', CAST(2.21 AS Decimal(10, 2)), CAST(N'2025-01-04T17:40:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (122, 7, 14, N'Мутность', CAST(141.00 AS Decimal(10, 2)), CAST(N'2025-01-04T18:46:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (123, 6, 11, N'Расход воды', CAST(1547.00 AS Decimal(10, 2)), CAST(N'2025-01-04T16:29:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (124, 4, 8, N'Химический состав', CAST(4.60 AS Decimal(10, 2)), CAST(N'2025-01-04T10:53:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (125, 6, 11, N'Уровень воды', CAST(4.05 AS Decimal(10, 2)), CAST(N'2025-01-05T20:54:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (126, 7, 13, N'Температура воды', CAST(12.65 AS Decimal(10, 2)), CAST(N'2025-01-05T15:53:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (127, 1, 3, N'Скорость течения', CAST(2.40 AS Decimal(10, 2)), CAST(N'2025-01-05T13:24:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (128, 4, 9, N'Мутность', CAST(171.00 AS Decimal(10, 2)), CAST(N'2025-01-05T11:07:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (129, 2, 5, N'Расход воды', CAST(928.00 AS Decimal(10, 2)), CAST(N'2025-01-05T20:40:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (130, 1, 3, N'Химический состав', CAST(7.26 AS Decimal(10, 2)), CAST(N'2025-01-05T14:02:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (131, 3, 6, N'Уровень воды', CAST(3.99 AS Decimal(10, 2)), CAST(N'2025-01-06T15:59:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (132, 1, 3, N'Температура воды', CAST(10.25 AS Decimal(10, 2)), CAST(N'2025-01-06T15:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (133, 5, 10, N'Скорость течения', CAST(1.55 AS Decimal(10, 2)), CAST(N'2025-01-06T14:28:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (134, 4, 8, N'Мутность', CAST(122.00 AS Decimal(10, 2)), CAST(N'2025-01-06T13:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (135, 1, 3, N'Расход воды', CAST(1553.00 AS Decimal(10, 2)), CAST(N'2025-01-06T14:04:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.140' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (136, 7, 13, N'Химический состав', CAST(4.28 AS Decimal(10, 2)), CAST(N'2025-01-06T10:10:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (137, 4, 9, N'Уровень воды', CAST(5.30 AS Decimal(10, 2)), CAST(N'2025-01-07T10:16:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (138, 4, 8, N'Температура воды', CAST(11.61 AS Decimal(10, 2)), CAST(N'2025-01-07T17:54:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (139, 4, 9, N'Скорость течения', CAST(2.53 AS Decimal(10, 2)), CAST(N'2025-01-07T15:43:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (140, 1, 3, N'Мутность', CAST(169.00 AS Decimal(10, 2)), CAST(N'2025-01-07T17:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (141, 2, 4, N'Расход воды', CAST(1291.00 AS Decimal(10, 2)), CAST(N'2025-01-07T17:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (142, 1, 2, N'Химический состав', CAST(6.59 AS Decimal(10, 2)), CAST(N'2025-01-07T15:11:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (143, 6, 12, N'Уровень воды', CAST(6.59 AS Decimal(10, 2)), CAST(N'2025-01-08T14:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (144, 3, 6, N'Температура воды', CAST(11.23 AS Decimal(10, 2)), CAST(N'2025-01-08T10:59:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (145, 7, 14, N'Скорость течения', CAST(1.67 AS Decimal(10, 2)), CAST(N'2025-01-08T12:37:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (146, 1, 1, N'Мутность', CAST(143.00 AS Decimal(10, 2)), CAST(N'2025-01-08T12:09:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (147, 4, 8, N'Расход воды', CAST(1267.00 AS Decimal(10, 2)), CAST(N'2025-01-08T18:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.143' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (148, 4, 9, N'Химический состав', CAST(6.28 AS Decimal(10, 2)), CAST(N'2025-01-08T17:34:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.147' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (149, 1, 3, N'Уровень воды', CAST(5.19 AS Decimal(10, 2)), CAST(N'2025-01-09T18:17:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.147' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (150, 5, 10, N'Температура воды', CAST(13.33 AS Decimal(10, 2)), CAST(N'2025-01-09T08:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T04:01:35.147' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1002, 4, 9, N'Уровень воды', CAST(4.35 AS Decimal(10, 2)), CAST(N'2025-01-01T13:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.367' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1003, 2, 4, N'Температура воды', CAST(11.01 AS Decimal(10, 2)), CAST(N'2025-01-01T08:03:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.370' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1004, 4, 9, N'Скорость течения', CAST(2.40 AS Decimal(10, 2)), CAST(N'2025-01-01T14:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.370' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1005, 6, 12, N'Мутность', CAST(172.00 AS Decimal(10, 2)), CAST(N'2025-01-01T17:53:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.373' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1006, 1, 3, N'Расход воды', CAST(1099.00 AS Decimal(10, 2)), CAST(N'2025-01-01T08:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.373' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1007, 4, 9, N'Химический состав', CAST(5.00 AS Decimal(10, 2)), CAST(N'2025-01-01T20:23:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.373' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1008, 5, 10, N'Уровень воды', CAST(6.02 AS Decimal(10, 2)), CAST(N'2025-01-02T17:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.377' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1009, 6, 12, N'Температура воды', CAST(13.26 AS Decimal(10, 2)), CAST(N'2025-01-02T08:24:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.377' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1010, 1, 3, N'Скорость течения', CAST(1.78 AS Decimal(10, 2)), CAST(N'2025-01-02T20:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.377' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1011, 4, 8, N'Мутность', CAST(162.00 AS Decimal(10, 2)), CAST(N'2025-01-02T17:57:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:15:57.377' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1012, 7, 13, N'Уровень воды', CAST(3.79 AS Decimal(10, 2)), CAST(N'2025-01-01T09:31:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.790' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1013, 1, 3, N'Температура воды', CAST(13.75 AS Decimal(10, 2)), CAST(N'2025-01-01T20:51:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.793' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1014, 7, 13, N'Скорость течения', CAST(2.00 AS Decimal(10, 2)), CAST(N'2025-01-01T14:45:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.793' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1015, 1, 1, N'Мутность', CAST(164.00 AS Decimal(10, 2)), CAST(N'2025-01-01T13:45:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.793' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1016, 6, 12, N'Расход воды', CAST(1052.00 AS Decimal(10, 2)), CAST(N'2025-01-01T11:02:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.797' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1017, 4, 9, N'Химический состав', CAST(4.79 AS Decimal(10, 2)), CAST(N'2025-01-01T12:36:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.797' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1018, 6, 12, N'Уровень воды', CAST(6.30 AS Decimal(10, 2)), CAST(N'2025-01-02T18:15:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.797' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1019, 4, 9, N'Температура воды', CAST(11.48 AS Decimal(10, 2)), CAST(N'2025-01-02T09:31:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1020, 2, 5, N'Скорость течения', CAST(1.20 AS Decimal(10, 2)), CAST(N'2025-01-02T14:30:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1021, 3, 6, N'Мутность', CAST(200.00 AS Decimal(10, 2)), CAST(N'2025-01-02T20:42:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1022, 6, 12, N'Расход воды', CAST(780.00 AS Decimal(10, 2)), CAST(N'2025-01-02T16:12:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1023, 6, 12, N'Химический состав', CAST(6.29 AS Decimal(10, 2)), CAST(N'2025-01-02T14:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1024, 3, 7, N'Уровень воды', CAST(4.33 AS Decimal(10, 2)), CAST(N'2025-01-03T18:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1025, 1, 3, N'Температура воды', CAST(13.39 AS Decimal(10, 2)), CAST(N'2025-01-03T15:23:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1026, 5, 10, N'Скорость течения', CAST(1.88 AS Decimal(10, 2)), CAST(N'2025-01-03T16:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1027, 1, 3, N'Мутность', CAST(182.00 AS Decimal(10, 2)), CAST(N'2025-01-03T10:22:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1028, 3, 7, N'Расход воды', CAST(711.00 AS Decimal(10, 2)), CAST(N'2025-01-03T13:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1029, 1, 1, N'Химический состав', CAST(7.45 AS Decimal(10, 2)), CAST(N'2025-01-03T12:53:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1030, 3, 6, N'Уровень воды', CAST(5.27 AS Decimal(10, 2)), CAST(N'2025-01-04T10:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1031, 6, 12, N'Температура воды', CAST(9.85 AS Decimal(10, 2)), CAST(N'2025-01-04T17:08:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1032, 3, 6, N'Скорость течения', CAST(2.39 AS Decimal(10, 2)), CAST(N'2025-01-04T18:23:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1033, 6, 11, N'Мутность', CAST(170.00 AS Decimal(10, 2)), CAST(N'2025-01-04T12:26:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1034, 3, 7, N'Расход воды', CAST(804.00 AS Decimal(10, 2)), CAST(N'2025-01-04T18:54:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1035, 2, 4, N'Химический состав', CAST(5.85 AS Decimal(10, 2)), CAST(N'2025-01-04T15:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1036, 6, 12, N'Уровень воды', CAST(4.35 AS Decimal(10, 2)), CAST(N'2025-01-05T17:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1037, 2, 4, N'Температура воды', CAST(11.79 AS Decimal(10, 2)), CAST(N'2025-01-05T19:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.800' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1038, 7, 13, N'Скорость течения', CAST(2.43 AS Decimal(10, 2)), CAST(N'2025-01-05T09:36:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1039, 5, 10, N'Мутность', CAST(116.00 AS Decimal(10, 2)), CAST(N'2025-01-05T15:30:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1040, 6, 11, N'Расход воды', CAST(1232.00 AS Decimal(10, 2)), CAST(N'2025-01-05T19:18:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1042, 5, 10, N'Уровень воды', CAST(6.57 AS Decimal(10, 2)), CAST(N'2025-01-06T14:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1043, 1, 2, N'Температура воды', CAST(11.13 AS Decimal(10, 2)), CAST(N'2025-01-06T16:45:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1044, 1, 1, N'Скорость течения', CAST(1.26 AS Decimal(10, 2)), CAST(N'2025-01-06T17:34:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1045, 3, 6, N'Мутность', CAST(201.00 AS Decimal(10, 2)), CAST(N'2025-01-06T19:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1046, 7, 14, N'Расход воды', CAST(956.00 AS Decimal(10, 2)), CAST(N'2025-01-06T14:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1047, 3, 7, N'Химический состав', CAST(6.40 AS Decimal(10, 2)), CAST(N'2025-01-06T18:24:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1048, 4, 8, N'Уровень воды', CAST(4.50 AS Decimal(10, 2)), CAST(N'2025-01-07T09:41:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1049, 6, 11, N'Температура воды', CAST(10.21 AS Decimal(10, 2)), CAST(N'2025-01-07T10:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1050, 4, 9, N'Скорость течения', CAST(2.43 AS Decimal(10, 2)), CAST(N'2025-01-07T10:17:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1051, 1, 2, N'Мутность', CAST(205.00 AS Decimal(10, 2)), CAST(N'2025-01-07T13:29:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.803' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1052, 2, 4, N'Расход воды', CAST(1077.00 AS Decimal(10, 2)), CAST(N'2025-01-07T15:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1053, 3, 6, N'Химический состав', CAST(7.92 AS Decimal(10, 2)), CAST(N'2025-01-07T09:51:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1054, 5, 10, N'Уровень воды', CAST(3.81 AS Decimal(10, 2)), CAST(N'2025-01-08T12:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1055, 3, 6, N'Температура воды', CAST(13.08 AS Decimal(10, 2)), CAST(N'2025-01-08T13:55:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1056, 1, 3, N'Скорость течения', CAST(1.21 AS Decimal(10, 2)), CAST(N'2025-01-08T13:47:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1057, 2, 4, N'Мутность', CAST(205.00 AS Decimal(10, 2)), CAST(N'2025-01-08T08:46:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1058, 7, 13, N'Расход воды', CAST(1384.00 AS Decimal(10, 2)), CAST(N'2025-01-08T20:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1059, 6, 11, N'Химический состав', CAST(5.43 AS Decimal(10, 2)), CAST(N'2025-01-08T17:01:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1060, 6, 12, N'Уровень воды', CAST(6.58 AS Decimal(10, 2)), CAST(N'2025-01-09T15:04:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1061, 1, 2, N'Температура воды', CAST(10.10 AS Decimal(10, 2)), CAST(N'2025-01-09T08:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1062, 1, 3, N'Скорость течения', CAST(1.52 AS Decimal(10, 2)), CAST(N'2025-01-09T08:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1063, 7, 13, N'Мутность', CAST(162.00 AS Decimal(10, 2)), CAST(N'2025-01-09T16:46:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1064, 3, 7, N'Расход воды', CAST(944.00 AS Decimal(10, 2)), CAST(N'2025-01-09T08:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1065, 4, 8, N'Химический состав', CAST(5.97 AS Decimal(10, 2)), CAST(N'2025-01-09T10:16:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1066, 2, 5, N'Уровень воды', CAST(6.10 AS Decimal(10, 2)), CAST(N'2025-01-10T16:40:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1067, 1, 1, N'Температура воды', CAST(11.80 AS Decimal(10, 2)), CAST(N'2025-01-10T09:06:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.807' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1068, 2, 5, N'Скорость течения', CAST(1.55 AS Decimal(10, 2)), CAST(N'2025-01-10T19:22:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1069, 1, 3, N'Мутность', CAST(142.00 AS Decimal(10, 2)), CAST(N'2025-01-10T18:59:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1070, 1, 1, N'Расход воды', CAST(1551.00 AS Decimal(10, 2)), CAST(N'2025-01-10T15:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1071, 7, 13, N'Химический состав', CAST(4.17 AS Decimal(10, 2)), CAST(N'2025-01-10T19:23:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1072, 1, 1, N'Уровень воды', CAST(4.23 AS Decimal(10, 2)), CAST(N'2025-01-11T08:29:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1073, 3, 7, N'Температура воды', CAST(12.76 AS Decimal(10, 2)), CAST(N'2025-01-11T14:08:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1074, 6, 12, N'Скорость течения', CAST(1.59 AS Decimal(10, 2)), CAST(N'2025-01-11T17:17:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1075, 4, 9, N'Мутность', CAST(146.00 AS Decimal(10, 2)), CAST(N'2025-01-11T15:38:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1076, 1, 3, N'Расход воды', CAST(1626.00 AS Decimal(10, 2)), CAST(N'2025-01-11T12:36:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1077, 5, 10, N'Химический состав', CAST(3.69 AS Decimal(10, 2)), CAST(N'2025-01-11T15:09:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1078, 3, 7, N'Уровень воды', CAST(3.85 AS Decimal(10, 2)), CAST(N'2025-01-12T20:41:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1079, 1, 2, N'Температура воды', CAST(9.99 AS Decimal(10, 2)), CAST(N'2025-01-12T12:59:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1080, 7, 14, N'Скорость течения', CAST(1.47 AS Decimal(10, 2)), CAST(N'2025-01-12T16:47:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1081, 4, 8, N'Мутность', CAST(174.00 AS Decimal(10, 2)), CAST(N'2025-01-12T15:33:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1082, 6, 12, N'Расход воды', CAST(1421.00 AS Decimal(10, 2)), CAST(N'2025-01-12T15:53:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1083, 4, 9, N'Химический состав', CAST(5.04 AS Decimal(10, 2)), CAST(N'2025-01-12T13:39:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1084, 2, 5, N'Уровень воды', CAST(6.41 AS Decimal(10, 2)), CAST(N'2025-01-13T19:00:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1085, 1, 1, N'Температура воды', CAST(10.21 AS Decimal(10, 2)), CAST(N'2025-01-13T17:45:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1086, 4, 9, N'Скорость течения', CAST(2.43 AS Decimal(10, 2)), CAST(N'2025-01-13T08:24:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1087, 6, 11, N'Мутность', CAST(189.00 AS Decimal(10, 2)), CAST(N'2025-01-13T08:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.810' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1088, 7, 14, N'Расход воды', CAST(1445.00 AS Decimal(10, 2)), CAST(N'2025-01-13T12:19:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1089, 6, 11, N'Химический состав', CAST(6.55 AS Decimal(10, 2)), CAST(N'2025-01-13T09:30:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1090, 2, 5, N'Уровень воды', CAST(5.99 AS Decimal(10, 2)), CAST(N'2025-01-14T18:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1091, 5, 10, N'Температура воды', CAST(12.41 AS Decimal(10, 2)), CAST(N'2025-01-14T15:56:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1092, 5, 10, N'Скорость течения', CAST(1.57 AS Decimal(10, 2)), CAST(N'2025-01-14T13:08:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1093, 2, 5, N'Мутность', CAST(145.00 AS Decimal(10, 2)), CAST(N'2025-01-14T20:43:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1094, 4, 8, N'Расход воды', CAST(1590.00 AS Decimal(10, 2)), CAST(N'2025-01-14T09:37:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1095, 4, 9, N'Химический состав', CAST(3.15 AS Decimal(10, 2)), CAST(N'2025-01-14T18:01:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1096, 5, 10, N'Уровень воды', CAST(6.55 AS Decimal(10, 2)), CAST(N'2025-01-15T19:50:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1097, 1, 3, N'Температура воды', CAST(9.40 AS Decimal(10, 2)), CAST(N'2025-01-15T20:32:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1098, 6, 12, N'Скорость течения', CAST(1.60 AS Decimal(10, 2)), CAST(N'2025-01-15T16:12:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1099, 3, 7, N'Мутность', CAST(189.00 AS Decimal(10, 2)), CAST(N'2025-01-15T08:57:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1100, 2, 5, N'Расход воды', CAST(814.00 AS Decimal(10, 2)), CAST(N'2025-01-15T17:27:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1101, 3, 6, N'Химический состав', CAST(7.53 AS Decimal(10, 2)), CAST(N'2025-01-15T11:36:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1102, 6, 11, N'Уровень воды', CAST(5.36 AS Decimal(10, 2)), CAST(N'2025-01-16T18:49:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1103, 4, 9, N'Температура воды', CAST(11.53 AS Decimal(10, 2)), CAST(N'2025-01-16T20:07:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1104, 1, 1, N'Скорость течения', CAST(2.28 AS Decimal(10, 2)), CAST(N'2025-01-16T11:43:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1105, 6, 11, N'Мутность', CAST(184.00 AS Decimal(10, 2)), CAST(N'2025-01-16T17:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.813' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1106, 3, 6, N'Расход воды', CAST(1549.00 AS Decimal(10, 2)), CAST(N'2025-01-16T12:01:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.817' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1107, 5, 10, N'Химический состав', CAST(6.65 AS Decimal(10, 2)), CAST(N'2025-01-16T11:43:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.817' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1108, 6, 12, N'Уровень воды', CAST(4.16 AS Decimal(10, 2)), CAST(N'2025-01-17T12:28:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.817' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1109, 3, 7, N'Температура воды', CAST(10.67 AS Decimal(10, 2)), CAST(N'2025-01-17T16:44:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.817' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1110, 6, 11, N'Скорость течения', CAST(1.55 AS Decimal(10, 2)), CAST(N'2025-01-17T09:35:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.817' AS DateTime))
GO
INSERT [dbo].[Measurements] ([Id], [WaterObjectId], [PostId], [MeasurementType], [Value], [MeasureDate], [UserId], [CreatedAt]) VALUES (1111, 2, 4, N'Мутность', CAST(122.00 AS Decimal(10, 2)), CAST(N'2025-01-17T20:17:00.000' AS DateTime), 1, CAST(N'2026-06-03T16:32:57.817' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Measurements] OFF
GO
SET IDENTITY_INSERT [dbo].[Posts] ON 
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (1, N'Пост РС-1 (верховья)', 1, N'RS001', CAST(62.500000 AS Decimal(9, 6)), CAST(42.000000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (2, N'Пост РС-2 (среднее)', 1, N'RS002', CAST(62.000000 AS Decimal(9, 6)), CAST(42.500000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (3, N'Пост РС-3 (низовья)', 1, N'RS003', CAST(61.500000 AS Decimal(9, 6)), CAST(43.000000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (4, N'Пост ОЗ-1 (север)', 2, N'OZ001', CAST(61.800000 AS Decimal(9, 6)), CAST(38.800000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (5, N'Пост ОЗ-2 (юг)', 2, N'OZ002', CAST(61.200000 AS Decimal(9, 6)), CAST(39.200000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (6, N'Пост ВЦ-1 (плотина)', 3, N'VC001', CAST(58.800000 AS Decimal(9, 6)), CAST(47.700000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (7, N'Пост ВЦ-2 (водосбор)', 3, N'VC002', CAST(58.200000 AS Decimal(9, 6)), CAST(48.300000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (8, N'Пост РВ-1 (исток)', 4, N'RV001', CAST(62.000000 AS Decimal(9, 6)), CAST(47.000000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (9, N'Пост РВ-2 (устье)', 4, N'RV002', CAST(61.000000 AS Decimal(9, 6)), CAST(48.000000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (10, N'Пост ОЮ-1', 5, N'OY001', CAST(52.700000 AS Decimal(9, 6)), CAST(42.800000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (11, N'Пост РЮЗ-1', 6, N'RYZ001', CAST(52.800000 AS Decimal(9, 6)), CAST(38.700000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (12, N'Пост РЮЗ-2', 6, N'RYZ002', CAST(52.200000 AS Decimal(9, 6)), CAST(39.300000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (13, N'Пост ЗВ-1', 7, N'ZV001', CAST(52.300000 AS Decimal(9, 6)), CAST(47.200000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
INSERT [dbo].[Posts] ([Id], [Name], [WaterObjectId], [Code], [Latitude], [Longitude], [CreatedAt]) VALUES (14, N'Пост ЗВ-2', 7, N'ZV002', CAST(51.700000 AS Decimal(9, 6)), CAST(47.800000 AS Decimal(9, 6)), CAST(N'2026-06-03T04:01:05.110' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Posts] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([Id], [Login], [Password], [Role], [CreatedAt]) VALUES (1, N'admin', N'admin', N'Admin', CAST(N'2026-06-03T04:01:05.097' AS DateTime))
GO
INSERT [dbo].[Users] ([Id], [Login], [Password], [Role], [CreatedAt]) VALUES (2, N'hydrolog123', N'hydrolog123', N'Hydrologist', CAST(N'2026-06-03T04:01:05.097' AS DateTime))
GO
INSERT [dbo].[Users] ([Id], [Login], [Password], [Role], [CreatedAt]) VALUES (3, N'operator', N'operator', N'Operator', CAST(N'2026-06-03T04:01:05.097' AS DateTime))
GO
INSERT [dbo].[Users] ([Id], [Login], [Password], [Role], [CreatedAt]) VALUES (4, N'tashiroth', N'tashiroth', N'Admin', CAST(N'2026-06-03T04:09:47.613' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET IDENTITY_INSERT [dbo].[WaterObjects] ON 
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (1, N'Река Северная', N'Река', CAST(62.000000 AS Decimal(9, 6)), CAST(42.500000 AS Decimal(9, 6)), N'Крупная река в северной части региона', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (2, N'Озеро Западное', N'Озеро', CAST(61.500000 AS Decimal(9, 6)), CAST(39.000000 AS Decimal(9, 6)), N'Озеро в западной возвышенности', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (3, N'Водохранилище Центральное', N'Водохранилище', CAST(58.500000 AS Decimal(9, 6)), CAST(48.000000 AS Decimal(9, 6)), N'Крупное водохранилище', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (4, N'Река Восточная', N'Река', CAST(61.500000 AS Decimal(9, 6)), CAST(47.500000 AS Decimal(9, 6)), N'Река в восточной части', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (5, N'Озеро Южное', N'Озеро', CAST(52.500000 AS Decimal(9, 6)), CAST(43.000000 AS Decimal(9, 6)), N'Озеро в южной части', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (6, N'Река Юго-Западная', N'Река', CAST(52.500000 AS Decimal(9, 6)), CAST(39.000000 AS Decimal(9, 6)), N'Река в юго-западном районе', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
INSERT [dbo].[WaterObjects] ([Id], [Name], [Type], [Latitude], [Longitude], [Description], [CreatedAt]) VALUES (7, N'Залив Восточный', N'Озеро', CAST(52.000000 AS Decimal(9, 6)), CAST(47.500000 AS Decimal(9, 6)), N'Залив на востоке', CAST(N'2026-06-03T04:01:05.103' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[WaterObjects] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__5E55825B07CC99DA]    Script Date: 03.06.2026 19:27:41 ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[Login] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Measurements] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Posts] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ('Operator') FOR [Role]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[WaterObjects] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Measurements]  WITH CHECK ADD  CONSTRAINT [FK_Measurements_Posts] FOREIGN KEY([PostId])
REFERENCES [dbo].[Posts] ([Id])
GO
ALTER TABLE [dbo].[Measurements] CHECK CONSTRAINT [FK_Measurements_Posts]
GO
ALTER TABLE [dbo].[Measurements]  WITH CHECK ADD  CONSTRAINT [FK_Measurements_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([Id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[Measurements] CHECK CONSTRAINT [FK_Measurements_Users]
GO
ALTER TABLE [dbo].[Measurements]  WITH CHECK ADD  CONSTRAINT [FK_Measurements_WaterObjects] FOREIGN KEY([WaterObjectId])
REFERENCES [dbo].[WaterObjects] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Measurements] CHECK CONSTRAINT [FK_Measurements_WaterObjects]
GO
ALTER TABLE [dbo].[Posts]  WITH CHECK ADD  CONSTRAINT [FK_Posts_WaterObjects] FOREIGN KEY([WaterObjectId])
REFERENCES [dbo].[WaterObjects] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Posts] CHECK CONSTRAINT [FK_Posts_WaterObjects]
GO
USE [master]
GO
ALTER DATABASE [HydrologicaDB] SET  READ_WRITE 
GO
