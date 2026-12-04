CREATE DATABASE IF NOT EXISTS `telco_churn_dab` ;
USE `telco_churn_dab` ;


select *
from telecom_churn;

select count(*) AS total_customer
from telecom_churn;
# check for null values

SELECT
    COUNT(*) AS total_rows,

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

#checking for blank valus with customers with zero tenure

SELECT
    tenure,
    COUNT(*) AS customer_count
FROM telecom_churn
WHERE TotalCharges IS NULL
   OR TRIM(TotalCharges) = ''
GROUP BY tenure;

#Checking for customers id values

SELECT
    customerID,
    COUNT(*) AS customer_count
    


FROM telecom_churn;

SELECT
    COUNT(*) AS missing_totalcharges
FROM telecom_churn
WHERE TotalCharges IS NULL;

#Overall churn count and churn rate

SELECT
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY Churn
ORDER BY customer_count DESC;

#calculating churn rate by percentage

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS churned_customers,

    SUM(
        CASE
            WHEN Churn = 'No' THEN 1
            ELSE 0
        END
    ) AS retained_customers,

    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM telco_churn_clean;

SELECT
    gender,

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

GROUP BY gender

ORDER BY churn_rate_percentage DESC;

SELECT

    Contract,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY Contract;


SELECT
    SeniorCitizen,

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

GROUP BY SeniorCitizen

ORDER BY churn_rate_percentage DESC;

#Churn by Partner


SELECT
    Partner,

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

GROUP BY Partner

ORDER BY churn_rate_percentage DESC;

#Churn by Dependent

#Churn by Contract
SELECT
    Dependents,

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

GROUP BY Dependents

ORDER BY churn_rate_percentage DESC;

#churn by Tenure Group


SELECT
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


SELECT
    Contract,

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

GROUP BY Contract

ORDER BY churn_rate_percentage DESC;

#Churn by paperlessbilling

SELECT
    PaperlessBilling,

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

GROUP BY PaperlessBilling

ORDER BY churn_rate_percentage DESC;

#Churn by Payment


SELECT
    PaymentMethod,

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

GROUP BY PaymentMethod

ORDER BY churn_rate_percentage DESC;

#Churn by Internet Serice

SELECT
    InternetService,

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

GROUP BY InternetService

ORDER BY churn_rate_percentage DESC;

#Churn by Online Security


SELECT
    OnlineSecurity,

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

GROUP BY OnlineSecurity

ORDER BY churn_rate_percentage DESC;

#Church by Tech Support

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
#Churn by Phone Service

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

#Churn by Multiplelines

SELECT
    MultipleLines,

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

GROUP BY MultipleLines

ORDER BY churn_rate_percentage DESC;

#Churn by online backup

SELECT
    OnlineBackup,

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

GROUP BY OnlineBackup

ORDER BY churn_rate_percentage DESC;



#H.Strong by streaming

SELECT
    StreamingTV,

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

GROUP BY StreamingTV

ORDER BY churn_rate_percentage DESC;

#Churn by streaming Movies

SELECT
    StreamingMovies,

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

GROUP BY StreamingMovies

ORDER BY churn_rate_percentage DESC;

#Churn Average Monthly Charge

SELECT
    Churn,

    COUNT(*) AS customer_count,

    ROUND(
        AVG(MonthlyCharges),
        2
    ) AS average_monthly_charges

FROM telco_churn_clean

GROUP BY Churn

ORDER BY average_monthly_charges DESC;

#Churn by monthly Average


SELECT
    Churn,

    COUNT(*) AS customer_count,

    ROUND(
        AVG(TotalCharges),
        2
    ) AS average_total_charges
    
    SELECT
    SeniorCitizen,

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

GROUP BY SeniorCitizen

ORDER BY churn_rate_percentage DESC;

FROM telco_churn_clean

GROUP BY Churn;

#Average Total Charge


SELECT
    Churn,

    COUNT(*) AS customer_count,

    ROUND(
        AVG(TotalCharges),
        2
    ) AS average_total_charges

FROM telco_churn_clean

GROUP BY Churn;

#Analyse churn by Contract and Tenure Group together.

SELECT
    Contract,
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

GROUP BY
    Contract,
    TenureGroup

ORDER BY churn_rate_percentage DESC;

#Identify high-risk customer groups


SELECT COUNT(*) AS cleaned_customers
FROM telco_churn_clean;

DESCRIBE telco_churn_clean;


SELECT
    gender,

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

GROUP BY gender

ORDER BY churn_rate_percentage DESC;

#Churn by Gender

SELECT
    SeniorCitizen,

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

GROUP BY SeniorCitizen

ORDER BY churn_rate_percentage DESC;

#Churn by Seniorcitizens
SELECT
    Contract,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY Contract;

#Check the renamed Contract values:


SELECT
    COUNT(*) AS missing_totalcharges
FROM telco_churn_clean
WHERE TotalCharges IS NULL;

#Expected Categories

SELECT
    SeniorCitizen,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY SeniorCitizen;

#Seniorcitizen conversion

SELECT
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY Churn
ORDER BY customer_count DESC;

#contracted by analysising the churn


SELECT
    Contract,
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

GROUP BY
    Contract,
    TenureGroup

ORDER BY churn_rate_percentage DESC;

#Churn Analysis by Contract


SELECT
    Contract,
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

GROUP BY
    Contract,
    TenureGroup

ORDER BY churn_rate_percentage DESC;


SELECT
    Contract,
    COUNT(*) AS customer_count
FROM telco_churn_clean
GROUP BY Contract;
#Identify individual churned customers
ustomerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    TenureGroup,
    Contract,
    InternetService,
    OnlineSecurity,
    TechSupport,
    MonthlyCharges,
    PaymentMethod,
    Churn

FROM telco_churn_clean

WHERE Churn = 'Yes'

ORDER BY
    tenure ASC,
    MonthlyCharges DESC;

#Export the cleaned customer table

SELECT *
FROM telco_churn_clean;









































































