SELECT
    COUNT(*) AS missing_totalcharges
FROM telco_churn_clean
WHERE TotalCharges IS NULL;

#Expected Categories
