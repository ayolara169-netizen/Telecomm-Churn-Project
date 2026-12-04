SELECT
    COUNS total_rows,

    SUM(
        CASE
            WHEN customerID IS NULL
              OR TRIM(customerID) = ''
            THEN 1 ELSE 0
        END
    ) AS missing_customerID,

    SUM(
        CASE
            WHEN TotalCharges IS NULL
              OR TRIM(TotalCharges) = ''
            THEN 1 ELSE 0
        END
    ) AS missing_totalcharges

FROM telecom_churn;

#checking for blank values with customers with zero tenure
