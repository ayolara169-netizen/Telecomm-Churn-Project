SELECT
    customerID,
    COUNT(*) AS customer_count
    


FROM telecom_churn;

SELECT
    COUNT(*) AS missing_totalcharges
FROM telecom_churn
WHERE TotalCharges IS NULL;

#Overall churn count and churn rate
