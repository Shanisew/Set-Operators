/* cap input rows for the captured run */
options obs=100;

/* mock Orion tables standing in for the course's SAS Data library */
libname orion ".";
data orion.customer;
  input customer_id 1 customer_name $ 3-20;
  datalines;
1 Alice Ames
2 Bob Brandt
3 Carla Cruz
4 Dev Dutta
5 Erin Estes
;
run;
data orion.order_fact;
  input customer_id employee_id order_date :date9.;
  format order_date date9.;
  datalines;
1 101 05JAN2007
1 101 15FEB2007
2 102 20MAR2007
3 103 11JUL2006
3 101 02AUG2006
5 999 14APR2007
;
run;
data orion.employee_organization;
  input employee_id;
  datalines;
101
102
103
104
105
;
run;
data orion.employee_donations;
  input employee_id amount;
  datalines;
101 50
101 25
104 10
;
run;
data orion.sales;
  input employee_id gender $ salary job_title $ 13-40;
  datalines;
101 F 40000 Sales Rep. II
102 M 35000 Sales Rep. I
103 F 52000 Sales Rep. III
104 M 61000 Sales Manager
105 M 33000 Sales Rep. I
;
run;
data orion.employee_addresses;
  input employee_id 1-3 employee_name $ 5-20;
  datalines;
101 Ann Archer
102 Ben Burke
103 Cy Cole
104 Di Dunn
105 Ed Ellis
;
run;
data orion.qtr1_2007;
  input order_id customer_id total_retail_price;
  datalines;
1 1 100
2 2 250
;
run;
data orion.qtr2_2007;
  input order_id customer_id total_retail_price;
  datalines;
3 3 75
4 5 310
;
run;
