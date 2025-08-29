// comment
MATCH (person:Person {name: $name})-[rel:KNOWS*1..3]->(friend:Person)
WHERE friend.age >= 18 AND NOT friend.active = false
OPTIONAL MATCH (friend)-[:LIVES_IN]->(city:City)
WITH friend, count(rel) AS total, collect(city.name) AS cities
RETURN friend.name AS name, total, cities, 3.14 AS pi, "text" AS label, null AS nothing
ORDER BY total DESC
LIMIT 10;

CREATE (ada:Person {name: 'Ada', born: 1815, tags: ['math', 'code']})
MERGE (ada)-[:WROTE {year: 1843}]->(:Note {title: 'Notes'})
SET ada.active = true
DELETE ada.tmp;
