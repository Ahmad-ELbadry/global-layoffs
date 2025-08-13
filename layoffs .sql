  -- select the database table
  
SELECT *
 FROM my_project
;
  
  -- create a new table to freely edit it and don't messed up the row database
  
CREATE TABLE world_layoffs 
like my_project
 ;
 
 -- adding the data to the table to start work on it (this step can redone if deleted important data by mistake ) didn't use this one in the final project
 
 insert world_layoffs
 select *
 from my_project
 ;
  -- makeing sure that every thing is working fine by looking at the new table
  
select *
 from world_layoffs
;
 
-- Reviewing the data and found alot of null values and no id or leading column and some names need to be trimed or misspelled
-- Adding row number to delete dublcates
 
ALTER TABLE world_layoffs
ADD row_num int;

-- inserting row number data to the table 
-- (for it to work right you have to delete all data from the table or create a new table2 
-- than add the data like when we did it in the first table for me i just deleted me table and redid it with the data here not from above ^_^)

 insert  into world_layoffs
 with t as(
 select *,row_number()
 over(partition by company,location,industry,total_laid_off,percentage_laid_off,
 'date',stage,country,funds_raised_millions order by 'date') as row_num
 from my_project
 )
 select *
 from t
 ;
 
 -- check for dublecates  
 select *
 from world_layoffs
 where row_num >1
 ;
 -- delete it 
  delete 
 from world_layoffs
 where row_num >1
;

-- delete nulls from important columns
-- i did 2 times couse i had alot of nulls in total_laid_off still there and it is an important data column that i will use to do my analysis on so i need it to be right 
delete 
from world_layoffs 
where total_laid_off is null and percentage_laid_off is null
;
delete 
from world_layoffs 
where total_laid_off is null
;

-- Rewrite misspelled names or trim it
select distinct company
from world_layoffs
;
update world_layoffs
set company = 'Open' 
where company like '%&Open%'
 ;
 update world_layoffs
set company = trim(company) 
;
-- delete row_num row after no more need for it for more clean look
alter table world_layoffs
drop column row_num
 ;
-- and thats it for my project of cleaning data with sql
 