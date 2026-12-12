use netflix_project;

select *
from netflix;

create table `netflix2` (
  `show_id` text,
  `type` text,
  `title` text,
  `director` text,
  `cast` text,
  `country` text,
  `date_added` text,
  `release_year` int default null,
  `rating` text,
  `duration` text,
  `listed_in` text,
  `description` text,
  `row_num` int
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

insert into netflix2
select
  `show_id`,
  `type`,
  `title`,
  `director`,
  `cast`,
  `country`,
  `date_added`,
  `release_year`,
  `rating`,
  `duration`,
  `listed_in`,
  `description`,
  row_number() over (
    partition by
      `show_id`, `type`, `title`, `director`, `cast`,
      `country`, `date_added`, `release_year`, `rating`,
      `duration`, `listed_in`, `description`
  ) as row_num
from netflix;

delete
from netflix2
where row_num > 1;

update netflix2
set director = null
where director = '';

update netflix2
set `cast` = null
where `cast` = '';

update netflix2
set country = null
where country = '';

update netflix2
set date_added = str_to_date(trim(date_added), '%M %d, %Y')
where date_added is not null
and trim(date_added) != '';

alter table netflix2
modify column date_added date;

update netflix2
set duration = rating,
rating = null
where (duration is null or duration = '')
and (rating like '%min%' or rating like '%season%');

update netflix2 n1
join netflix2 n2
on n1.director = n2.director
set n1.country = n2.country
where n1.country is null
and n1.director is not null
and n2.country is not null
and n2.country != '';

update netflix2
set rating = 'not rating'
where rating is null
or rating = '';

alter table netflix2
add column duration_number int,
add column duration_unit varchar(20);

update netflix2
set duration_number = cast(substring_index(trim(duration), ' ', 1) as unsigned),
duration_unit = substring_index(trim(duration), ' ', -1)
where duration is not null
and trim(duration) != '';

alter table netflix2
drop column row_num;

select *
from netflix2;