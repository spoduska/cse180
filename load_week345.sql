-- Weeks 3-5 section exercise: load data for the Beers database plus Tabs.
-- The first rows of each table are the ones in databeers.sql from lecture;
-- the rest were added for this exercise.
-- Run create_week345.sql first.

COPY Beers FROM stdin USING DELIMITERS '|';
Coors|Adolph Coors
Coors Lite|Adolph Coors
Miller|Miller Brewing
Miller Lite|Miller Brewing
MGD|Miller Brewing
Bud|Anheuser-Busch
Bud Lite|Anheuser-Busch
Michelob|Anheuser-Busch
Anchor Steam|Anchor Brewing
Liberty Ale|Anchor Brewing
Sierra Pale|Sierra Nevada
Torpedo|Sierra Nevada
\.

COPY Bars FROM stdin USING DELIMITERS '|';
Joes|123 Any Street|B7462A
Sues|456 My Way|C5473S
Moes|789 Elm Street|D2210M
Rosies|12 Ocean Ave|E3381R
Blue Note|55 Pacific Ave|F4402B
Hideout|8 Pier Rd|G5513H
\.

COPY Sells FROM stdin USING DELIMITERS '|';
Joes|Coors|2.50
Joes|Bud|2.50
Joes|Bud Lite|2.50
Joes|Michelob|2.50
Joes|Anchor Steam|3.50
Sues|Coors|2.00
Sues|Miller|2.00
Moes|Miller|2.75
Moes|Miller Lite|2.75
Moes|Bud|3.00
Moes|Michelob|3.25
Rosies|Coors|2.25
Rosies|Coors Lite|2.25
Rosies|Anchor Steam|4.00
Rosies|Sierra Pale|4.50
Blue Note|Torpedo|5.00
\.

-- \N denotes NULL
COPY Drinkers FROM stdin USING DELIMITERS '|';
Bill Jones|180 Saint St.|831-459-1812
Kelly Arthur|180 Alto Pl.|650-856-2002
Fred|1234 Fifth St.|831-426-1956
Rita Lopez|9 Bay St.|831-555-0101
Sam Chen|77 Hill Rd.|408-555-0199
Dana Wu|\N|415-555-0142
\.

COPY Likes FROM stdin USING DELIMITERS '|';
Bill Jones|Miller
Bill Jones|Michelob
Kelly Arthur|Anchor Steam
Fred|MGD
Bill Jones|Bud
Kelly Arthur|Coors
Rita Lopez|Coors Lite
Rita Lopez|Anchor Steam
Sam Chen|Bud Lite
Dana Wu|Torpedo
\.

COPY Frequents FROM stdin USING DELIMITERS '|';
Bill Jones|Joes
Bill Jones|Sues
Kelly Arthur|Joes
Rita Lopez|Rosies
Sam Chen|Moes
Sam Chen|Joes
Fred|Moes
Dana Wu|Blue Note
Dana Wu|Hideout
\.

-- Tabs(tabID, drinker, bar, openedAt, total, paidWith)
COPY Tabs FROM stdin USING DELIMITERS '|';
101|Bill Jones|Joes|2026-10-02 18:30:00|24.50|Venmo
102|Bill Jones|Sues|2026-10-09 21:15:00|12.00|Cash
103|Kelly Arthur|Sues|2026-10-02 22:05:00|41.00|Venmo
104|Rita Lopez|Rosies|2026-10-03 19:40:00|18.75|Venmo
105|Rita Lopez|Rosies|2026-10-10 20:10:00|30.00|Visa
106|Sam Chen|Moes|2026-10-04 17:55:00|9.50|Cash
107|Sam Chen|Joes|2026-10-11 23:30:00|33.25|Visa
108|Fred|Moes|2026-10-05 20:00:00|27.00|Venmo
109|Fred|Moes|2026-10-12 19:00:00|35.50|\N
110|\N|Blue Note|2026-10-06 22:45:00|52.00|Cash
111|Dana Wu|Blue Note|2026-10-06 21:00:00|15.00|Venmo
\.
