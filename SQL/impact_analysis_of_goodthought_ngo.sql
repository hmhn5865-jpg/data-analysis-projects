-- Project: Impact Analysis of GoodThought NGO Initiatives
-- Explore assignments, donations, and donors to understand NGO impact

-- highest_donation_assignments
SELECT
    a.assignment_name,
    a.region,
    ROUND(SUM(d.amount)::numeric, 2) AS rounded_total_donation_amount,
    dn.donor_type
FROM assignments AS a
JOIN donations AS d
    ON a.assignment_id = d.assignment_id
JOIN donors AS dn
    ON d.donor_id = dn.donor_id
GROUP BY
    a.assignment_name,
    a.region,
    dn.donor_type
ORDER BY
    rounded_total_donation_amount DESC
LIMIT 5;

-- top_regional_impact_assignments
SELECT
    assignment_name,
    region,
    impact_score,
    num_total_donations
FROM (
    SELECT
        a.assignment_name,
        a.region,
        a.impact_score,
        COUNT(d.donation_id) AS num_total_donations,
        ROW_NUMBER() OVER (
            PARTITION BY a.region
            ORDER BY a.impact_score DESC
        ) AS rn
    FROM assignments AS a
    JOIN donations AS d
        ON a.assignment_id = d.assignment_id
    GROUP BY
        a.assignment_id,
        a.assignment_name,
        a.region,
        a.impact_score
) ranked
WHERE rn = 1
ORDER BY region ASC;
