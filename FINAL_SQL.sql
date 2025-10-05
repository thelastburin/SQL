create database Customers_final;
select * from customers;

update customers set Gender = null where Gender = '';
update customers set Age = null where Age = '';

alter table customers modify Age int Null;

create table Transactions
(date_new Date,
ID_check int,
ID_client INT,
Count_products decimal(10,3),
Sum_payment decimal(10,2));

Load data infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\transactions_final.csv"
into table Transactions
fields terminated by ','
lines terminated by '\n'
ignore 1 rows;

select * from Transactions;
select * from customers;

# 1 задание
#список клиентов с непрерывной историей за год, то есть каждый месяц
select c.Id_client, t.date_new from customers c
join Transactions t 
on c.Id_client = t.ID_client;

#средний чек за период

select c.id_client, avg(t.sum_payment) from customers c 
join Transactions t 
on c.Id_client = t.ID_client
group by c.id_client;

#средняя сумма покупок за месяц
select id_client, avg(total_amount/ Tenure) as avg_month from customers
group by id_client;



#количество всех операций по клиенту
select c.id_client, count(t.id_check) from customers c 
join Transactions t 
on c.Id_client = t.ID_client
group by c.id_client;
 
 # 2 задание
#средняя сумма чека в месяц
select (month(date_new)), avg(sum_payment)
from Transactions
group by (month(date_new))
order by (month(date_new));

#среднее количество операций в месяц
select avg(ss) from (
select month(date_new) as m, count(id_check) as ss
from Transactions
group by month(date_new)
) a;

#среднее количество клиентов, которые совершали операции
select avg(ss) from (
select month(date_new) as m, count(distinct id_client) as ss
from Transactions
group by month(date_new)
) a;

#доля от общего количества операций за год и долю в месяц от общей суммы операций;
select date, operat,
  round(operat / sum(operat) over () * 100, 2) as op_s,
  total_amount,
  round(total_amount / sum(total_amount) over () * 100, 2) as sum_s
from (
  select date_format(date_new,'%m') date,
         count(distinct id_check) as operat,
         sum(sum_payment) as total_amount
  from Transactions
  group by date
) m


 #соотношение M/F/NA в каждом месяце с их долей затрат
 
 select
  month(t.date_new) m,
   gender,
  sum(t.sum_payment) s,
  round(
    sum(t.sum_payment)
    / sum(sum(t.sum_payment)) over (partition by month(t.date_new)) * 100, 2
  ) as spend_pct
from Transactions t
join customers c on c.id_client = t.id_client
group by m, gender

#3 задание 

select case
when c.Age is null then 'NA'
else concat(10 * floor(c.Age / 10), '+') end as age_group,
count(distinct t.id_check) as count,  
sum(t.sum_payment) as sum from Transactions t
join customers c on c.Id_client = t.id_client
group by age_group

