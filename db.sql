-- 1. Users Table
CREATE TABLE Tbl_User (
    UserID INT PRIMARY KEY IDENTITY(1,1), -- Or AUTO_INCREMENT for MySQL
    UserName NVARCHAR(100) NOT NULL UNIQUE, -- Login ဝင်မယ့် နာမည် (ထပ်လို့ မရပါ)
    PasswordHash NVARCHAR(255) NOT NULL, -- Password ကို Hash လုပ်ပြီး သိမ်းမယ့်နေရာ
    DisplayName NVARCHAR(100), -- Leaderboard မှာပေါ်မယ့်နာမည်
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- ကျန်တဲ့ Table များက အတူတူပါပဲ --
-- 2. Game Event Templates
CREATE TABLE Tbl_GameEvent (
    EventID INT PRIMARY KEY IDENTITY(1,1),
    CreatorUserID INT FOREIGN KEY REFERENCES Tbl_User(UserID),
    EventName NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX),
    IsActive BIT DEFAULT 1, 
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- 3. Event Prizes
CREATE TABLE Tbl_EventPrizePool (
    PrizeID INT PRIMARY KEY IDENTITY(1,1),
    EventID INT FOREIGN KEY REFERENCES Tbl_GameEvent(EventID),
    PrizeName NVARCHAR(100) NOT NULL, 
    PrizeValue DECIMAL(18,2) NOT NULL, 
    DisplayOrder INT, 
    IsBlank BIT DEFAULT 0
);

-- 4. Game History
CREATE TABLE Tbl_GameHistory (
    HistoryID INT PRIMARY KEY IDENTITY(1,1),
    EventID INT FOREIGN KEY REFERENCES Tbl_GameEvent(EventID),
    PlayerUserID INT FOREIGN KEY REFERENCES Tbl_User(UserID),
    WonPrizeName NVARCHAR(100), 
    WonPrizeValue DECIMAL(18,2), 
    PlayedAt DATETIME DEFAULT GETDATE()
);