SELECT
    customerID,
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

# #Identify individual churned customers


customerID,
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
    
    #Identify individual churned customers
    
