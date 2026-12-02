/*Question 4 */

proc sql;

	select 
		employee_id,
		employee_name
		
	from
		orion.employee_addresses
	
where employee_id  In
	
	( select employee_Id
	
	from orion.sales
	
	except all 
	 
	 select employee_Id
	 
	 from orion.order_fact 
	 where year(order_date)=2007 )

;
quit;
