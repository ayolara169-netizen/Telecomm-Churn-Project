SELECT
    Contract,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY Contract;

#Check the renamed Contract values:
