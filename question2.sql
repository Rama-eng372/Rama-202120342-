--Q2

CREATE TABLE countries (
   country_name VARCHAR2(50),
   median_age   NUMBER(6,2)
);

INSERT INTO countries VALUES ('Japan', 48.4);
INSERT INTO countries VALUES ('Jordan', 23.8);
INSERT INTO countries VALUES ('Germany', 45.7);

COMMIT;
DECLARE
   country_name countries.country_name%TYPE;
   median_age   countries.median_age%TYPE;
BEGIN
   SELECT country_name, median_age
   INTO country_name, median_age
   FROM countries
   WHERE country_name = 'Japan';

   DBMS_OUTPUT.PUT_LINE(
      'The median age in ' || country_name || ' is ' || median_age
   );
END;

DECLARE
   CURSOR c_country IS
      SELECT country_name, median_age
      FROM countries
      WHERE country_name = 'Japan';

   v_country_name countries.country_name%TYPE;
   v_median_age   countries.median_age%TYPE;
BEGIN
   OPEN c_country;
   FETCH c_country INTO v_country_name, v_median_age;

   DBMS_OUTPUT.PUT_LINE(
      'The median age in ' || v_country_name || ' is ' || v_median_age
   );

   CLOSE c_country;
END;
/
