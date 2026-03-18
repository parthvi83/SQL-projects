use crop_mock;
show tables;
select*from climate_agriculture;
select*from crop_production;

#1.Display total production for each state. Sort in descending order.
select sum(production),state
from crop_production
group by state
order by sum(production) desc;

#2.Find average annual rainfall. 
select avg(annual_rainfall),rainfall_category
from climate_agriculture
group by rainfall_category;

#3. Display crops with production greater than 50,000. 
select crop,production
from crop_production
where production>50000;

#4.Show total production and average rainfall for each crop. 
select avg(cl.annual_rainfall),sum(cr.production),cr.crop
from climate_agriculture cl inner join crop_production cr
on cl.record_id=cr.record_id
group by cr.crop;

#5.Display states where total production is greater than 200000.
select state,sum(production)
from crop_production
group by state
having sum(production)>200000;

#6. Find crops whose average production is higher than overall average production. 
select crop,avg(production)
from crop_production
group by crop
having avg(production)>(select avg(production)from crop_production);

#7.Display state-wise total production and average fertilizer usage.
select cr.state,sum(cr.production),avg(cl.fertilizer)
from climate_agriculture cl inner join crop_production cr
on cl.record_id=cr.record_id
group by cr.state;

#8.Find the state with the highest total production. 
select state,sum(production)
from crop_production
group by state
order by sum(production) desc
limit 1;

#9. Find crops grown where rainfall is above overall average rainfall.
select cr.crop,cl.annual_rainfall
from climate_agriculture cl inner join crop_production cr
on cl.record_id=cr.record_id
where cl.annual_rainfall >(select avg(cl.annual_rainfall) from climate_agriculture);


#10. Find states where the total production is greater than 200000 and the average annual rainfall is greater than 800 mm. Display state, total production, and 
#average rainfall. Sort by total production in descending order.   
select cr.state,sum(cr.production),avg(cl.annual_rainfall)
from climate_agriculture cl inner join crop_production cr
on cl.record_id=cr.record_id
group by cr.state
having sum(cr.production)>200000 and avg(cl.Annual_Rainfall) > 800
order by sum(cr.production) desc;
