SELECT * FROM fortress1;
SELECT * FROM fortress2;
SELECT * FROM biomes;
SELECT COUNT(*) AS start_count_f1 FROM fortress1;

--Question 1
SELECT mob_name, spawns
FROM fortress1
WHERE spawns = (SELECT MAX(spawns)
FROM fortress1
);

--Question 2
SELECT mob_name, spawns
FROM fortress1
WHERE spawns > ANY (SELECT spawns FROM fortress2);

--Question 3
SELECT mob_name, biome_id
FROM fortress1
WHERE (mob_name, biome_id) IN (SELECT mob_name, biome_id FROM fortress2)
ORDER BY biome_id, mob_name;

--Question 4

--Question 5
SELECT mob_name, spawns
FROM fortress1
WHERE spawns > (SELECT AVG(biome_avg)FROM 
(SELECT biome_id, AVG(spawns) AS biome_avg
FROM fortress1
GROUP BY biome_id
)
);

--Question 6
WITH biome_summary AS (
SELECT b.biome_id, b.biome_name,
(SELECT AVG(f1.spawns) FROM fortress1 f1 WHERE f1.biome_id = b.biome_id) AS f1_avg,
(SELECT AVG(f2.spawns) FROM fortress2 f2 WHERE f2.biome_id = b.biome_id) AS f2_avg
FROM biomes b)
SELECT * FROM biome_summary
ORDER BY biome_id;


--Question 8
INSERT INTO fortress1 (mob_name, biome_id, spawns, last_seen)
SELECT f2.mob_name, f2.biome_id, f2.spawns, f2.last_seen
FROM fortress2 f2
WHERE NOT EXISTS (
  SELECT 1
  FROM fortress1 f1
  WHERE f1.mob_name = f2.mob_name
    AND f1.biome_id = f2.biome_id
);


SELECT COUNT(*) AS end_count_f1 FROM fortress1;

