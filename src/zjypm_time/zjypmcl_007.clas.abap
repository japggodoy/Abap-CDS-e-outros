class ZJYPMCL_007 definition
  public
  inheriting from ZJYPMCL_001
  final
  create public .

public section.

  methods APPROVE_HOUR
    importing
      !IV_APPROVE type ZJYPMEL_012
    changing
      !CS_DATA type ZJYPMT_009
    returning
      value(RS_RESULT) type BAPIRET2 .

  methods VALIDATE
    redefinition .
protected section.
private section.
ENDCLASS.



CLASS ZJYPMCL_007 IMPLEMENTATION.


  method APPROVE_HOUR.

    "   Só aprova ou reprova (shift + F1 abre os parametros padroes)

    CHECK iv_approve CA 'AR'.

    "   Modifica o valor de entrada
    cs_data-aprovacao     = iv_approve.
    cs_data-aprovacao_em  = sy-datum.
    cs_data-aprovacao_por = sy-uname.

    MODIFY zjypmt_009 FROM cs_data.

  endmethod.


  METHOD validate.
*    can_execute = abap_true.

    DATA(ls_hour) = CORRESPONDING zjypmt_009( is_data ).

* Não pode cadastrar Projeto sem ID.
    IF ls_hour-id IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_id
                                       ).
    ENDIF.

    CHECK iv_is_delete IS INITIAL.

    IF ls_hour-descricao IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_description
                                       ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
