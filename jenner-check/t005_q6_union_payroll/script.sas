/*Question 6 */

Proc sql;

select 
'Total paid to All Female Representatives',
	sum(salary) as salary,
	count(*) as total
	
from orion.sales

where Gender='F' and Job_title contains 'Rep'

Union 

select 

'Total paid to All Male Representatives',
	sum(salary) as salary,
	count(*) as total

from
	orion.sales
	
where Gender= 'M' and Job_title contains 'Rep'

;
Quit;
