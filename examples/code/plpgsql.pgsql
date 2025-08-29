-- comment
CREATE OR REPLACE FUNCTION raise_salary(employee_id INT, percent NUMERIC DEFAULT 5.5)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $body$
DECLARE
  current_salary NUMERIC;
  MAX_RAISE CONSTANT NUMERIC := 20;
BEGIN
  SELECT salary INTO STRICT current_salary FROM employees WHERE id = employee_id;

  IF percent > MAX_RAISE THEN
    RAISE EXCEPTION 'Raise % is too high', percent USING ERRCODE = 'P0001';
  ELSIF percent <= 0 THEN
    RETURN current_salary;
  END IF;

  FOR row IN SELECT * FROM employees WHERE dept = 'IT' LOOP
    RAISE NOTICE 'Employee: %', row.name;
  END LOOP;

  UPDATE employees SET salary = salary * (1 + percent / 100) WHERE id = employee_id;
  RETURN current_salary * (1 + percent / 100);
EXCEPTION
  WHEN no_data_found THEN RETURN NULL;
END;
$body$;
