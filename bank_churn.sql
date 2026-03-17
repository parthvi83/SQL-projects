use practice;
show tables;

select * from bank_customer_churn;

#1.Show all customers with their country and balance.
select country,balance,customer_id from bank_customer_churn;

#2. Display customers who have a credit card. 
select * from bank_customer_churn where credit_card = 1;

#3.Count total number of customers. 
select count(customer_id) from bank_customer_churn;

#4. Find the average balance by country, but only include countries having more than 50 customers. 
select avg(balance),country
from bank_customer_churn
group by country 
having count(distinct (customer_id)) > 50;

#5.Find gender-wise average credit score, but only for active members. 
select avg(credit_score),active_member,gender
from bank_customer_churn
group by active_member ,gender
having active_member = 1;

#6.Find number of churned customers.
select count(*),churn 
from bank_customer_churn
where churn = 1;

#7. Find average credit score of active members.
select round(avg(credit_score),2),active_member
from bank_customer_churn
group by active_member 
having active_member = 1;

#8.Find customers whose balance is higher than average balance. 
select*from bank_customer_churn;

select customer_id from bank_customer_churn bcc 
where balance >(select avg(balance)from bank_customer_churn);

#9.  Find country-wise churn count and average balance, but show only those countries where churn count is greater than 10.
select count(churn),avg(balance),country from bank_customer_churn
group by country 
having count(churn)>10;

#10.Find the country-wise average balance, but show only those 
#countries whose average balance is greater than the overall average balance of all customers.
select round(avg(balance),2),country from bank_customer_churn
group by country
having avg(balance) > (select avg(balance) from bank_customer_churn);