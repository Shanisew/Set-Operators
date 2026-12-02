/* Question 1 */
proc sql;

select customer_id

from orion.order_fact

 Intersect
 
 select distinct customer_id
 
from orion.customer 

;quit;
