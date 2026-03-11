select * from listenings;
select * from audiobooks;
select * from audio_cards;

#Книга 'Coraline', сколько пользователей прослушало больше 10%
select count(distinct ac.user_id)
from audiobooks ab
join audio_cards ac
on ac.audiobook_uuid = ab.uuid
where ab.title = 'Coraline' and ac.progress > 0.1* ab.duration;

# книга, которую слушает больше всего людей
select ab.title,count(ac.user_id)
from audiobooks ab
join audio_cards ac
on ac.audiobook_uuid = ab.uuid
group by ab.title
order by count(ac.user_id) desc
limit 1;

#книга, которую чаще всего дослушивают до конца
select ab.title,Count(*)
from audiobooks ab
join audio_cards ac
on ac.audiobook_uuid = ab.uuid
where ac.progress = ab.duration
group by ab.title
order by Count(*) desc
limit 1;

#По os_name и title выведите количество пользователей, сумму прослушивания в часах. 
select distinct ab.title , count(distinct l.user_id),  l.os_name distinct , sum(l.position_to - l.position_from)/3600.0 as Hours 
from listenings l
join audiobooks ab
on l.audiobook_uuid = ab.uuid
where l.is_test = 0
group by l.os_name, ab.title
order by Hours desc;
