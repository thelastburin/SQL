create database mini_projectl;
create table T_TAB1
(
ID INT primary key,
GOODS_TYPE VARCHAR(50),
QUANTITY INT,
AMOUNT INT ,
SELLER_NAME VARCHAR(50)
);
insert into T_TAB1(id,goods_type,quantity,amount,seller_name)
values
(1,'MOBILE PHONE',2,400000,'MIKE'),
(2,'KEYBOARD',1,10000,'MIKE'),
(3,'MOBILE PHONE',1,50000,'JANE'),
(4,'MONITOR',1,110000,'JOE'),
(5,'MONITOR',2,80000,'JANE'),
(6,'MOBILE PHONE',1,130000,'JOE'),
(7,'MOBILE PHONE',1,60000,'ANNA'),
(8,'PRINTER',1,90000,'ANNA'),
(9,'KEYBOARD',2,10000,'ANNA'),
(10,'PRINTER',1,80000,'MIKE');

create table T_TAB2
(
ID INT primary key,
NAME VARCHAR(20),
SALARY INT,
AGE INT 
);
insert into T_TAB2(id,name,salary,age)
values
(1,'ANNA',110000,27),
(2,'JANE',80000,25),
(3,'MIKE',120000,25),
(4,'JOE',70000,24),
(5,'RITA',120000,29);
SELECT * FROM t_tab2

#1список уникальных категорий товаров 
SELECT  distinct GOODS_TYPE
from T_TAB1;

#суммарное количество и суммарную стоимость проданных мобильных телефонов
select sum(QUANTITY), Sum(AMOUNT)
from T_TAB1
where GOODS_TYPE = 'MOBILE PHONE';

#список сотрудников с заработной платой > 100000
select name,salary 
from T_TAB2
where salary > 100000;

#мини и макс возраст сотрудников, а  мини макс зп
select max(salary),max(age),min(salary),min(age)
from T_TAB2;

#среднее количество проданных клавиатур и принтеров
select GOODS_TYPE, avg(quantity)
FROM t_tab1
where goods_type = 'KEYBOARD' OR goods_type = 'PRINTER'
group by goods_type;

#имя сотрудника и суммарную стоимость проданных им товаров.
SELECT  SELLER_NAME, sum(AMOUNT)
FROM t_tab1
GROUP BY SELLER_NAME;

#Все по MIKE
select SELLER_NAME, GOODS_TYPE,QUANTITY,AMOUNT,SALARY,AGE
from T_TAB1
join T_TAB2
on T_TAB1.SELLER_NAME = T_TAB2.NAME
WHERE SELLER_NAME = 'Mike';
 
 #имя и возраст сотрудника, который ничего не продал
select name
from T_TAB2
where name not in
(select seller_name from T_TAB1);

#имя сотрудника с зп возрастом меньше 26 лет
select name,salary,age
from T_TAB2
where age < 26;

#Сколько строк вернёт следующий запрос:
SELECT * FROM T_TAB1 t
JOIN T_TAB2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';
#0 строк












