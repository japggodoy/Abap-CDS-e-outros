class ZJYPMCL_006 definition
  public
  inheriting from ZJYPMCL_001
  final
  create public .

public section.

  methods APPROVE_HOUR
    importing
      !IV_APPROVE type STRING
    changing
      !CS_DATA type ZISRPMT_009 .

  methods VALIDATE
    redefinition .
protected section.
private section.
ENDCLASS.



CLASS ZJYPMCL_006 IMPLEMENTATION.


  method APPROVE_HOUR.

    "Só aprova ou reprova
    check iv_approve CA 'AR'.

    cs_data-aprovacao     = iv_approve.
    cs_data-aprovacao_em  = sy-datum.
    cs_data-aprovacao_por = sy-uname.

    modify zisrpmt_009 from cs_data.

  endmethod.


  METHOD validate.

    DATA(ls_ticket) = CORRESPONDING zjypmt_007( is_data ).

    " Não se pode cadastrar tickets com ID vazio.
    IF ls_ticket-id IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_id ).
    ENDIF.

    CHECK iv_is_delete IS INITIAL.

    IF ls_ticket-titulo IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_title ).
    ENDIF.

    IF ls_ticket-descricao IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_description ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
