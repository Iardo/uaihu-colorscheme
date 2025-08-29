-- comment
CREATE OR REPLACE PACKAGE BODY pkg_orders AS
  C_MAX_ITEMS CONSTANT PLS_INTEGER := 100;

  CURSOR cur_items (p_order_id NUMBER) IS
    SELECT item_id, price FROM order_items WHERE order_id = p_order_id;

  PROCEDURE close_order (p_order_id IN NUMBER, p_total OUT NUMBER) IS
    v_count PLS_INTEGER := 0;
    e_too_many EXCEPTION;
  BEGIN
    p_total := 0;
    FOR rec IN cur_items(p_order_id) LOOP
      v_count := v_count + 1;
      p_total := p_total + rec.price;
    END LOOP;

    IF v_count > C_MAX_ITEMS THEN
      RAISE e_too_many;
    END IF;

    UPDATE orders SET status = 'CLOSED', closed_at = SYSDATE WHERE id = p_order_id;
    DBMS_OUTPUT.PUT_LINE('Total: ' || TO_CHAR(p_total, '999G999D99'));
  EXCEPTION
    WHEN e_too_many THEN
      ROLLBACK;
    WHEN OTHERS THEN
      RAISE_APPLICATION_ERROR(-20001, SQLERRM);
  END close_order;
END pkg_orders;
/
