* comment
" inline comment
REPORT z_example.

CONSTANTS: c_max TYPE i VALUE 100.

TYPES: BEGIN OF ty_user,
         id   TYPE i,
         name TYPE string,
       END OF ty_user.

CLASS lcl_user DEFINITION.
  PUBLIC SECTION.
    METHODS: greet IMPORTING iv_name TYPE string RETURNING VALUE(rv_text) TYPE string.
ENDCLASS.

CLASS lcl_user IMPLEMENTATION.
  METHOD greet.
    rv_text = |Hello { iv_name }!|.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA: lt_users TYPE STANDARD TABLE OF ty_user,
        ls_user  TYPE ty_user,
        lo_user  TYPE REF TO lcl_user.

  SELECT id name FROM zusers INTO TABLE lt_users WHERE id <= c_max.
  CREATE OBJECT lo_user.
  LOOP AT lt_users INTO ls_user.
    IF ls_user-name IS INITIAL.
      CONTINUE.
    ELSEIF ls_user-id > 10.
      WRITE: / 'Large', ls_user-id.
    ELSE.
      WRITE: / lo_user->greet( ls_user-name ).
    ENDIF.
  ENDLOOP.
