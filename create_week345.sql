-- Weeks 3-5 section exercise: the Beers database from lecture (createbeers.sql)
-- plus one extra table, Tabs.
-- Part 3 asks you to add NOT NULL and UNIQUE constraints to this file.

DROP SCHEMA IF EXISTS week345 CASCADE;
CREATE SCHEMA week345;
SET search_path TO week345;

CREATE TABLE Beers (
  beer VARCHAR(30),
  manf VARCHAR(50),
  PRIMARY KEY (beer)
);

CREATE TABLE Bars (
  bar VARCHAR(30),
  addr VARCHAR(50),
  license VARCHAR(50),
  PRIMARY KEY (bar)
);

CREATE TABLE Sells (
  bar VARCHAR(30),
  beer VARCHAR(30),
  price REAL,
  PRIMARY KEY (bar, beer),
  FOREIGN KEY (bar) REFERENCES Bars,
  FOREIGN KEY (beer) REFERENCES Beers
);

CREATE TABLE Drinkers (
  drinker VARCHAR(30),
  addr VARCHAR(50),
  phone CHAR(16),
  PRIMARY KEY (drinker)
);

CREATE TABLE Likes (
  drinker VARCHAR(30),
  beer VARCHAR(30),
  PRIMARY KEY (drinker, beer),
  FOREIGN KEY (drinker) REFERENCES Drinkers,
  FOREIGN KEY (beer) REFERENCES Beers
);

CREATE TABLE Frequents (
  drinker VARCHAR(30),
  bar VARCHAR(30),
  PRIMARY KEY (drinker, bar),
  FOREIGN KEY (drinker) REFERENCES Drinkers,
  FOREIGN KEY (bar) REFERENCES Bars
);

-- New table: a tab that a drinker opens at a bar.
-- drinker is NULL for a walk-in customer who is not in Drinkers.
-- paidWith is NULL while the tab is still unpaid.
CREATE TABLE Tabs (
  tabID INTEGER,
  drinker VARCHAR(30),
  bar VARCHAR(30),
  openedAt TIMESTAMP,
  total NUMERIC(7,2),
  paidWith VARCHAR(20),
  PRIMARY KEY (tabID),
  FOREIGN KEY (drinker) REFERENCES Drinkers,
  FOREIGN KEY (bar) REFERENCES Bars
);
