IF DB_ID('Lab7DB') IS NOT NULL
BEGIN
    ALTER DATABASE Lab7DB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Lab7DB;
END
GO

CREATE DATABASE Lab7DB
GO

USE Lab7DB
GO

IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL
    DROP TABLE dbo.Users
GO

CREATE TABLE dbo.Users(
    Id         NVARCHAR(20)  NOT NULL PRIMARY KEY,
    [Password] NVARCHAR(100) NOT NULL,
    Fullname   NVARCHAR(100) NOT NULL,
    Email      NVARCHAR(100) NOT NULL,
    Admin      BIT           NOT NULL DEFAULT 0
)
GO

INSERT INTO dbo.Users (Id, [Password], Fullname, Email, Admin) VALUES
('U01', '123456', N'Nguyễn Minh Anh', 'minhanh@fpt.edu.vn', 0),
('U02', '123456', N'Trần Thu Hà', 'thuha@fpt.edu.vn', 0),
('U03', 'admin123', N'Lê Quốc Bảo', 'quocbao@gmail.com', 1),
('U04', '123456', N'Phạm Hoàng My', 'hoangmy@fpt.edu.vn', 0),
('U05', '123456', N'Hoàng Đức Nam', 'ducnam@gmail.com', 0),
('U06', '123456', N'Đặng Thu Phương', 'phuongdt@fpt.edu.vn', 0)
GO
