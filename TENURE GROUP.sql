 TenureGroup,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes'
        THEN 1 ELSE 0 END) AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes'
            THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM telco_churn_clean

GROUP BY TenureGroup

ORDER BY
    CASE TenureGroup
        WHEN 'Short' THEN 1
        WHEN 'Intermediate' THEN 2
        WHEN 'Long' THEN 3
    END;


