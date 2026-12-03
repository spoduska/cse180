DROP SCHEMA Lab2 CASCADE;
CREATE SCHEMA Lab2;

CREATE TABLE Payload (
    payloadID INT,
    payloadName VARCHAR(40) NOT NULL,
    owner VARCHAR(40),
    massKg INT,
    payloadType CHAR(1),
    PRIMARY KEY (payloadID),
    UNIQUE (payloadName, owner)
);

CREATE TABLE LaunchSite (
    siteCode VARCHAR(40),
    siteName VARCHAR(40) NOT NULL,
    country VARCHAR(40),
    numLaunchPads INT,
    altitudeMeters INT,
    PRIMARY KEY (siteCode),
    UNIQUE (siteName, country)
);

CREATE TABLE Mission (
    missionID INT,
    launchSiteCode VARCHAR(40),
    scheduledLaunch TIMESTAMP NOT NULL,
    actualLaunch TIMESTAMP NOT NULL,
    rocketType VARCHAR(40),
    durationHours INT,
    outcome CHAR(1),
    PRIMARY KEY (missionID),
    FOREIGN KEY  (launchSiteCode) REFERENCES LaunchSite(siteCode)
);

CREATE TABLE Astronaut (
    astronautID INT,
    astronautName VARCHAR(40) NOT NULL,
    agency VARCHAR(40),
    dateOfBirth DATE,
    yearsExperience INT,
    PRIMARY KEY (astronautID),
    UNIQUE (astronautName)
);

CREATE TABLE Contract (
    contractID INT,
    missionID INT,
    signedDate DATE,
    priority CHAR(1),
    price NUMERIC(9,2),
    paymentMethod VARCHAR(40),
    PRIMARY KEY (contractID),
    UNIQUE (signedDate, paymentMethod, missionID),
    FOREIGN KEY (missionID) REFERENCES Mission(missionID)
);

CREATE TABLE PayloadIntegration (
    contractID INT,
    payloadID INT,
    integrationTime TIMESTAMP,
    numTechnicians INT,
    baySlot VARCHAR(40),
    PRIMARY KEY (contractID, payloadID),
    FOREIGN KEY (contractID) REFERENCES Contract(contractID),
    FOREIGN KEY (payloadID) REFERENCES Payload(payloadID)
);

CREATE TABLE MissionCrew (
    missionID INT,
    astronautID INT,
    role VARCHAR(40),
    compensation NUMERIC(9,2),
    PRIMARY KEY (missionID, astronautID),
    FOREIGN KEY (missionID) REFERENCES Mission(missionID),
    FOREIGN KEY (astronautID) REFERENCES Astronaut(astronautID)
);
