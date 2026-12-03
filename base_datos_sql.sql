USE [master]
GO
/****** Objeto: Database [ProyectoSalarioMinimo] Fecha de script: 02/12/2026 09:37:40 p. m. ******/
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
/****** Objeto: Table [dbo].[CanastaAlimentaria] Fecha de script: 02/12/2026 09:37:40 p. m. ******/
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
/****** Objeto: Table [dbo].[Profesion] Fecha de script: 02/12/2026 09:37:40 p. m. ******/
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
/****** Objeto: Table [dbo].[Salario] Fecha de script: 02/12/2026 09:37:40 p. m. ******/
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
/****** Objeto: Table [dbo].[SalarioGeneral] Fecha de script: 02/12/2026 09:37:40 p. m. ******/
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
/****** Objeto: Table [dbo].[Zona] Fecha de script: 02/12/2026 09:37:40 p. m. ******/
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
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (1, N'Albañilería, oficial de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (2, N'Boticas, farmacias y droguería, dependiente(a) de mostrador en')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (3, N'Buldozer y/o traxcavo, operador(a) de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (4, N'Cajero(a) de máquina registradora')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (5, N'Cantinero(a) preparador de bebidas')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (6, N'Carpintero(a) de obra negra')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (7, N'Carpintero(a) en la fabricación y reparación de muebles, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (8, N'Cocinero(a), mayor(a) en restaurantes, fondas y demás establecimientos de preparación y venta de alimentos')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (9, N'Colchones, oficial en fabricación y reparación de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (10, N'Colocador(a) de mosaicos y azulejos, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (11, N'Construcción de edificios y casas habitación, yesero(a) en')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (12, N'Cortador(a) en talleres y fábricas de manufactura de calzado, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (13, N'Costurero(a) en confección de ropa en talleres o fábricas')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (14, N'Costurero(a) en confección de ropa en trabajo a domicilio')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (15, N'Chofer acomodador(a) de automóviles en estacionamientos')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (16, N'Chofer de camión de carga en general')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (17, N'Chofer de camioneta de carga en general')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (18, N'Chofer operador(a) de vehículos con grúa')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (19, N'Draga, operador(a) de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (20, N'Ebanista en fabricación y reparación de muebles, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (21, N'Electricista instalador(a) y reparador(a) de instalaciones eléctricas, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (22, N'Electricista en la reparación de automóviles y camiones, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (23, N'Electricista reparador(a) de motores y/o generadores en talleres de servicio, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (24, N'Empleado(a) de góndola, anaquel o sección en tienda de autoservicio')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (25, N'Encargado(a) de bodega y/o almacén')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (26, N'Ferreterías y tlapalerías, dependiente(a) en')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (27, N'Fogonero(a) de calderas de vapor')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (28, N'Gasolinero(a), oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (29, N'Herrería, oficial de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (30, N'Hojalatero(a) en la reparación de automóviles y camiones, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (31, N'Jornalero(a) agrícola')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (32, N'Lubricador(a) de automóviles, camiones y otros vehículos de motor')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (33, N'Manejador(a) en granja avícola')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (34, N'Maquinaria agrícola, operador(a) de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (35, N'Máquinas para madera en general, oficial operador(a) de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (36, N'Mecánico(a) en reparación de automóviles y camiones, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (37, N'Montador(a) en talleres y fábricas de calzado, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (38, N'Peluquero(a) y cultor(a) de belleza')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (39, N'Pintor(a) de automóviles y camiones, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (40, N'Pintor(a) de casas, edificios y construcciones en general, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (41, N'Planchador(a) a máquina en tintorerías, lavandería y establecimientos similares')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (42, N'Plomero(a) en instalaciones sanitarias, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (43, N'Radiotécnico(a) reparador(a) de aparatos eléctricos y electrónicos, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (44, N'Recamarero(a) en hoteles, moteles y otros establecimientos de hospedaje')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (45, N'Refaccionaria de automóviles y camiones, dependiente(a) de mostrador en')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (46, N'Reparador(a) de aparatos eléctricos para el hogar, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (47, N'Reportero(a) en prensa diaria impresa')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (48, N'Reportero(a) gráfico(a) en prensa diaria impresa')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (49, N'Repostero(a) o pastelero(a)')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (50, N'Sastrería en trabajo a domicilio, oficial de')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (51, N'Secretario(a) auxiliar')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (52, N'Soldador(a) con soplete o con arco eléctrico')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (53, N'Tablajero(a) y/o carnicero(a) en mostrador')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (54, N'Tapicero(a) de vestiduras de automóviles, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (55, N'Tapicero(a) en reparación de muebles, oficial')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (56, N'Trabajador(a) del hogar')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (57, N'Trabajador(a) social, técnico(a) en')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (58, N'Vaquero(a) ordeñador a máquina')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (59, N'Velador(a)')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (60, N'Vendedor(a) de piso de aparatos de uso doméstico')
INSERT [dbo].[Profesion] ([id_profesion], [nombre_profesion]) VALUES (61, N'Zapatero(a) en talleres de reparación de calzado, oficial')
GO
SET IDENTITY_INSERT [dbo].[Salario] ON 

INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (1, 2023, 1, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (2, 2023, 1, 2, CAST(239.31 AS Decimal(10, 2)), CAST(7179.30 AS Decimal(12, 2)), CAST(87348.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (3, 2023, 2, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (4, 2023, 2, 2, CAST(211.53 AS Decimal(10, 2)), CAST(6345.90 AS Decimal(12, 2)), CAST(77208.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (5, 2023, 3, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (6, 2023, 3, 2, CAST(250.70 AS Decimal(10, 2)), CAST(7521.00 AS Decimal(12, 2)), CAST(91505.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (7, 2023, 4, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (8, 2023, 4, 2, CAST(215.21 AS Decimal(10, 2)), CAST(6456.30 AS Decimal(12, 2)), CAST(78551.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (9, 2023, 5, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (10, 2023, 5, 2, CAST(219.61 AS Decimal(10, 2)), CAST(6588.30 AS Decimal(12, 2)), CAST(80157.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (11, 2023, 6, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (12, 2023, 6, 2, CAST(239.31 AS Decimal(10, 2)), CAST(7179.30 AS Decimal(12, 2)), CAST(87348.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (13, 2023, 7, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (14, 2023, 7, 2, CAST(235.37 AS Decimal(10, 2)), CAST(7061.10 AS Decimal(12, 2)), CAST(85910.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (15, 2023, 8, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (16, 2023, 8, 2, CAST(242.34 AS Decimal(10, 2)), CAST(7270.20 AS Decimal(12, 2)), CAST(88454.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (17, 2023, 9, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (18, 2023, 9, 2, CAST(221.78 AS Decimal(10, 2)), CAST(6653.40 AS Decimal(12, 2)), CAST(80949.70 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (19, 2023, 10, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (20, 2023, 10, 2, CAST(234.53 AS Decimal(10, 2)), CAST(7035.90 AS Decimal(12, 2)), CAST(85603.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (21, 2023, 11, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (22, 2023, 11, 2, CAST(223.35 AS Decimal(10, 2)), CAST(6700.50 AS Decimal(12, 2)), CAST(81522.75 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (23, 2023, 12, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (24, 2023, 12, 2, CAST(217.49 AS Decimal(10, 2)), CAST(6524.70 AS Decimal(12, 2)), CAST(79383.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (25, 2023, 13, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (26, 2023, 13, 2, CAST(214.90 AS Decimal(10, 2)), CAST(6447.00 AS Decimal(12, 2)), CAST(78438.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (27, 2023, 14, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (28, 2023, 14, 2, CAST(220.54 AS Decimal(10, 2)), CAST(6616.20 AS Decimal(12, 2)), CAST(80497.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (29, 2023, 15, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (30, 2023, 15, 2, CAST(224.81 AS Decimal(10, 2)), CAST(6744.30 AS Decimal(12, 2)), CAST(82055.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (31, 2023, 16, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (32, 2023, 16, 2, CAST(244.22 AS Decimal(10, 2)), CAST(7326.60 AS Decimal(12, 2)), CAST(89140.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (33, 2023, 17, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (34, 2023, 17, 2, CAST(237.30 AS Decimal(10, 2)), CAST(7119.00 AS Decimal(12, 2)), CAST(86614.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (35, 2023, 18, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (36, 2023, 18, 2, CAST(228.27 AS Decimal(10, 2)), CAST(6848.10 AS Decimal(12, 2)), CAST(83318.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (37, 2023, 19, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (38, 2023, 19, 2, CAST(253.01 AS Decimal(10, 2)), CAST(7590.30 AS Decimal(12, 2)), CAST(92348.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (39, 2023, 20, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (40, 2023, 20, 2, CAST(238.76 AS Decimal(10, 2)), CAST(7162.80 AS Decimal(12, 2)), CAST(87147.40 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (41, 2023, 21, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (42, 2023, 21, 2, CAST(234.53 AS Decimal(10, 2)), CAST(7035.90 AS Decimal(12, 2)), CAST(85603.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (43, 2023, 22, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (44, 2023, 22, 2, CAST(236.80 AS Decimal(10, 2)), CAST(7104.00 AS Decimal(12, 2)), CAST(86432.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (45, 2023, 23, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (46, 2023, 23, 2, CAST(228.27 AS Decimal(10, 2)), CAST(6848.10 AS Decimal(12, 2)), CAST(83318.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (47, 2023, 24, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (48, 2023, 24, 2, CAST(210.92 AS Decimal(10, 2)), CAST(6327.60 AS Decimal(12, 2)), CAST(76985.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (49, 2023, 25, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (50, 2023, 25, 2, CAST(218.44 AS Decimal(10, 2)), CAST(6553.20 AS Decimal(12, 2)), CAST(79730.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (51, 2023, 26, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (52, 2023, 26, 2, CAST(222.81 AS Decimal(10, 2)), CAST(6684.30 AS Decimal(12, 2)), CAST(81325.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (53, 2023, 27, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (54, 2023, 27, 2, CAST(229.94 AS Decimal(10, 2)), CAST(6898.20 AS Decimal(12, 2)), CAST(83928.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (55, 2023, 28, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (56, 2023, 28, 2, CAST(214.90 AS Decimal(10, 2)), CAST(6447.00 AS Decimal(12, 2)), CAST(78438.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (57, 2023, 29, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (58, 2023, 29, 2, CAST(231.50 AS Decimal(10, 2)), CAST(6945.00 AS Decimal(12, 2)), CAST(84497.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (59, 2023, 30, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (60, 2023, 30, 2, CAST(235.37 AS Decimal(10, 2)), CAST(7061.10 AS Decimal(12, 2)), CAST(85910.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (61, 2023, 31, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (62, 2023, 31, 2, CAST(234.52 AS Decimal(10, 2)), CAST(7035.60 AS Decimal(12, 2)), CAST(85599.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (63, 2023, 32, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (64, 2023, 32, 2, CAST(216.53 AS Decimal(10, 2)), CAST(6495.90 AS Decimal(12, 2)), CAST(79033.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (65, 2023, 33, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (66, 2023, 33, 2, CAST(208.63 AS Decimal(10, 2)), CAST(6258.90 AS Decimal(12, 2)), CAST(76149.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (67, 2023, 34, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (68, 2023, 34, 2, CAST(240.49 AS Decimal(10, 2)), CAST(7214.70 AS Decimal(12, 2)), CAST(87778.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (69, 2023, 35, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (70, 2023, 35, 2, CAST(229.94 AS Decimal(10, 2)), CAST(6898.20 AS Decimal(12, 2)), CAST(83928.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (71, 2023, 36, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (72, 2023, 36, 2, CAST(247.15 AS Decimal(10, 2)), CAST(7414.50 AS Decimal(12, 2)), CAST(90209.75 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (73, 2023, 37, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (74, 2023, 37, 2, CAST(217.49 AS Decimal(10, 2)), CAST(6524.70 AS Decimal(12, 2)), CAST(79383.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (75, 2023, 38, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (76, 2023, 38, 2, CAST(224.81 AS Decimal(10, 2)), CAST(6744.30 AS Decimal(12, 2)), CAST(82055.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (77, 2023, 39, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (78, 2023, 39, 2, CAST(231.50 AS Decimal(10, 2)), CAST(6945.00 AS Decimal(12, 2)), CAST(84497.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (79, 2023, 40, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (80, 2023, 40, 2, CAST(229.94 AS Decimal(10, 2)), CAST(6898.20 AS Decimal(12, 2)), CAST(83928.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (81, 2023, 41, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (82, 2023, 41, 2, CAST(215.21 AS Decimal(10, 2)), CAST(6456.30 AS Decimal(12, 2)), CAST(78551.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (83, 2023, 42, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (84, 2023, 42, 2, CAST(230.35 AS Decimal(10, 2)), CAST(6910.50 AS Decimal(12, 2)), CAST(84077.75 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (85, 2023, 43, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (86, 2023, 43, 2, CAST(238.76 AS Decimal(10, 2)), CAST(7162.80 AS Decimal(12, 2)), CAST(87147.40 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (87, 2023, 44, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (88, 2023, 44, 2, CAST(210.92 AS Decimal(10, 2)), CAST(6327.60 AS Decimal(12, 2)), CAST(76985.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (89, 2023, 45, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (90, 2023, 45, 2, CAST(218.44 AS Decimal(10, 2)), CAST(6553.20 AS Decimal(12, 2)), CAST(79730.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (91, 2023, 46, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (92, 2023, 46, 2, CAST(227.40 AS Decimal(10, 2)), CAST(6822.00 AS Decimal(12, 2)), CAST(83001.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (93, 2023, 47, 1, CAST(464.51 AS Decimal(10, 2)), CAST(13935.30 AS Decimal(12, 2)), CAST(169546.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (94, 2023, 47, 2, CAST(464.51 AS Decimal(10, 2)), CAST(13935.30 AS Decimal(12, 2)), CAST(169546.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (95, 2023, 48, 1, CAST(464.51 AS Decimal(10, 2)), CAST(13935.30 AS Decimal(12, 2)), CAST(169546.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (96, 2023, 48, 2, CAST(464.51 AS Decimal(10, 2)), CAST(13935.30 AS Decimal(12, 2)), CAST(169546.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (97, 2023, 49, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (98, 2023, 49, 2, CAST(239.31 AS Decimal(10, 2)), CAST(7179.30 AS Decimal(12, 2)), CAST(87348.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (99, 2023, 50, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
GO
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (100, 2023, 50, 2, CAST(240.49 AS Decimal(10, 2)), CAST(7214.70 AS Decimal(12, 2)), CAST(87778.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (101, 2023, 51, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (102, 2023, 51, 2, CAST(246.65 AS Decimal(10, 2)), CAST(7399.50 AS Decimal(12, 2)), CAST(90027.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (103, 2023, 52, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (104, 2023, 52, 2, CAST(236.80 AS Decimal(10, 2)), CAST(7104.00 AS Decimal(12, 2)), CAST(86432.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (105, 2023, 53, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (106, 2023, 53, 2, CAST(224.81 AS Decimal(10, 2)), CAST(6744.30 AS Decimal(12, 2)), CAST(82055.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (107, 2023, 54, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (108, 2023, 54, 2, CAST(228.27 AS Decimal(10, 2)), CAST(6848.10 AS Decimal(12, 2)), CAST(83318.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (109, 2023, 55, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (110, 2023, 55, 2, CAST(228.27 AS Decimal(10, 2)), CAST(6848.10 AS Decimal(12, 2)), CAST(83318.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (111, 2023, 56, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (112, 2023, 56, 2, CAST(225.50 AS Decimal(10, 2)), CAST(6765.00 AS Decimal(12, 2)), CAST(82307.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (113, 2023, 57, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (114, 2023, 57, 2, CAST(267.21 AS Decimal(10, 2)), CAST(8016.30 AS Decimal(12, 2)), CAST(97531.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (115, 2023, 58, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (116, 2023, 58, 2, CAST(210.92 AS Decimal(10, 2)), CAST(6327.60 AS Decimal(12, 2)), CAST(76985.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (117, 2023, 59, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (118, 2023, 59, 2, CAST(214.90 AS Decimal(10, 2)), CAST(6447.00 AS Decimal(12, 2)), CAST(78438.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (119, 2023, 60, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (120, 2023, 60, 2, CAST(220.54 AS Decimal(10, 2)), CAST(6616.20 AS Decimal(12, 2)), CAST(80497.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (121, 2023, 61, 1, CAST(312.41 AS Decimal(10, 2)), CAST(9372.30 AS Decimal(12, 2)), CAST(114029.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (122, 2023, 61, 2, CAST(217.49 AS Decimal(10, 2)), CAST(6524.70 AS Decimal(12, 2)), CAST(79383.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (123, 2024, 1, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (124, 2024, 1, 2, CAST(287.17 AS Decimal(10, 2)), CAST(8615.10 AS Decimal(12, 2)), CAST(104817.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (125, 2024, 2, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (126, 2024, 2, 2, CAST(253.84 AS Decimal(10, 2)), CAST(7615.20 AS Decimal(12, 2)), CAST(92651.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (127, 2024, 3, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (128, 2024, 3, 2, CAST(300.84 AS Decimal(10, 2)), CAST(9025.20 AS Decimal(12, 2)), CAST(109806.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (129, 2024, 4, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (130, 2024, 4, 2, CAST(258.25 AS Decimal(10, 2)), CAST(7747.50 AS Decimal(12, 2)), CAST(94261.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (131, 2024, 5, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (132, 2024, 5, 2, CAST(263.53 AS Decimal(10, 2)), CAST(7905.90 AS Decimal(12, 2)), CAST(96188.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (133, 2024, 6, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (134, 2024, 6, 2, CAST(287.17 AS Decimal(10, 2)), CAST(8615.10 AS Decimal(12, 2)), CAST(104817.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (135, 2024, 7, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (136, 2024, 7, 2, CAST(282.44 AS Decimal(10, 2)), CAST(8473.20 AS Decimal(12, 2)), CAST(103090.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (137, 2024, 8, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (138, 2024, 8, 2, CAST(290.81 AS Decimal(10, 2)), CAST(8724.30 AS Decimal(12, 2)), CAST(106145.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (139, 2024, 9, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (140, 2024, 9, 2, CAST(266.14 AS Decimal(10, 2)), CAST(7984.20 AS Decimal(12, 2)), CAST(97141.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (141, 2024, 10, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (142, 2024, 10, 2, CAST(281.44 AS Decimal(10, 2)), CAST(8443.20 AS Decimal(12, 2)), CAST(102725.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (143, 2024, 11, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (144, 2024, 11, 2, CAST(268.02 AS Decimal(10, 2)), CAST(8040.60 AS Decimal(12, 2)), CAST(97827.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (145, 2024, 12, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (146, 2024, 12, 2, CAST(260.99 AS Decimal(10, 2)), CAST(7829.70 AS Decimal(12, 2)), CAST(95261.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (147, 2024, 13, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (148, 2024, 13, 2, CAST(257.88 AS Decimal(10, 2)), CAST(7736.40 AS Decimal(12, 2)), CAST(94126.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (149, 2024, 14, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (150, 2024, 14, 2, CAST(264.65 AS Decimal(10, 2)), CAST(7939.50 AS Decimal(12, 2)), CAST(96597.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (151, 2024, 15, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (152, 2024, 15, 2, CAST(269.77 AS Decimal(10, 2)), CAST(8093.10 AS Decimal(12, 2)), CAST(98466.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (153, 2024, 16, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (154, 2024, 16, 2, CAST(293.06 AS Decimal(10, 2)), CAST(8791.80 AS Decimal(12, 2)), CAST(106966.90 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (155, 2024, 17, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (156, 2024, 17, 2, CAST(284.76 AS Decimal(10, 2)), CAST(8542.80 AS Decimal(12, 2)), CAST(103937.40 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (157, 2024, 18, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (158, 2024, 18, 2, CAST(273.92 AS Decimal(10, 2)), CAST(8217.60 AS Decimal(12, 2)), CAST(99980.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (159, 2024, 19, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (160, 2024, 19, 2, CAST(303.61 AS Decimal(10, 2)), CAST(9108.30 AS Decimal(12, 2)), CAST(110817.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (161, 2024, 20, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (162, 2024, 20, 2, CAST(286.51 AS Decimal(10, 2)), CAST(8595.30 AS Decimal(12, 2)), CAST(104576.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (163, 2024, 21, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (164, 2024, 21, 2, CAST(281.44 AS Decimal(10, 2)), CAST(8443.20 AS Decimal(12, 2)), CAST(102725.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (165, 2024, 22, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (166, 2024, 22, 2, CAST(284.16 AS Decimal(10, 2)), CAST(8524.80 AS Decimal(12, 2)), CAST(103718.40 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (167, 2024, 23, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (168, 2024, 23, 2, CAST(273.92 AS Decimal(10, 2)), CAST(8217.60 AS Decimal(12, 2)), CAST(99980.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (169, 2024, 24, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (170, 2024, 24, 2, CAST(253.10 AS Decimal(10, 2)), CAST(7593.00 AS Decimal(12, 2)), CAST(92381.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (171, 2024, 25, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (172, 2024, 25, 2, CAST(262.13 AS Decimal(10, 2)), CAST(7863.90 AS Decimal(12, 2)), CAST(95677.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (173, 2024, 26, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (174, 2024, 26, 2, CAST(267.37 AS Decimal(10, 2)), CAST(8021.10 AS Decimal(12, 2)), CAST(97590.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (175, 2024, 27, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (176, 2024, 27, 2, CAST(275.93 AS Decimal(10, 2)), CAST(8277.90 AS Decimal(12, 2)), CAST(100714.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (177, 2024, 28, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (178, 2024, 28, 2, CAST(257.88 AS Decimal(10, 2)), CAST(7736.40 AS Decimal(12, 2)), CAST(94126.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (179, 2024, 29, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (180, 2024, 29, 2, CAST(277.80 AS Decimal(10, 2)), CAST(8334.00 AS Decimal(12, 2)), CAST(101397.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (181, 2024, 30, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (182, 2024, 30, 2, CAST(282.44 AS Decimal(10, 2)), CAST(8473.20 AS Decimal(12, 2)), CAST(103090.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (183, 2024, 31, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (184, 2024, 31, 2, CAST(281.42 AS Decimal(10, 2)), CAST(8442.60 AS Decimal(12, 2)), CAST(102718.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (185, 2024, 32, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (186, 2024, 32, 2, CAST(259.82 AS Decimal(10, 2)), CAST(7794.60 AS Decimal(12, 2)), CAST(94834.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (187, 2024, 33, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (188, 2024, 33, 2, CAST(250.36 AS Decimal(10, 2)), CAST(7510.80 AS Decimal(12, 2)), CAST(91381.40 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (189, 2024, 34, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (190, 2024, 34, 2, CAST(288.59 AS Decimal(10, 2)), CAST(8657.70 AS Decimal(12, 2)), CAST(105335.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (191, 2024, 35, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (192, 2024, 35, 2, CAST(275.93 AS Decimal(10, 2)), CAST(8277.90 AS Decimal(12, 2)), CAST(100714.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (193, 2024, 36, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (194, 2024, 36, 2, CAST(296.58 AS Decimal(10, 2)), CAST(8897.40 AS Decimal(12, 2)), CAST(108251.70 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (195, 2024, 37, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (196, 2024, 37, 2, CAST(260.99 AS Decimal(10, 2)), CAST(7829.70 AS Decimal(12, 2)), CAST(95261.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (197, 2024, 38, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (198, 2024, 38, 2, CAST(269.77 AS Decimal(10, 2)), CAST(8093.10 AS Decimal(12, 2)), CAST(98466.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (199, 2024, 39, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
GO
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (200, 2024, 39, 2, CAST(277.80 AS Decimal(10, 2)), CAST(8334.00 AS Decimal(12, 2)), CAST(101397.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (201, 2024, 40, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (202, 2024, 40, 2, CAST(275.93 AS Decimal(10, 2)), CAST(8277.90 AS Decimal(12, 2)), CAST(100714.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (203, 2024, 41, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (204, 2024, 41, 2, CAST(258.25 AS Decimal(10, 2)), CAST(7747.50 AS Decimal(12, 2)), CAST(94261.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (205, 2024, 42, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (206, 2024, 42, 2, CAST(276.42 AS Decimal(10, 2)), CAST(8292.60 AS Decimal(12, 2)), CAST(100893.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (207, 2024, 43, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (208, 2024, 43, 2, CAST(286.51 AS Decimal(10, 2)), CAST(8595.30 AS Decimal(12, 2)), CAST(104576.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (209, 2024, 44, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (210, 2024, 44, 2, CAST(253.10 AS Decimal(10, 2)), CAST(7593.00 AS Decimal(12, 2)), CAST(92381.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (211, 2024, 45, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (212, 2024, 45, 2, CAST(262.13 AS Decimal(10, 2)), CAST(7863.90 AS Decimal(12, 2)), CAST(95677.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (213, 2024, 46, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (214, 2024, 46, 2, CAST(272.88 AS Decimal(10, 2)), CAST(8186.40 AS Decimal(12, 2)), CAST(99601.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (215, 2024, 47, 1, CAST(557.41 AS Decimal(10, 2)), CAST(16722.30 AS Decimal(12, 2)), CAST(203454.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (216, 2024, 47, 2, CAST(557.41 AS Decimal(10, 2)), CAST(16722.30 AS Decimal(12, 2)), CAST(203454.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (217, 2024, 48, 1, CAST(557.41 AS Decimal(10, 2)), CAST(16722.30 AS Decimal(12, 2)), CAST(203454.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (218, 2024, 48, 2, CAST(557.41 AS Decimal(10, 2)), CAST(16722.30 AS Decimal(12, 2)), CAST(203454.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (219, 2024, 49, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (220, 2024, 49, 2, CAST(287.17 AS Decimal(10, 2)), CAST(8615.10 AS Decimal(12, 2)), CAST(104817.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (221, 2024, 50, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (222, 2024, 50, 2, CAST(288.59 AS Decimal(10, 2)), CAST(8657.70 AS Decimal(12, 2)), CAST(105335.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (223, 2024, 51, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (224, 2024, 51, 2, CAST(295.98 AS Decimal(10, 2)), CAST(8879.40 AS Decimal(12, 2)), CAST(108032.70 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (225, 2024, 52, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (226, 2024, 52, 2, CAST(284.16 AS Decimal(10, 2)), CAST(8524.80 AS Decimal(12, 2)), CAST(103718.40 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (227, 2024, 53, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (228, 2024, 53, 2, CAST(269.77 AS Decimal(10, 2)), CAST(8093.10 AS Decimal(12, 2)), CAST(98466.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (229, 2024, 54, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (230, 2024, 54, 2, CAST(273.92 AS Decimal(10, 2)), CAST(8217.60 AS Decimal(12, 2)), CAST(99980.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (231, 2024, 55, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (232, 2024, 55, 2, CAST(273.92 AS Decimal(10, 2)), CAST(8217.60 AS Decimal(12, 2)), CAST(99980.80 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (233, 2024, 56, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (234, 2024, 56, 2, CAST(270.60 AS Decimal(10, 2)), CAST(8118.00 AS Decimal(12, 2)), CAST(98769.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (235, 2024, 57, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (236, 2024, 57, 2, CAST(320.65 AS Decimal(10, 2)), CAST(9619.50 AS Decimal(12, 2)), CAST(117037.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (237, 2024, 58, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (238, 2024, 58, 2, CAST(253.10 AS Decimal(10, 2)), CAST(7593.00 AS Decimal(12, 2)), CAST(92381.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (239, 2024, 59, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (240, 2024, 59, 2, CAST(257.88 AS Decimal(10, 2)), CAST(7736.40 AS Decimal(12, 2)), CAST(94126.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (241, 2024, 60, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (242, 2024, 60, 2, CAST(264.65 AS Decimal(10, 2)), CAST(7939.50 AS Decimal(12, 2)), CAST(96597.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (243, 2024, 61, 1, CAST(374.89 AS Decimal(10, 2)), CAST(11246.70 AS Decimal(12, 2)), CAST(136834.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (244, 2024, 61, 2, CAST(260.99 AS Decimal(10, 2)), CAST(7829.70 AS Decimal(12, 2)), CAST(95261.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (245, 2025, 1, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (246, 2025, 1, 2, CAST(321.63 AS Decimal(10, 2)), CAST(9648.90 AS Decimal(12, 2)), CAST(117394.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (247, 2025, 2, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (248, 2025, 2, 2, CAST(284.30 AS Decimal(10, 2)), CAST(8529.00 AS Decimal(12, 2)), CAST(103769.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (249, 2025, 3, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (250, 2025, 3, 2, CAST(336.94 AS Decimal(10, 2)), CAST(10108.20 AS Decimal(12, 2)), CAST(122983.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (251, 2025, 4, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (252, 2025, 4, 2, CAST(289.24 AS Decimal(10, 2)), CAST(8677.20 AS Decimal(12, 2)), CAST(105572.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (253, 2025, 5, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (254, 2025, 5, 2, CAST(295.15 AS Decimal(10, 2)), CAST(8854.50 AS Decimal(12, 2)), CAST(107729.75 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (255, 2025, 6, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (256, 2025, 6, 2, CAST(321.63 AS Decimal(10, 2)), CAST(9648.90 AS Decimal(12, 2)), CAST(117394.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (257, 2025, 7, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (258, 2025, 7, 2, CAST(316.33 AS Decimal(10, 2)), CAST(9489.90 AS Decimal(12, 2)), CAST(115460.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (259, 2025, 8, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (260, 2025, 8, 2, CAST(325.71 AS Decimal(10, 2)), CAST(9771.30 AS Decimal(12, 2)), CAST(118884.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (261, 2025, 9, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (262, 2025, 9, 2, CAST(298.08 AS Decimal(10, 2)), CAST(8942.40 AS Decimal(12, 2)), CAST(108799.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (263, 2025, 10, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (264, 2025, 10, 2, CAST(315.21 AS Decimal(10, 2)), CAST(9456.30 AS Decimal(12, 2)), CAST(115051.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (265, 2025, 11, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (266, 2025, 11, 2, CAST(300.18 AS Decimal(10, 2)), CAST(9005.40 AS Decimal(12, 2)), CAST(109565.70 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (267, 2025, 12, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (268, 2025, 12, 2, CAST(292.31 AS Decimal(10, 2)), CAST(8769.30 AS Decimal(12, 2)), CAST(106693.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (269, 2025, 13, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (270, 2025, 13, 2, CAST(288.83 AS Decimal(10, 2)), CAST(8664.90 AS Decimal(12, 2)), CAST(105422.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (271, 2025, 14, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (272, 2025, 14, 2, CAST(296.41 AS Decimal(10, 2)), CAST(8892.30 AS Decimal(12, 2)), CAST(108189.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (273, 2025, 15, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (274, 2025, 15, 2, CAST(302.14 AS Decimal(10, 2)), CAST(9064.20 AS Decimal(12, 2)), CAST(110281.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (275, 2025, 16, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (276, 2025, 16, 2, CAST(328.23 AS Decimal(10, 2)), CAST(9846.90 AS Decimal(12, 2)), CAST(119803.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (277, 2025, 17, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (278, 2025, 17, 2, CAST(318.93 AS Decimal(10, 2)), CAST(9567.90 AS Decimal(12, 2)), CAST(116409.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (279, 2025, 18, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (280, 2025, 18, 2, CAST(306.79 AS Decimal(10, 2)), CAST(9203.70 AS Decimal(12, 2)), CAST(111978.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (281, 2025, 19, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (282, 2025, 19, 2, CAST(340.04 AS Decimal(10, 2)), CAST(10201.20 AS Decimal(12, 2)), CAST(124114.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (283, 2025, 20, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (284, 2025, 20, 2, CAST(320.89 AS Decimal(10, 2)), CAST(9626.70 AS Decimal(12, 2)), CAST(117124.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (285, 2025, 21, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (286, 2025, 21, 2, CAST(315.21 AS Decimal(10, 2)), CAST(9456.30 AS Decimal(12, 2)), CAST(115051.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (287, 2025, 22, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (288, 2025, 22, 2, CAST(318.26 AS Decimal(10, 2)), CAST(9547.80 AS Decimal(12, 2)), CAST(116164.90 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (289, 2025, 23, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (290, 2025, 23, 2, CAST(306.79 AS Decimal(10, 2)), CAST(9203.70 AS Decimal(12, 2)), CAST(111978.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (291, 2025, 24, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (292, 2025, 24, 2, CAST(283.47 AS Decimal(10, 2)), CAST(8504.10 AS Decimal(12, 2)), CAST(103466.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (293, 2025, 25, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (294, 2025, 25, 2, CAST(293.59 AS Decimal(10, 2)), CAST(8807.70 AS Decimal(12, 2)), CAST(107160.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (295, 2025, 26, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (296, 2025, 26, 2, CAST(299.45 AS Decimal(10, 2)), CAST(8983.50 AS Decimal(12, 2)), CAST(109299.25 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (297, 2025, 27, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (298, 2025, 27, 2, CAST(309.04 AS Decimal(10, 2)), CAST(9271.20 AS Decimal(12, 2)), CAST(112799.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (299, 2025, 28, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
GO
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (300, 2025, 28, 2, CAST(288.83 AS Decimal(10, 2)), CAST(8664.90 AS Decimal(12, 2)), CAST(105422.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (301, 2025, 29, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (302, 2025, 29, 2, CAST(311.14 AS Decimal(10, 2)), CAST(9334.20 AS Decimal(12, 2)), CAST(113566.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (303, 2025, 30, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (304, 2025, 30, 2, CAST(316.33 AS Decimal(10, 2)), CAST(9489.90 AS Decimal(12, 2)), CAST(115460.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (305, 2025, 31, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (306, 2025, 31, 2, CAST(315.19 AS Decimal(10, 2)), CAST(9455.70 AS Decimal(12, 2)), CAST(115044.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (307, 2025, 32, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (308, 2025, 32, 2, CAST(291.00 AS Decimal(10, 2)), CAST(8730.00 AS Decimal(12, 2)), CAST(106215.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (309, 2025, 33, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (310, 2025, 33, 2, CAST(280.40 AS Decimal(10, 2)), CAST(8412.00 AS Decimal(12, 2)), CAST(102346.00 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (311, 2025, 34, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (312, 2025, 34, 2, CAST(323.22 AS Decimal(10, 2)), CAST(9696.60 AS Decimal(12, 2)), CAST(117975.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (313, 2025, 35, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (314, 2025, 35, 2, CAST(309.04 AS Decimal(10, 2)), CAST(9271.20 AS Decimal(12, 2)), CAST(112799.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (315, 2025, 36, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (316, 2025, 36, 2, CAST(332.17 AS Decimal(10, 2)), CAST(9965.10 AS Decimal(12, 2)), CAST(121242.05 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (317, 2025, 37, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (318, 2025, 37, 2, CAST(292.31 AS Decimal(10, 2)), CAST(8769.30 AS Decimal(12, 2)), CAST(106693.15 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (319, 2025, 38, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (320, 2025, 38, 2, CAST(302.14 AS Decimal(10, 2)), CAST(9064.20 AS Decimal(12, 2)), CAST(110281.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (321, 2025, 39, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (322, 2025, 39, 2, CAST(311.14 AS Decimal(10, 2)), CAST(9334.20 AS Decimal(12, 2)), CAST(113566.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (323, 2025, 40, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (324, 2025, 40, 2, CAST(309.04 AS Decimal(10, 2)), CAST(9271.20 AS Decimal(12, 2)), CAST(112799.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (325, 2025, 41, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (326, 2025, 41, 2, CAST(289.24 AS Decimal(10, 2)), CAST(8677.20 AS Decimal(12, 2)), CAST(105572.60 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (327, 2025, 42, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (328, 2025, 42, 2, CAST(309.59 AS Decimal(10, 2)), CAST(9287.70 AS Decimal(12, 2)), CAST(113000.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (329, 2025, 43, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (330, 2025, 43, 2, CAST(320.89 AS Decimal(10, 2)), CAST(9626.70 AS Decimal(12, 2)), CAST(117124.85 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (331, 2025, 44, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (332, 2025, 44, 2, CAST(283.47 AS Decimal(10, 2)), CAST(8504.10 AS Decimal(12, 2)), CAST(103466.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (333, 2025, 45, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (334, 2025, 45, 2, CAST(293.59 AS Decimal(10, 2)), CAST(8807.70 AS Decimal(12, 2)), CAST(107160.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (335, 2025, 46, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (336, 2025, 46, 2, CAST(305.63 AS Decimal(10, 2)), CAST(9168.90 AS Decimal(12, 2)), CAST(111554.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (337, 2025, 47, 1, CAST(624.30 AS Decimal(10, 2)), CAST(18729.00 AS Decimal(12, 2)), CAST(227869.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (338, 2025, 47, 2, CAST(624.30 AS Decimal(10, 2)), CAST(18729.00 AS Decimal(12, 2)), CAST(227869.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (339, 2025, 48, 1, CAST(624.30 AS Decimal(10, 2)), CAST(18729.00 AS Decimal(12, 2)), CAST(227869.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (340, 2025, 48, 2, CAST(624.30 AS Decimal(10, 2)), CAST(18729.00 AS Decimal(12, 2)), CAST(227869.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (341, 2025, 49, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (342, 2025, 49, 2, CAST(321.63 AS Decimal(10, 2)), CAST(9648.90 AS Decimal(12, 2)), CAST(117394.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (343, 2025, 50, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (344, 2025, 50, 2, CAST(323.22 AS Decimal(10, 2)), CAST(9696.60 AS Decimal(12, 2)), CAST(117975.30 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (345, 2025, 51, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (346, 2025, 51, 2, CAST(331.50 AS Decimal(10, 2)), CAST(9945.00 AS Decimal(12, 2)), CAST(120997.50 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (347, 2025, 52, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (348, 2025, 52, 2, CAST(318.26 AS Decimal(10, 2)), CAST(9547.80 AS Decimal(12, 2)), CAST(116164.90 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (349, 2025, 53, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (350, 2025, 53, 2, CAST(302.14 AS Decimal(10, 2)), CAST(9064.20 AS Decimal(12, 2)), CAST(110281.10 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (351, 2025, 54, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (352, 2025, 54, 2, CAST(306.79 AS Decimal(10, 2)), CAST(9203.70 AS Decimal(12, 2)), CAST(111978.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (353, 2025, 55, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (354, 2025, 55, 2, CAST(306.79 AS Decimal(10, 2)), CAST(9203.70 AS Decimal(12, 2)), CAST(111978.35 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (355, 2025, 56, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (356, 2025, 56, 2, CAST(303.07 AS Decimal(10, 2)), CAST(9092.10 AS Decimal(12, 2)), CAST(110620.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (357, 2025, 57, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (358, 2025, 57, 2, CAST(359.13 AS Decimal(10, 2)), CAST(10773.90 AS Decimal(12, 2)), CAST(131082.45 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (359, 2025, 58, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (360, 2025, 58, 2, CAST(283.47 AS Decimal(10, 2)), CAST(8504.10 AS Decimal(12, 2)), CAST(103466.55 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (361, 2025, 59, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (362, 2025, 59, 2, CAST(288.83 AS Decimal(10, 2)), CAST(8664.90 AS Decimal(12, 2)), CAST(105422.95 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (363, 2025, 60, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (364, 2025, 60, 2, CAST(296.41 AS Decimal(10, 2)), CAST(8892.30 AS Decimal(12, 2)), CAST(108189.65 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (365, 2025, 61, 1, CAST(419.88 AS Decimal(10, 2)), CAST(12596.40 AS Decimal(12, 2)), CAST(153256.20 AS Decimal(12, 2)))
INSERT [dbo].[Salario] ([id_salario], [año], [id_profesion], [id_zona], [salario_diario], [salario_mensual], [salario_anual]) VALUES (366, 2025, 61, 2, CAST(292.31 AS Decimal(10, 2)), CAST(8769.30 AS Decimal(12, 2)), CAST(106693.15 AS Decimal(12, 2)))
SET IDENTITY_INSERT [dbo].[Salario] OFF
GO
SET IDENTITY_INSERT [dbo].[SalarioGeneral] ON 

INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (1, 2020, 1, CAST(185.56 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (2, 2020, 2, CAST(123.22 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (3, 2021, 1, CAST(213.39 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (4, 2021, 2, CAST(141.70 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (5, 2022, 1, CAST(260.34 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (6, 2022, 2, CAST(172.87 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (7, 2023, 1, CAST(312.41 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (8, 2023, 2, CAST(207.44 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (9, 2024, 1, CAST(374.89 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (10, 2024, 2, CAST(248.93 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (11, 2025, 1, CAST(419.88 AS Decimal(10, 2)))
INSERT [dbo].[SalarioGeneral] ([id_salario_general], [año], [id_zona], [salario_diario]) VALUES (12, 2025, 2, CAST(278.80 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[SalarioGeneral] OFF
GO
INSERT [dbo].[Zona] ([id_zona], [nombre_zona]) VALUES (1, N'Frontera Norte')
INSERT [dbo].[Zona] ([id_zona], [nombre_zona]) VALUES (2, N'Resto del pais')
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Index [UQ_Canasta] Fecha de script: 02/12/2026 09:37:41 p. m. ******/
ALTER TABLE [dbo].[CanastaAlimentaria] ADD  CONSTRAINT [UQ_Canasta] UNIQUE NONCLUSTERED 
(
	[año] ASC,
	[mes] ASC,
	[ambito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto: Index [UQ_Salario] Fecha de script: 02/12/2026 09:37:41 p. m. ******/
ALTER TABLE [dbo].[Salario] ADD  CONSTRAINT [UQ_Salario] UNIQUE NONCLUSTERED 
(
	[año] ASC,
	[id_profesion] ASC,
	[id_zona] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto: Index [UQ_SalarioGeneral] Fecha de script: 02/12/2026 09:37:41 p. m. ******/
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
