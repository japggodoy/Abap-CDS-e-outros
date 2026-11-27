*----------------------------------------------------------------------*
***INCLUDE LZJYPMT_001F01.
*----------------------------------------------------------------------*
FORM create_register.

  GET TIME STAMP FIELD DATA(lv_timestamp).

  zjypmt_001-criado_em = lv_timestamp.
  zjypmt_001-criado_por = sy-uname.

ENDFORM.

FORM modify_register.

  CHECK zjypmt_001-criado_por IS NOT INITIAL.

  GET TIME STAMP FIELD DATA(lv_timestamp).

  zjypmt_001-modificado_em = lv_timestamp.
  zjypmt_001-modificado_por = sy-uname.


ENDFORM.
