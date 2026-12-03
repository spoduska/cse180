DROP SCHEMA Lab1 CASCADE;
CREATE SCHEMA Lab1;

CREATE TABLE Payload (
    payloadID INT,
    payloadName VARCHAR(40),
    owner VARCHAR(40),
    massKg INT,
    payloadType CHAR(1),
    PRIMARY KEY (payloadID)
);

CREATE TABLE LaunchSite (
    siteCode VARCHAR(40),
    siteName VARCHAR(40),
    country VARCHAR(40),
    numLaunchPads INT,
    altitudeMeters INT,
    PRIMARY KEY (siteCode)
);

CREATE TABLE Mission (
    missionID INT,
    launchSiteCode VARCHAR(40),
    scheduledLaunch TIMESTAMP,
    actualLaunch TIMESTAMP,
    rocketType VARCHAR(40),
    durationHours INT,
    outcome CHAR(1),
    PRIMARY KEY (missionID),
    FOREIGN KEY  (launchSiteCode) REFERENCES LaunchSite(siteCode)
);

CREATE TABLE Astronaut (
    astronautID INT,
    astronautName VARCHAR(40),
    agency VARCHAR(40),
    dateOfBirth DATE,
    yearsExperience INT,
    PRIMARY KEY (astronautID)
);

CREATE TABLE Contract (
    contractID INT,
    missionID INT,
    signedDate DATE,
    priority CHAR(1),
    price NUMERIC(9,2),
    paymentMethod VARCHAR(40),
    PRIMARY KEY (contractID),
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
