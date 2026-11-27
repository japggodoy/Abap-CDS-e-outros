class ZJYPMCL_001 definition
  public
  abstract
  create public .

public section.

  data AV_TABLE type STRING .

  methods CONSTRUCTOR
    importing
      !IV_TABLE type STRING .
  methods READ
    exporting
      !ET_DATA type ANY TABLE .
  methods CREATE
    changing
      !CS_DATA type ANY
    returning
      value(RS_RESULT) type BAPIRET2
    raising
      ZJYPMCL_003 .
  methods UPDATE
    changing
      !IS_DATA type ANY
    returning
      value(RS_RESULT) type BAPIRET2
    raising
      ZJYPMCL_003 .
  methods VALIDATE
    importing
      !IS_DATA type ANY
      !IV_IS_DELETE type XFELD optional
    raising
      ZJYPMCL_003 .
  methods DELETE
    importing
      !IS_DATA type ANY
    returning
      value(RS_RESULT) type BAPIRET2
    raising
      ZJYPMCL_003 .
protected section.
private section.
ENDCLASS.



CLASS ZJYPMCL_001 IMPLEMENTATION.


  method CONSTRUCTOR.

    me->av_table = iv_table.

  endmethod.


  METHOD create.

    GET TIME STAMP FIELD DATA(lv_timestamp).

    "preenchendo CRIADO_POR
    ASSIGN COMPONENT `CRIADO_POR` OF STRUCTURE cs_data TO FIELD-SYMBOL(<fs_criado_por>).
    IF <fs_criado_por> IS ASSIGNED.
      <fs_criado_por> = sy-uname.
    ENDIF.

    "preenchendo CRIADO_EM
    ASSIGN COMPONENT `CRIADO_EM` OF STRUCTURE cs_data TO FIELD-SYMBOL(<fs_criado_em>).
    IF <fs_criado_em> IS ASSIGNED.
      <fs_criado_em> = lv_timestamp.
    ENDIF.

    "preenchendo ID Projeto
    ASSIGN COMPONENT `ID` OF STRUCTURE cs_data TO FIELD-SYMBOL(<fs_id>).
    IF <fs_id> IS ASSIGNED.
      <fs_id> = cl_system_uuid=>create_uuid_c32_static( ).
    ENDIF.

*    BREAK-POINT.

    TRY .
        me->validate( cs_data ).
      CATCH zjypmcl_003 INTO DATA(excep).
        "Erro disparado
        DATA(lv_msg) = excep->get_text( ).

        rs_result = VALUE bapiret2(
          type = 'E'
          message = lv_msg
        ).

        RETURN.

    ENDTRY.

* Criar registro

    MODIFY (av_table) FROM cs_data.

    rs_result = VALUE bapiret2(
      type       = 'S'
      message    = `Criado com Sucesso!`
      message_v1 = <fs_id>
    ).

  ENDMETHOD.


  method READ.

    select * from (av_table)
      into table et_data.

  endmethod.


  METHOD update.

    GET TIME STAMP FIELD DATA(lv_timestamp).

    "preenchendo MODIFICADO_POR
    ASSIGN COMPONENT `MODIFICADO_POR` OF STRUCTURE is_data TO FIELD-SYMBOL(<fs_modificado_por>).
    IF <fs_modificado_por> IS ASSIGNED.
      <fs_modificado_por> = sy-uname.
    ENDIF.

    "preenchendo MODIFICADO_EM
    ASSIGN COMPONENT `MODIFICADO_EM` OF STRUCTURE is_data TO FIELD-SYMBOL(<fs_modificado_em>).
    IF <fs_modificado_em> IS ASSIGNED.
      <fs_modificado_em> = lv_timestamp.
    ENDIF.

    "buscando referência ID
    ASSIGN COMPONENT `ID` OF STRUCTURE is_data TO FIELD-SYMBOL(<fs_modificado_id>).

    TRY .
        me->validate( is_data ).
      CATCH zjypmcl_003 INTO DATA(excep).
        "Erro disparado
        DATA(lv_msg) = excep->get_text( ).

        rs_result = VALUE bapiret2(
          type = 'E'
          message = lv_msg
        ).

        RETURN.
    ENDTRY.

* Modificar registro

    MODIFY (av_table) FROM is_data.

    rs_result = VALUE bapiret2(
      type       = 'S'
      message    = `Modificado com Sucesso!`
      message_v1 = <fs_modificado_id>
    ).


  ENDMETHOD.


  METHOD validate.
  ENDMETHOD.


  METHOD delete.

    "buscando referência ID
    ASSIGN COMPONENT `ID` OF STRUCTURE is_data TO FIELD-SYMBOL(<fs_delete_id>).

    TRY .
        me->validate( is_data = is_data iv_is_delete = abap_true ).
      CATCH zjypmcl_003 INTO DATA(excep).
        "Erro disparado
        DATA(lv_msg) = excep->get_text( ).

        rs_result = VALUE bapiret2(
          type = 'E'
          message = lv_msg
        ).

        RETURN.
    ENDTRY.

* Modificar registro

    DELETE (me->av_table) FROM is_data.

    rs_result = VALUE bapiret2(
      type       = 'S'
      message    = `Deletado com Sucesso!`
      message_v1 = <fs_delete_id>
    ).

  ENDMETHOD.
ENDCLASS.
