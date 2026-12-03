-- general.sql

ALTER TABLE LaunchSite
ADD CONSTRAINT siteLaunchPadsPositive
CHECK (numLaunchPads > 0);

ALTER TABLE Mission
ADD CONSTRAINT validMissionOutcome
CHECK (outcome IN ('S', 'F', 'P') OR outcome IS NULL);

ALTER TABLE Contract
ADD CONSTRAINT ifNullPriceThenNullMethod
CHECK (price IS NOT NULL OR paymentMethod IS NULL);
