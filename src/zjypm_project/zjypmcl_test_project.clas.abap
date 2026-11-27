class ZJYPMCL_TEST_PROJECT definition
  public
  final
  create public
  for testing
  risk level harmless .

public section.

  data GO_PROJECT type ref to ZJYPMCL_002 .
protected section.
private section.

  methods SETUP .
  methods TEARDOWN .
  methods HAS_NO_TITLE
  for testing
    raising
      ZJYPMCL_003 .
  methods NAS_NO_DESCRIPTION
  for testing
    raising
      ZJYPMCL_003 .
  methods HAS_NO_SQUAD
  for testing
    raising
      ZJYPMCL_003 .
  methods HAS_NO_OWNER
  for testing
    raising
      ZJYPMCL_003 .
  methods FILLED
  for testing
    raising
      ZJYPMCL_003 .
  methods EDIT
  for testing
    raising
      ZJYPMCL_003 .
  methods DELETE
  for testing .
ENDCLASS.



CLASS ZJYPMCL_TEST_PROJECT IMPLEMENTATION.


  method FILLED.

    DATA(project) = VALUE zjypmt_003(
      titulo         = `Tem Título`
      descricao      = `Tem Descrição`
      modulo         = 'FI'
      setor          = '1'
      equipe         = '1'
      responsavel    = `RXGODOY`
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

    DATA(ls_result) = me->go_project->create(
      CHANGING is_data = project
    ).

    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'S' msg = ls_result-message ).

  endmethod.


  method HAS_NO_OWNER.

    DATA(project) = VALUE zjypmt_003(
      titulo         = `Tem Título`
      descricao      = `Tem Descrição`
      modulo         = 'FI'
      setor          = '1'
      equipe         = '1'
      responsavel    = ''
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

    DATA(ls_result) = me->go_project->create(
      CHANGING is_data = project
    ).

    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = ls_result-message ).
*    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = `Projeto sem Responsável` ).

  endmethod.


  method HAS_NO_SQUAD.

    DATA(project) = VALUE zjypmt_003(
      titulo         = `Tem Título`
      descricao      = `Tem Descrição`
      modulo         = `FI`
      setor          = '1'
      equipe         = ''
      responsavel    = `JGodoy`
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

    DATA(ls_result) = me->go_project->create(
      CHANGING is_data = project
    ).

    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = ls_result-message ).
*    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = `Projeto sem Equipe` ).

  endmethod.


  METHOD has_no_title.

    DATA(project) = VALUE zjypmt_003(
*      titulo         = ``
      descricao      = `Descrição`
      modulo         = `FI`
      setor          = '1'
      equipe         = '1'
      responsavel    = `JGodoy`
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

    DATA(ls_result) = me->go_project->create(
      CHANGING is_data = project
    ).

    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = ls_result-message ).
*    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = `Projeto sem Título` ).

  ENDMETHOD.


  method NAS_NO_DESCRIPTION.

    DATA(project) = VALUE zjypmt_003(
      titulo         = `Tem Título`
      descricao      = ''
      modulo         = `FI`
      setor          = '1'
      equipe         = '1'
      responsavel    = `JGodoy`
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

    DATA(ls_result) = me->go_project->create(
      CHANGING is_data = project
    ).

    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = ls_result-message ).
*    cl_abap_unit_assert=>assert_equals( act = ls_result-type exp = 'E' msg = `Projeto sem Descrição` ).

  endmethod.


  METHOD setup.

    me->go_project = NEW zjypmcl_002( 'ZJYPMT_003' ).

  ENDMETHOD.


  METHOD teardown.

    FREE: me->go_project.

  ENDMETHOD.


  method DELETE.
* Declarar um Sucesso
    DATA(project) = VALUE zjypmt_003(
      titulo         = `Tem Título`
      descricao      = `Tem Descrição`
      modulo         = 'FI'
      setor          = '1'
      equipe         = '1'
      responsavel    = `RXGODOY`
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

* Criar um Projeto
    DATA(ls_result_create) = me->go_project->create(
      CHANGING
        is_data = project
    ).

* Modificar Projeto
    project-id        = ls_result_create-message_v1.
    project-descricao = `Deleted`.

    DATA(ls_result_delete) = me->go_project->delete( project ).

    cl_abap_unit_assert=>assert_equals( act = ls_result_delete-type exp = 'S' msg = ls_result_delete-message ).

  endmethod.


  METHOD edit.

* Declarar um Sucesso
    DATA(project) = VALUE zjypmt_003(
      titulo         = `Tem Título`
      descricao      = `Tem Descrição`
      modulo         = 'FI'
      setor          = '1'
      equipe         = '1'
      responsavel    = `RXGODOY`
      data_inicio    = `20261103`
      data_fim       = `20261231`
      data_fim_real  = ' '
    ).

* Criar um Projeto
    DATA(ls_result_create) = me->go_project->create(
      CHANGING
        is_data = project
    ).

* Modificar Projeto
    project-id        = ls_result_create-message_v1.
    project-descricao = `Modified`.

    DATA(ls_result_update) = me->go_project->update(
      CHANGING
        is_data = project
).

    cl_abap_unit_assert=>assert_equals( act = ls_result_update-type exp = 'S' msg = ls_result_update-message ).


  ENDMETHOD.
ENDCLASS.
