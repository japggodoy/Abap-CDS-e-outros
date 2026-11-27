class ZJYPMCL_002 definition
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



CLASS ZJYPMCL_002 IMPLEMENTATION.


  METHOD validate.

    DATA(ls_projeto) = CORRESPONDING zjypmt_003( is_data ).

*    BREAK-POINT.

    "Não pode Salvar Projeto sem ID
    IF ls_projeto-id IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_id
                                       ).
    ENDIF.

    "só valida o resto caso n seja seleção de dados
    CHECK iv_is_delete IS INITIAL.

    "Não pode Salvar Projeto sem TITULO
    IF ls_projeto-titulo IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_title
                                       ).
    ENDIF.

    "Não pode Salvar Projeto sem EQUIPE
    IF ls_projeto-equipe IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_squad
                                       ).
    ENDIF.

    "Não pode Salvar Projeto sem Responsável
    IF ls_projeto-responsavel IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_owner
                                       ).
    ENDIF.

    "Não pode Salvar Projeto sem Descrição
    IF ls_projeto-descricao IS INITIAL.
      RAISE EXCEPTION NEW zjypmcl_003( textid = zjypmcl_003=>has_no_description
                                       ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
