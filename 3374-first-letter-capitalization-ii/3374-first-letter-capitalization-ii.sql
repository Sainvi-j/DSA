# Write your MySQL query statement below
WITH RECURSIVE words AS (
    SELECT content_id,
           1 AS idx,
           SUBSTRING_INDEX(content_text, ' ', 1) AS word,
           IF(LOCATE(' ', content_text) > 0,
              SUBSTRING(content_text, LOCATE(' ', content_text) + 1),
              NULL) AS rest
    FROM user_content
    UNION ALL
    SELECT content_id,
           idx + 1,
           SUBSTRING_INDEX(rest, ' ', 1),
           IF(LOCATE(' ', rest) > 0,
              SUBSTRING(rest, LOCATE(' ', rest) + 1),
              NULL)
    FROM words
    WHERE rest IS NOT NULL
),
parts AS (
    SELECT content_id, idx,
           1 AS pidx,
           SUBSTRING_INDEX(word, '-', 1) AS part,
           IF(LOCATE('-', word) > 0,
              SUBSTRING(word, LOCATE('-', word) + 1),
              NULL) AS rest
    FROM words
    WHERE word REGEXP '^[A-Za-z]+(-[A-Za-z]+)+$'
    UNION ALL
    SELECT content_id, idx,
           pidx + 1,
           SUBSTRING_INDEX(rest, '-', 1),
           IF(LOCATE('-', rest) > 0,
              SUBSTRING(rest, LOCATE('-', rest) + 1),
              NULL)
    FROM parts
    WHERE rest IS NOT NULL
),
hyphen_fixed AS (
    SELECT content_id, idx,
           GROUP_CONCAT(
               CONCAT(UPPER(LEFT(part, 1)), LOWER(SUBSTRING(part, 2)))
               ORDER BY pidx SEPARATOR '-'
           ) AS fixed
    FROM parts
    GROUP BY content_id, idx
),
converted AS (
    SELECT w.content_id, w.idx,
           CASE
               WHEN w.word NOT REGEXP '^[A-Za-z]' THEN w.word
               WHEN h.fixed IS NOT NULL THEN h.fixed
               ELSE CONCAT(UPPER(LEFT(w.word, 1)), LOWER(SUBSTRING(w.word, 2)))
           END AS new_word
    FROM words w
    LEFT JOIN hyphen_fixed h
           ON h.content_id = w.content_id AND h.idx = w.idx
)
SELECT u.content_id,
       u.content_text AS original_text,
       GROUP_CONCAT(c.new_word ORDER BY c.idx SEPARATOR ' ') AS converted_text
FROM user_content u
JOIN converted c ON c.content_id = u.content_id
GROUP BY u.content_id, u.content_text
ORDER BY u.content_id;