/*Question 3 */

proc sql;

select count(*) as total

from (select customer_Id

from orion.order_fact

 Intersect
 
 select customer_Id
 
from orion.customer)

;quit;
