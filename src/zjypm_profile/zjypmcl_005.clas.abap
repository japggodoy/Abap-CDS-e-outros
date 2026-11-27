class ZJYPMCL_005 definition
  public
  inheriting from ZJYPMCL_001
  final
  create public .

public section.

  methods VALIDATE
    redefinition .
protected section.
private section.
ENDCLASS.



CLASS ZJYPMCL_005 IMPLEMENTATION.


  method VALIDATE.

    DATA(ls_perfil) = CORRESPONDING zjypmt_006( is_data ).

    " Não se pode cadastrar projetos com ID vazio.
    IF ls_perfil-id IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_id ).
    ENDIF.

    CHECK iv_is_delete is initial.

    IF ls_perfil-descricao IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_description ).
    ENDIF.

  endmethod.
ENDCLASS.
