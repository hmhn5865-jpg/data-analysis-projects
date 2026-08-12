-- Project: Analyzing Students' Mental Health
-- Explore whether international students have a higher risk of depression,
-- and whether length of stay is a contributing factor.

-- Preview the data
SELECT *
FROM students;

-- Average depression, social connectedness, and acculturative stress
-- scores by length of stay, for international students
SELECT
    stay,
    COUNT(*) AS count_int,
    ROUND(AVG(todep), 2) AS average_phq,
    ROUND(AVG(tosc), 2) AS average_scs,
    ROUND(AVG(toas), 2) AS average_as
FROM students
WHERE inter_dom = 'Inter'
GROUP BY stay
ORDER BY stay DESC;
