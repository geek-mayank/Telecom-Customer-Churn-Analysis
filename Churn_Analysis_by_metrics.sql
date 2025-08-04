--overall churn rate
SELECT
  count(*) as total_customers,
  sum(case when churn = 'Yes' then 1 else 0 end) as churned_customers,
  round(sum(case when churn = 'Yes' then 1 else 0 end) * 100 / count(*), 2) as churn_rate
from telco_customer_churn;

--churn by contract type
SELECT
  contract,
  count(*) as total_customers,
  SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
from telco_customer_churn
GROUP BY
  contract
ORDER BY
  churn_rate desc;

--churn by internet service type
SELECT
  internetservice,
  count(*) as total_customers,
  SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
from telco_customer_churn
GROUP BY
  internetservice
ORDER BY
  churn_rate desc;

--average monthly charges for churned vs retained customers
SELECT
  CASE WHEN churn = 'Yes' THEN 'Churned Customers' ELSE 'Retained Customers' END,
  round(avg(monthlycharges)::numeric,2) as avg_monthly_charges,
  round(avg(totalcharges)::numeric, 2) as avg_total_charges
from telco_customer_churn
GROUP BY
  churn

--churn analysis by gender
SELECT 
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_customer_churn
GROUP BY gender
ORDER BY gender;

-- payment method impact on churn
SELECT 
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_customer_churn
GROUP BY paymentmethod
ORDER BY churn_rate DESC;
