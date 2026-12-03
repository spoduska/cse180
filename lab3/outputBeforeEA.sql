-- outputBeforeEA.sql
-- command input and output on tables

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
----------------------------------------------------------------------------------------------------------------------------------------------
 GroupAggregate  (cost=4375.05..4440.04 rows=310 width=142) (actual time=34.230..37.110 rows=13 loops=1)
   Group Key: m.missionid
   ->  Nested Loop  (cost=4375.05..4433.23 rows=391 width=108) (actual time=34.146..36.982 rows=400 loops=1)
         ->  Gather Merge  (cost=4374.90..4419.46 rows=391 width=10) (actual time=34.110..36.659 rows=400 loops=1)
               Workers Planned: 1
               Workers Launched: 1
               ->  Sort  (cost=3374.89..3375.46 rows=230 width=10) (actual time=28.576..28.599 rows=200 loops=2)
                     Sort Key: c.missionid
                     Sort Method: quicksort  Memory: 37kB
                     Worker 0:  Sort Method: quicksort  Memory: 34kB
                     ->  Parallel Seq Scan on contract c  (cost=0.00..3365.86 rows=230 width=10) (actual time=0.524..28.221 rows=200 loops=2)
                           Filter: ((price >= 90000.00) AND (priority = 'H'::bpchar))
                           Rows Removed by Filter: 99809
         ->  Memoize  (cost=0.16..0.30 rows=1 width=102) (actual time=0.000..0.000 rows=1 loops=400)
               Cache Key: c.missionid
               Cache Mode: logical
               Hits: 387  Misses: 13  Evictions: 0  Overflows: 0  Memory Usage: 2kB
               ->  Index Scan using mission_pkey on mission m  (cost=0.15..0.29 rows=1 width=102) (actual time=0.003..0.003 rows=1 loops=13)
                     Index Cond: (missionid = c.missionid)
 Planning Time: 0.511 ms
 Execution Time: 37.209 ms
(21 rows)
