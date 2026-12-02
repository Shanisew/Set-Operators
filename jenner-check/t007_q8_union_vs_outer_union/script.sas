/*Question 8 Part a  */

proc sql;

select *

from orion.Qtr1_2007

union 

Select * 

from orion.Qtr2_2007

;quit; 


/*Question 8 Part B  */

proc sql;

select *

from orion.Qtr1_2007

Outer Union

Select * 

from orion.Qtr2_2007

;quit;
