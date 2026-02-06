create database churns;
use churns;
select * from churn;
#Find the total number of customers
select count(CustomerID) from churn;
#How many customers have churned?
select count(Churn) from churn
where Churn='1';
#Count customers by gender.
select gender, count(*) as C_id 
from churn 
group by gender;
#List all distinct subscription types.
select subscription_type,count(*) as S_T
from churn
group by subscription_type;
# another method using distinct
select distinct subscription_type from churn;
#Find customers with tenure less than 6 months
select customerid,tenure from churn 
where tenure<6 ;
#Count customers by contract type
select contract_length ,count(*) from churn 
group by contract_length; 
#Find the churn rate (%).
select round(
(sum(case when churn=1 then 1 else 0 end)*100)/count(*),2
)as churn_rate_percentage
from churn;
#Count churned customers by subscription type
select subscription_type,count(*) as churned_c
from churn 
where Churn=1
group by subscription_type;
#Find average monthly charges for churned vs non-churned customers
select churn,avg(total_spend) as avg_charges
from churn 
group by churn;
# Find total customers grouped by contract type and churn
select contract_length,churn,count(*) from
churn 
group by contract_length,churn;
#Get the average tenure of churned customers
select churn,avg(tenure) as avg_tenure 
from churn 
group by churn;
#Rank subscription types by churn count.
select customerid,subscription_type, churn from 
(select customerid,subscription_type, churn ,
rank() over(
partition by subscription_type,customerid
order by churn desc)
as rnk 
 from (
select customerid,subscription_type,churn,
count(*)  from churn 
group by customerid,subscription_type,churn
)t
)ranked
where rnk=1;
#Calculate  churn over tenure
select tenure,count(*) as c_cu
from churn 
where churn=1
group by tenure
order by tenure;
#Find customers whose monthly charges are above the overall average
select customerid,contract_length,avg(total_spend) as monthly_charge
from churn
where contract_length='Monthly'
group by contract_length,customerid
order by customerid ;



