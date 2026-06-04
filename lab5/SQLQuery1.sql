-- Tao database
CREATE DATABASE PolyOE;
GO
USE PolyOE;
GO

-- Tao bang Users
CREATE TABLE Users(
    Id NVARCHAR(20) NOT NULL,
    Password NVARCHAR(50) NOT NULL,
    Fullname NVARCHAR(50) NOT NULL,
    Email NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(15) NULL,  -- Them so dien thoai
    Admin BIT NOT NULL,
    PRIMARY KEY(Id)
);
GO

-- Chen du lieu mau
INSERT INTO Users VALUES ('U01', '123', 'Nguyễn Văn An', 'an@fpt.edu.vn', '0912345678', 0);
INSERT INTO Users VALUES ('U02', '123', 'Trần Thị Bình', 'binh@gmail.com', '0987654321', 1);
INSERT INTO Users VALUES ('U03', '123', 'Lê Văn Cường', 'cuong@fpt.edu.vn', '0978123456', 0);
INSERT INTO Users VALUES ('U04', '123', 'Phạm Thị Dung', 'dung@yahoo.com', '0909123456', 0);
GO