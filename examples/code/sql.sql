-- comment
/* block comment */
CREATE TABLE users (
  id          SERIAL PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  age         INT CHECK (age >= 0),
  active      BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (name, age) VALUES ('Ada', 36), ('Linus', 54);

SELECT u.name, COUNT(o.id) AS total, AVG(o.amount) AS average
FROM users AS u
LEFT JOIN orders o ON o.user_id = u.id
WHERE u.active = TRUE AND u.age BETWEEN 18 AND 65 AND u.name LIKE 'A%'
GROUP BY u.name
HAVING COUNT(o.id) > 1
ORDER BY total DESC
LIMIT 10 OFFSET 0;

UPDATE users SET active = FALSE WHERE id IN (SELECT user_id FROM bans);
DELETE FROM users WHERE created_at < '2020-01-01' AND name IS NULL;
