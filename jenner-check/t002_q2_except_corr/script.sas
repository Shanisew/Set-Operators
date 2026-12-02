/*Question 2 */

proc sql;

select employee_id 

from orion.employee_organization


except corr

select distinct employee_id 

from orion.employee_donations

;
quit;
