SELECT
    PhoneService,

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

GROUP BY PhoneService

ORDER BY churn_rate_percentage DESC;

SELECT
    TechSupport,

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

GROUP BY TechSupport

ORDER BY churn_rate_percentage DESC;
#Churn by Phone Techsupport



