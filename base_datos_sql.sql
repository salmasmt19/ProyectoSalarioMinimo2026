USE [master]
GO
/****** Objeto: Database [ProyectoSalarioMinimo] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
CREATE DATABASE [ProyectoSalarioMinimo]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'ProyectoSalarioMinimo', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS02\MSSQL\DATA\ProyectoSalarioMinimo.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'ProyectoSalarioMinimo_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS02\MSSQL\DATA\ProyectoSalarioMinimo_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ProyectoSalarioMinimo].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ARITHABORT OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET  ENABLE_BROKER 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET  MULTI_USER 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET QUERY_STORE = ON
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [ProyectoSalarioMinimo]
GO
/****** Objeto: Table [dbo].[CanastaAlimentaria] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CanastaAlimentaria](
	[id_canasta] [int] IDENTITY(1,1) NOT NULL,
	[año] [int] NOT NULL,
	[mes] [int] NOT NULL,
	[ambito] [varchar](20) NOT NULL,
	[costo_canasta] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_canasta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Profesion] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Profesion](
	[id_profesion] [int] NOT NULL,
	[nombre_profesion] [varchar](250) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_profesion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Salario] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Salario](
	[id_salario] [int] IDENTITY(1,1) NOT NULL,
	[año] [int] NOT NULL,
	[id_profesion] [int] NOT NULL,
	[id_zona] [int] NOT NULL,
	[salario_diario] [decimal](10, 2) NOT NULL,
	[salario_mensual] [decimal](12, 2) NOT NULL,
	[salario_anual] [decimal](12, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_salario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[SalarioGeneral] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SalarioGeneral](
	[id_salario_general] [int] IDENTITY(1,1) NOT NULL,
	[año] [int] NOT NULL,
	[id_zona] [int] NOT NULL,
	[salario_diario] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_salario_general] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Zona] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Zona](
	[id_zona] [int] NOT NULL,
	[nombre_zona] [varchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_zona] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[CanastaAlimentaria] ON 

INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (1, 2020, 1, N'rural', CAST(1255.26 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (2, 2020, 1, N'urbana', CAST(1653.99 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (3, 2020, 2, N'rural', CAST(1264.80 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (4, 2020, 2, N'urbana', CAST(1663.30 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (5, 2020, 3, N'rural', CAST(1278.35 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (6, 2020, 3, N'urbana', CAST(1676.85 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (7, 2020, 4, N'rural', CAST(1279.37 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (8, 2020, 4, N'urbana', CAST(1677.69 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (9, 2020, 5, N'rural', CAST(1289.46 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (10, 2020, 5, N'urbana', CAST(1689.30 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (11, 2020, 6, N'rural', CAST(1279.09 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (12, 2020, 6, N'urbana', CAST(1679.08 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (13, 2020, 7, N'rural', CAST(1287.59 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (14, 2020, 7, N'urbana', CAST(1688.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (15, 2020, 8, N'rural', CAST(1299.30 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (16, 2020, 8, N'urbana', CAST(1702.28 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (17, 2020, 9, N'rural', CAST(1308.91 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (18, 2020, 9, N'urbana', CAST(1713.31 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (19, 2020, 10, N'rural', CAST(1319.60 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (20, 2020, 10, N'urbana', CAST(1724.37 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (21, 2020, 11, N'rural', CAST(1315.69 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (22, 2020, 11, N'urbana', CAST(1721.00 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (23, 2020, 12, N'rural', CAST(1306.48 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (24, 2020, 12, N'urbana', CAST(1713.89 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (25, 2021, 1, N'rural', CAST(1313.46 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (26, 2021, 1, N'urbana', CAST(1725.66 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (27, 2021, 2, N'rural', CAST(1313.69 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (28, 2021, 2, N'urbana', CAST(1728.88 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (29, 2021, 3, N'rural', CAST(1326.23 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (30, 2021, 3, N'urbana', CAST(1741.89 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (31, 2021, 4, N'rural', CAST(1344.23 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (32, 2021, 4, N'urbana', CAST(1759.59 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (33, 2021, 5, N'rural', CAST(1360.83 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (34, 2021, 5, N'urbana', CAST(1778.98 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (35, 2021, 6, N'rural', CAST(1370.74 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (36, 2021, 6, N'urbana', CAST(1793.40 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (37, 2021, 7, N'rural', CAST(1383.84 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (38, 2021, 7, N'urbana', CAST(1810.09 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (39, 2021, 8, N'rural', CAST(1399.36 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (40, 2021, 8, N'urbana', CAST(1828.54 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (41, 2021, 9, N'rural', CAST(1417.04 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (42, 2021, 9, N'urbana', CAST(1847.27 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (43, 2021, 10, N'rural', CAST(1418.86 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (44, 2021, 10, N'urbana', CAST(1850.69 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (45, 2021, 11, N'rural', CAST(1447.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (46, 2021, 11, N'urbana', CAST(1879.04 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (47, 2021, 12, N'rural', CAST(1463.43 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (48, 2021, 12, N'urbana', CAST(1901.66 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (49, 2022, 1, N'rural', CAST(1481.10 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (50, 2022, 1, N'urbana', CAST(1930.38 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (51, 2022, 2, N'rural', CAST(1496.32 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (52, 2022, 2, N'urbana', CAST(1950.26 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (53, 2022, 3, N'rural', CAST(1517.96 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (54, 2022, 3, N'urbana', CAST(1974.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (55, 2022, 4, N'rural', CAST(1522.44 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (56, 2022, 4, N'urbana', CAST(1978.54 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (57, 2022, 5, N'rural', CAST(1523.90 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (58, 2022, 5, N'urbana', CAST(1982.45 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (59, 2022, 6, N'rural', CAST(1544.88 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (60, 2022, 6, N'urbana', CAST(2011.99 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (61, 2022, 7, N'rural', CAST(1566.95 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (62, 2022, 7, N'urbana', CAST(2042.89 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (63, 2022, 8, N'rural', CAST(1600.18 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (64, 2022, 8, N'urbana', CAST(2086.21 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (65, 2022, 9, N'rural', CAST(1625.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (66, 2022, 9, N'urbana', CAST(2114.03 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (67, 2022, 10, N'rural', CAST(1624.24 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (68, 2022, 10, N'urbana', CAST(2112.10 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (69, 2022, 11, N'rural', CAST(1620.78 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (70, 2022, 11, N'urbana', CAST(2110.39 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (71, 2022, 12, N'rural', CAST(1630.95 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (72, 2022, 12, N'urbana', CAST(2124.70 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (73, 2023, 1, N'rural', CAST(1644.23 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (74, 2023, 1, N'urbana', CAST(2143.72 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (75, 2023, 2, N'rural', CAST(1652.42 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (76, 2023, 2, N'urbana', CAST(2154.80 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (77, 2023, 3, N'rural', CAST(1659.09 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (78, 2023, 3, N'urbana', CAST(2164.51 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (79, 2023, 4, N'rural', CAST(1666.91 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (80, 2023, 4, N'urbana', CAST(2173.93 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (81, 2023, 5, N'rural', CAST(1666.33 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (82, 2023, 5, N'urbana', CAST(2177.45 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (83, 2023, 6, N'rural', CAST(1663.17 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (84, 2023, 6, N'urbana', CAST(2179.44 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (85, 2023, 7, N'rural', CAST(1672.74 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (86, 2023, 7, N'urbana', CAST(2192.71 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (87, 2023, 8, N'rural', CAST(1699.49 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (88, 2023, 8, N'urbana', CAST(2220.46 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (89, 2023, 9, N'rural', CAST(1721.14 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (90, 2023, 9, N'urbana', CAST(2243.12 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (91, 2023, 10, N'rural', CAST(1701.52 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (92, 2023, 10, N'urbana', CAST(2224.83 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (93, 2023, 11, N'rural', CAST(1703.61 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (94, 2023, 11, N'urbana', CAST(2225.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (95, 2023, 12, N'rural', CAST(1743.61 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (96, 2023, 12, N'urbana', CAST(2269.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (97, 2024, 1, N'rural', CAST(1798.56 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (98, 2024, 1, N'urbana', CAST(2328.59 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (99, 2024, 2, N'rural', CAST(1756.08 AS Decimal(10, 2)))
GO
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (100, 2024, 2, N'urbana', CAST(2293.38 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (101, 2024, 3, N'rural', CAST(1750.51 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (102, 2024, 3, N'urbana', CAST(2287.66 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (103, 2024, 4, N'rural', CAST(1761.74 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (104, 2024, 4, N'urbana', CAST(2298.82 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (105, 2024, 5, N'rural', CAST(1767.03 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (106, 2024, 5, N'urbana', CAST(2304.37 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (107, 2024, 6, N'rural', CAST(1759.79 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (108, 2024, 6, N'urbana', CAST(2302.24 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (109, 2024, 7, N'rural', CAST(1804.36 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (110, 2024, 7, N'urbana', CAST(2352.34 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (111, 2024, 8, N'rural', CAST(1800.55 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (112, 2024, 8, N'urbana', CAST(2354.65 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (113, 2024, 9, N'rural', CAST(1786.88 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (114, 2024, 9, N'urbana', CAST(2344.06 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (115, 2024, 10, N'rural', CAST(1791.69 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (116, 2024, 10, N'urbana', CAST(2349.71 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (117, 2024, 11, N'rural', CAST(1799.17 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (118, 2024, 11, N'urbana', CAST(2359.10 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (119, 2024, 12, N'rural', CAST(1799.71 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (120, 2024, 12, N'urbana', CAST(2363.67 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (121, 2025, 1, N'rural', CAST(1795.77 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (122, 2025, 1, N'urbana', CAST(2366.33 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (123, 2025, 2, N'rural', CAST(1787.36 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (124, 2025, 2, N'urbana', CAST(2364.01 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (125, 2025, 3, N'rural', CAST(1797.48 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (126, 2025, 3, N'urbana', CAST(2379.47 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (127, 2025, 4, N'rural', CAST(1814.57 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (128, 2025, 4, N'urbana', CAST(2400.01 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (129, 2025, 5, N'rural', CAST(1844.87 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (130, 2025, 5, N'urbana', CAST(2429.80 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (131, 2025, 6, N'rural', CAST(1850.82 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (132, 2025, 6, N'urbana', CAST(2441.49 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (133, 2025, 7, N'rural', CAST(1856.91 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (134, 2025, 7, N'urbana', CAST(2453.34 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (135, 2025, 8, N'rural', CAST(1850.73 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (136, 2025, 8, N'urbana', CAST(2452.05 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (137, 2025, 9, N'rural', CAST(1850.65 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (138, 2025, 9, N'urbana', CAST(2454.74 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (139, 2025, 10, N'rural', CAST(1844.15 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (140, 2025, 10, N'urbana', CAST(2450.01 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (141, 2025, 11, N'rural', CAST(1854.63 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (142, 2025, 11, N'urbana', CAST(2462.71 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (143, 2025, 12, N'rural', CAST(1854.39 AS Decimal(10, 2)))
INSERT [dbo].[CanastaAlimentaria] ([id_canasta], [año], [mes], [ambito], [costo_canasta]) VALUES (144, 2025, 12, N'urbana', CAST(2467.15 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[CanastaAlimentaria] OFF
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Index [UQ_Canasta] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
ALTER TABLE [dbo].[CanastaAlimentaria] ADD  CONSTRAINT [UQ_Canasta] UNIQUE NONCLUSTERED 
(
	[año] ASC,
	[mes] ASC,
	[ambito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto: Index [UQ_Salario] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
ALTER TABLE [dbo].[Salario] ADD  CONSTRAINT [UQ_Salario] UNIQUE NONCLUSTERED 
(
	[año] ASC,
	[id_profesion] ASC,
	[id_zona] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto: Index [UQ_SalarioGeneral] Fecha de script: 02/12/2026 07:48:52 p. m. ******/
ALTER TABLE [dbo].[SalarioGeneral] ADD  CONSTRAINT [UQ_SalarioGeneral] UNIQUE NONCLUSTERED 
(
	[año] ASC,
	[id_zona] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Salario]  WITH CHECK ADD FOREIGN KEY([id_profesion])
REFERENCES [dbo].[Profesion] ([id_profesion])
GO
ALTER TABLE [dbo].[Salario]  WITH CHECK ADD FOREIGN KEY([id_zona])
REFERENCES [dbo].[Zona] ([id_zona])
GO
ALTER TABLE [dbo].[SalarioGeneral]  WITH CHECK ADD FOREIGN KEY([id_zona])
REFERENCES [dbo].[Zona] ([id_zona])
GO
USE [master]
GO
ALTER DATABASE [ProyectoSalarioMinimo] SET  READ_WRITE 
GO
