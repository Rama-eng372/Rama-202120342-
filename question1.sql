--Q1/1
DECLARE
   today     DATE := SYSDATE;
   tomorrow  today%TYPE;
BEGIN
   DBMS_OUTPUT.PUT_LINE('Hello World');
END;


--Q1/2
DECLARE
   today     DATE := SYSDATE;
   tomorrow  today%TYPE;
BEGIN
   tomorrow := today + 1;

   DBMS_OUTPUT.PUT_LINE('Today is: ' || today);
   DBMS_OUTPUT.PUT_LINE('Tomorrow is: ' || tomorrow);
END;

--Q1/3
DECLARE
   my_date    DATE := SYSDATE;
   v_last_day DATE;
BEGIN
   v_last_day := LAST_DAY(my_date);

   DBMS_OUTPUT.PUT_LINE(
      TO_CHAR(my_date, 'Month dd, yyyy')
   );
   DBMS_OUTPUT.PUT_LINE(
      'Last day of month: ' || v_last_day
   );
END;

--Q1/4
DECLARE
   today_date   DATE := SYSDATE;
   future_date  DATE;
   months_diff  NUMBER;
BEGIN
   future_date := today_date + 45;
   months_diff := MONTHS_BETWEEN(future_date, today_date);

   DBMS_OUTPUT.PUT_LINE('Today: ' || today_date);
   DBMS_OUTPUT.PUT_LINE('After 45 days: ' || future_date);
   DBMS_OUTPUT.PUT_LINE('Months between: ' || months_diff);
END;


