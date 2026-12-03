#! /usr/bin/env python

#  runSpaceLaunchApplication Solution
from datetime import datetime
import psycopg2, sys

# The three Python functions for Lab4 should appear below.
# Write those functions, as described in Lab4 Section 4 (and Section 5,
# which describes the Stored Function used by the third Python function).
#
# Write the tests of those function in main, as described in Section 7
# of Lab4.


# countAstronautsLaunchedFromSite (myConn, theSiteCode):
# The launch company wants to know how many different astronauts have actually
# launched from a given launch site.
# The MissionCrew table tells us which astronauts (astronautID) were crew on which
# missions (missionID), while the Mission table tells us which launch site
# (launchSiteCode) each mission launches from, and whether it has launched yet
# (actualLaunch).
#
# Besides the database connection, countAstronautsLaunchedFromSite has one
# parameter, a string, theSiteCode.
#
# countAstronautsLaunchedFromSite should return the number of different astronauts
# who were crew on a mission that launched from that site.  It returns -1 if
# there is no launch site whose siteCode is theSiteCode.
#
# For more details, including error handling and return codes, see the Lab4 pdf.


def countAstronautsLaunchedFromSite(myConn, theSiteCode):

    # return -1 if no launchsite has sitecode = thesitecode
    # otherwise, return number of different astronauts who were crew on mission
    # from that site that actually launched (actualLaunch IS NOT NULL). That number can be 0
    # need two queries to tell difference between site exists and doesn't exist

    try:
        myCursor = myConn.cursor()

        # check that the launch site exists
        # siteCode Primary Key of LaunchSite, so at most 1 row comes back
        sql = "SELECT siteCode FROM LaunchSite WHERE siteCode = %s"
        myCursor.execute(sql, (theSiteCode,))
        if myCursor.fetchone() is None:
            myCursor.close()
            return -1  # no launch site with siteCode

        # count different astronauts who were mission crew
        # need to be actually launched mission
        # DISTINCT needed (astronaut can crew mult missions from same site)
        sql = """SELECT COUNT(DISTINCT mc.astronautID)
                 FROM Mission m, MissionCrew mc
                 WHERE m.missionID = mc.missionID
                 AND m.launchSiteCode = %s
                 AND m.actualLaunch IS NOT NULL"""
        myCursor.execute(sql, (theSiteCode,))

    except:
        print(
            "countAstronautsLaunchedFromSite with argument",
            theSiteCode,
            "had error",
            file=sys.stderr,
        )
        myCursor.close()
        myConn.close()
        sys.exit(-1)

    # COUNT always returns one row
    row = myCursor.fetchone()
    myCursor.close()
    return row[0]


# end countAstronautsLaunchedFromSite


# refundScrubbedContracts (myConn, scrubDate):
# In the Contract table, paymentMethod is the method that the customer used to pay
# for the contract (e.g., 'WireTransfer', 'GovernmentGrant', 'CreditLine'), and it
# may also be NULL.
# Besides the database connection, refundScrubbedContracts has another parameter,
# scrubDate, which is a string formatted as YEAR-MONTH-DAY or YYYY-MM-DD.
# Every contract whose mission had its scheduledLaunch on scrubDate must be marked
# as refunded, by appending ' REFUNDED <scrubDate>' to its paymentMethod.
# If the year in scrubDate is not 2026, then no changes should be made, and
# refundScrubbedContracts should return -1.
#
# refundScrubbedContracts should return the number of contracts whose paymentMethod
# was updated.
#
# For more details, including NULL handling and error handling, see the Lab4 pdf.


def refundScrubbedContracts(myConn, scrubDate):

    # scrubDate = date string
    # 1. if year isnt 2026, change nothing and return -1
    # 2. otherwise, for every contract whose mission's scheduledLaunch falls
    #       on that date, append REFUNDED <scrubDate> to paymentMethod:
    #       - 'WireTransfer' becomes 'WireTransfer REFUNDED 2026-03-01'
    #       - NULL becomes 'REFUNDED 2026-03-01' with no leading space
    # 3. Don't touch contracts that already contain REFUNDED
    # 4. Return how many contracts updated

    # only scrub dates in 2026, otherwise change nothing, return -1
    # datetime.strptime parses 'YYYY-MM-DD' strong into date to read
    if datetime.strptime(scrubDate, "%Y-%m-%d").year != 2026:
        return -1

    try:
        myCursor = myConn.cursor()

        # Append ' REFUNDED <scrubDate>' to paymentMethod
        # - CASE handles NULL separately
        # - skip contracts already refunded
        sql = """UPDATE CONTRACT
                 SET paymentMethod = CASE WHEN paymentMethod IS NULL
                                          THEN 'REFUNDED ' || %s
                                          ELSE paymentMethod || ' REFUNDED ' || %s
                                     END
                 WHERE missionID IN (SELECT m.missionID
                                     FROM Mission m
                                     WHERE DATE(m.scheduledLaunch) = TO_DATE(%s, 'YYYY-MM-DD') )
                    AND ( paymentMethod IS NULL OR paymentMethod NOT LIKE '%%REFUNDED%%')"""
        myCursor.execute(sql, (scrubDate, scrubDate, scrubDate))

    except:
        print(
            "refundScrubContracts with argument",
            scrubDate,
            "had error",
            file=sys.stderr,
        )
        myCursor.close()
        myConn.close()
        sys.exit(-1)

    # rowcount = num contract rows the update changed
    numUpdated = myCursor.rowcount
    myCursor.close()
    return numUpdated


# end refundScrubbedContracts


# rewardCrew (myConn, minSuccessfulMissions, maxRewarded)
#
# The launch company wants to give a raise to some experienced astronauts who
# have flown successful missions.
#
# Besides the database connection, this Python function has two other parameters,
# minSuccessfulMissions and maxRewarded, which are both integers.
#
# rewardCrew invokes a Stored Function, rewardCrewFunction, that you will need to
# implement and store in the database according to the description in Section 5.
# The stored function rewardCrewFunction has the same parameters
# minSuccessfulMissions and maxRewarded as rewardCrew (but the database connection
# is not a parameter for the stored function), and rewardCrewFunction returns an
# integer.
#
# Section 5 tells you which astronauts get rewarded and how, and explains the
# integer value that rewardCrewFunction returns.  The rewardCrew Python function
# returns the same integer value that the rewardCrewFunction stored function returns.
#
# rewardCrewFunction doesn't print anything.  The rewardCrew function must only
# invoke the stored function rewardCrewFunction, which does all of the work for
# this part of the assignment; rewardCrew should not do any of the work itself.
#
# For more details, see the Lab4 pdf.


def rewardCrew(myConn, minSuccessfulMissions, maxRewarded):

    try:
        myCursor = myConn.cursor()
        sql = "SELECT rewardCrewFunction(%s, %s)"
        myCursor.execute(sql, (minSuccessfulMissions, maxRewarded))
    except:
        print(
            "Call of rewardCrewFunction with arguments",
            minSuccessfulMissions,
            maxRewarded,
            "had error",
            file=sys.stderr,
        )
        myCursor.close()
        myConn.close()
        sys.exit(-1)

    row = myCursor.fetchone()
    myCursor.close()
    return row[0]


# end rewardCrew


def main():
    port = "5432"
    userID = "cse180"
    pwd = "database4me"

    # Optional command line arguments: <userid> <password>
    if len(sys.argv) == 3:
        userID = sys.argv[1]
        pwd = sys.argv[2]

    # Try to make a connection to the database
    try:
        myConn = psycopg2.connect(port=port, user=userID, password=pwd)
    except:
        print("Connection to database failed", file=sys.stderr)
        sys.exit(-1)

    # We're making every SQL statement a transaction that commits.
    # Don't need to explicitly begin a transaction.
    # Could have multiple statement in a transaction, using myConn.commit when we want to commit.

    myConn.autocommit = True

    # There are other correct ways of writing all of these calls correctly in Python.

    # Perform tests of countAstronautsLaunchedFromSite, as described in Section 7 of Lab4.
    # Print their outputs (including error outputs) here, not in countAstronautsLaunchedFromSite.
    # You may use a Python method to help you do the printing.

    for theSiteCode in ["KSC", "BOCA", "WSLS", "LAX", "VSFB"]:
        result = countAstronautsLaunchedFromSite(myConn, theSiteCode)
        if result >= 0:
            print("Number of astronauts launched from site", theSiteCode, "is", result)
        else:
            print(
                "Error: countAstronautsLaunchedFromSite(",
                theSiteCode,
                ") returned",
                result,
                "because there is no launch site with sitecode",
                theSiteCode,
            )
        print()

    # Perform tests of refundScrubbedContracts, as described in Section 7 of Lab4.
    # Print their outputs (including error outputs) here, not in refundScrubbedContracts.
    # You may use a Python method to help you do the printing.

    for scrubDate in [
        "2026-03-01",
        "2025-09-15",
        "2026-02-14",
        "2026-03-01",
        "2026-06-25",
    ]:
        result = refundScrubbedContracts(myConn, scrubDate)
        if result >= 0:
            print(
                "Number of contracts refunded by refundScrubbedContracts for",
                scrubDate,
                "is",
                result,
            )
        else:
            print(
                "Error: refundScrubbedContracts(",
                scrubDate,
                ") returned",
                result,
                "because the year of scrubDate is not 2026",
            )
        print()

    # Perform tests of rewardCrew, as described in Section 7 of Lab4,
    # Print their outputs (including error outputs) here, not in rewardCrew.
    # You may use a Python method to help you do the printing.

    for minSuccessfulMissions, maxRewarded in [(0, 3), (3, 1), (2, 2), (3, 5), (1, 10)]:
        result = rewardCrew(myConn, minSuccessfulMissions, maxRewarded)
        if result >= 0:
            print(
                "Number of astronauts rewarded for minSuccessfulMissions",
                minSuccessfulMissions,
                "and maxRewarded",
                maxRewarded,
                "is",
                result,
            )
        else:
            print(
                "Error: rewardCrew( minSuccessfulMissions =",
                minSuccessfulMissions,
                ", maxRewarded =",
                maxRewarded,
                ") returned",
                result,
                "because both parameters must be greater than 0",
            )
        print()

    # end test

    myConn.close()
    sys.exit(0)


# end

# ------------------------------------------------------------------------------
if __name__ == "__main__":
    main()

# end
