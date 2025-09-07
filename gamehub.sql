-- ===================================================================
-- 1) ACCOUNTS
-- ===================================================================
CREATE TABLE Accounts (
    AccountID    INT           NOT NULL PRIMARY KEY,
    Username     VARCHAR(50)   NOT NULL UNIQUE,
    Password     VARCHAR(100)  NOT NULL
);

-- ===================================================================
-- 2) GAME
-- ===================================================================
CREATE TABLE Game (
    GameID    INT           NOT NULL PRIMARY KEY,
    Title     VARCHAR(100)  NOT NULL,
    Studio    VARCHAR(50)   NOT NULL,
    Genre     VARCHAR(50)   NULL,
    Rating    CHAR(1)       NULL,
    CONSTRAINT UQ_Game_Title_Studio UNIQUE (Title, Studio)
);

-- ===================================================================
-- 3) PLATFORMRELEASE
-- ===================================================================
CREATE TABLE PlatformRelease (
    ReleaseID     INT            NOT NULL PRIMARY KEY,
    GameID        INT            NOT NULL,
    Platform      VARCHAR(50)    NOT NULL,
    Price         DECIMAL(6,2)   NOT NULL,
    ReleaseDate   DATE           NOT NULL,
    CONSTRAINT FK_PlatformRelease_Game
        FOREIGN KEY (GameID) REFERENCES Game(GameID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 4) GAMESTATS
-- ===================================================================
CREATE TABLE GameStats (
    Title    VARCHAR(100)   NOT NULL,
    Studio   VARCHAR(50)    NOT NULL,
    CONSTRAINT PK_GameStats PRIMARY KEY (Title, Studio),
    CONSTRAINT FK_GameStats_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ===================================================================
-- 5) ITEM
-- ===================================================================
CREATE TABLE Item (
    ItemID       INT           NOT NULL PRIMARY KEY,
    Name         VARCHAR(100)  NOT NULL,
    Description  TEXT          NULL
);

-- ===================================================================
-- 6) ITEMUSAGE
-- ===================================================================
CREATE TABLE ItemUsage (
    Title         VARCHAR(100)    NOT NULL,
    Studio        VARCHAR(50)     NOT NULL,
    ItemID        INT             NOT NULL,
    UsagePercent  DECIMAL(5,2)    NOT NULL,
    CONSTRAINT PK_ItemUsage PRIMARY KEY (Title, Studio, ItemID),
    CONSTRAINT FK_ItemUsage_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_ItemUsage_Item
        FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 7) CLASSES
-- ===================================================================
CREATE TABLE Classes (
    ClassName   VARCHAR(50)   NOT NULL PRIMARY KEY,
    Description TEXT          NULL
);

-- ===================================================================
-- 8) CLASSUSAGE
-- ===================================================================
CREATE TABLE ClassUsage (
    Title         VARCHAR(100)   NOT NULL,
    Studio        VARCHAR(50)    NOT NULL,
    ClassName     VARCHAR(50)    NOT NULL,
    UsagePercent  DECIMAL(5,2)   NOT NULL,
    CONSTRAINT PK_ClassUsage PRIMARY KEY (Title, Studio, ClassName),
    CONSTRAINT FK_ClassUsage_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_ClassUsage_Classes
        FOREIGN KEY (ClassName) REFERENCES Classes(ClassName)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 9) BUILDS
-- ===================================================================
CREATE TABLE Builds (
    BuildID      INT           NOT NULL PRIMARY KEY,
    Description  TEXT          NOT NULL
);

-- ===================================================================
-- 10) POPULARBUILDS
-- ===================================================================
CREATE TABLE PopularBuilds (
    Title     VARCHAR(100)   NOT NULL,
    Studio    VARCHAR(50)    NOT NULL,
    BuildID   INT            NOT NULL,
    CONSTRAINT PK_PopularBuilds PRIMARY KEY (Title, Studio, BuildID),
    CONSTRAINT FK_PopularBuilds_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_PopularBuilds_Builds
        FOREIGN KEY (BuildID) REFERENCES Builds(BuildID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 11) CHARACTERS
-- ===================================================================
CREATE TABLE Characters (
    AccountID   INT            NOT NULL,
    Studio      VARCHAR(50)    NOT NULL,
    Title       VARCHAR(100)   NOT NULL,
    CharName    VARCHAR(100)   NOT NULL,
    ClassName   VARCHAR(50)    NOT NULL,
    CONSTRAINT PK_Characters PRIMARY KEY (AccountID, Studio, Title, CharName),
    CONSTRAINT FK_Characters_Accounts
        FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_Characters_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_Characters_Classes
        FOREIGN KEY (ClassName) REFERENCES Classes(ClassName)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 12) GAMECLASS
-- ===================================================================
CREATE TABLE GameClass (
    Title      VARCHAR(100)   NOT NULL,
    Studio     VARCHAR(50)    NOT NULL,
    ClassName  VARCHAR(50)    NOT NULL,
    CONSTRAINT PK_GameClass PRIMARY KEY (Title, Studio, ClassName),
    CONSTRAINT FK_GameClass_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_GameClass_Classes
        FOREIGN KEY (ClassName) REFERENCES Classes(ClassName)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 13) GAMENAME
--     Note: Removed the trailing comma before “);”
-- ===================================================================
CREATE TABLE GameName (
    Title     VARCHAR(100)  NOT NULL,
    Studio    VARCHAR(50)   NOT NULL,
    CharName  VARCHAR(100)  NOT NULL,
    CONSTRAINT PK_GameName PRIMARY KEY (Title, Studio, CharName),
    CONSTRAINT FK_GameName_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);  -- ← no comma here

-- ===================================================================
-- 14) ACCOUNTSTATS
-- ===================================================================
CREATE TABLE AccountStats (
    AccountID   INT            NOT NULL,
    Title       VARCHAR(100)   NOT NULL,
    Studio      VARCHAR(50)    NOT NULL,
    Stats       VARCHAR(100)   NOT NULL,
    CONSTRAINT PK_AccountStats PRIMARY KEY (AccountID, Title, Studio),
    CONSTRAINT FK_AccountStats_Accounts
        FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_AccountStats_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ===================================================================
-- 15) INVENTORY
--     (Fixed FK_Inventory_Characters order to match Characters’ PK.)
-- ===================================================================
CREATE TABLE Inventory (
    AccountID  INT           NOT NULL,
    Studio     VARCHAR(50)   NOT NULL,
    Title      VARCHAR(100)  NOT NULL,
    CharName   VARCHAR(100)  NOT NULL,
    ItemID     INT           NOT NULL,
    CONSTRAINT PK_Inventory PRIMARY KEY (AccountID, Studio, Title, CharName, ItemID),
    CONSTRAINT FK_Inventory_Accounts
        FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_Inventory_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_Inventory_Characters
        FOREIGN KEY (AccountID, Studio, Title, CharName)
          REFERENCES Characters(AccountID, Studio, Title, CharName)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_Inventory_Item
        FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ===================================================================
-- 16) STATTYPES
-- ===================================================================
CREATE TABLE StatTypes (
    Studio      VARCHAR(50)    NOT NULL,
    Title       VARCHAR(100)   NOT NULL,
    StatName    VARCHAR(50)    NOT NULL,
    Description TEXT           NULL,
    CONSTRAINT PK_StatTypes PRIMARY KEY (Studio, Title, StatName),
    CONSTRAINT FK_StatTypes_Game
        FOREIGN KEY (Title, Studio) REFERENCES Game(Title, Studio)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ===================================================================
-- 17) CHARACTERSTATS
--     (Fixed both FKs to match parent tables exactly.)
-- ===================================================================
CREATE TABLE CharacterStats (
    AccountID   INT             NOT NULL,
    Studio      VARCHAR(50)     NOT NULL,
    Title       VARCHAR(100)    NOT NULL,
    CharName    VARCHAR(100)    NOT NULL,
    StatName    VARCHAR(50)     NOT NULL,
    StatValue   DECIMAL(7,2)    NOT NULL,
    CONSTRAINT PK_CharacterStats PRIMARY KEY 
        (AccountID, Studio, Title, CharName, StatName),
    CONSTRAINT FK_CharacterStats_Characters
        FOREIGN KEY (AccountID, Studio, Title, CharName)
          REFERENCES Characters(AccountID, Studio, Title, CharName)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_CharacterStats_StatTypes
        FOREIGN KEY (Studio, Title, StatName)
          REFERENCES StatTypes(Studio, Title, StatName)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
