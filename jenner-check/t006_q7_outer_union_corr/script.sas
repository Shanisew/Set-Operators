/*Question 7 */


proc sql;

select *

from orion.Qtr1_2007

Outer union Corr 

Select * 

from orion.Qtr2_2007

;quit;
