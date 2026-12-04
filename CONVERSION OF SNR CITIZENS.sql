SELECT
    SeniorCitizen,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY SeniorCitizen;

#Seniorcitizen conversion
