cse180=# EXPLAIN ANALYZE
  SELECT m.missionID, m.rocketType,
         COUNT(*) AS numPremium,
         AVG(c.price) AS avgPremiumPrice
  FROM Mission m, Contract c
  WHERE m.missionID = c.missionID
    AND c.priority = 'H'
    AND c.price >= 90000.00
  GROUP BY m.missionID, m.rocketType
  ORDER BY m.missionID;
                                                                    QUERY PLAN                                                                     
---------------------------------------------------------------------------------------------------------------------------------------------------
 Sort  (cost=958.86..959.64 rows=310 width=142) (actual time=1.688..1.693 rows=13 loops=1)
   Sort Key: m.missionid
   Sort Method: quicksort  Memory: 25kB
   ->  HashAggregate  (cost=942.16..946.03 rows=310 width=142) (actual time=1.654..1.671 rows=13 loops=1)
         Group Key: m.missionid
         Batches: 1  Memory Usage: 37kB
         ->  Nested Loop  (cost=12.59..939.23 rows=391 width=108) (actual time=0.249..1.389 rows=400 loops=1)
               ->  Bitmap Heap Scan on contract c  (cost=12.43..925.46 rows=391 width=10) (actual time=0.218..0.899 rows=400 loops=1)
                     Recheck Cond: ((priority = 'H'::bpchar) AND (price >= 90000.00))
                     Heap Blocks: exact=205
                     ->  Bitmap Index Scan on contractindex  (cost=0.00..12.33 rows=391 width=0) (actual time=0.156..0.157 rows=400 loops=1)
                           Index Cond: ((priority = 'H'::bpchar) AND (price >= 90000.00))
               ->  Memoize  (cost=0.16..0.30 rows=1 width=102) (actual time=0.000..0.000 rows=1 loops=400)
                     Cache Key: c.missionid
                     Cache Mode: logical
                     Hits: 387  Misses: 13  Evictions: 0  Overflows: 0  Memory Usage: 2kB
                     ->  Index Scan using mission_pkey on mission m  (cost=0.15..0.29 rows=1 width=102) (actual time=0.003..0.003 rows=1 loops=13)
                           Index Cond: (missionid = c.missionid)
 Planning Time: 0.415 ms
 Execution Time: 1.794 ms
(20 rows)
