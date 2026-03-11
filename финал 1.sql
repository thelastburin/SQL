create database users_adverts;
create table users
(
date date,
user_id varchar(50),
view_adverts int
);

#user с 2023-11-07 по 2023-11-15
select count(distinct user_id) from
users
where date between '2023-11-07' and '2023-11-15';

#user с наибольшим количество объявлений
select user_id, sum(view_adverts)
from users
group by user_id
order by sum(view_adverts) desc
limit 1;

# день с наибольшим средним количеством просмотренных рекламных объявлений
select  date, sum(view_adverts) / count(distinct user_id) as AVGG
from users
group by date
having count(distinct user_id)>500
order by AVGG desc
limit 1;

#Продолжительность присутствия пользователя на сайте
select *, count(date) over (partition by user_id) as LT
from users
order by LT;
# среднее количество просмотренной рекламы за день, а затем выясните, у кого самый высокий средний показатель среди тех, кто был активен как минимум в 5 разных дней.
select user_id, sum(view_adverts)/count(distinct date) as AVGG
from users
group by user_id
having count(distinct date)>5
order by AVGG desc;