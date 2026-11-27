*&---------------------------------------------------------------------*
*& Report ZJYPMC_001
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zdlpmc_001.

" Ajustar a tabela 009 Horas, mudar elemento para int4
" Ajustar a tabela 007 Ticket, adicionar coluna HOURS_EXPECTED int4

" Equipe          - ZJYPMT_004
" Equipes Perfil  - ZJYPMT_005

" Projeto         - ZJYPMT_003

" Tickets         - ZJYPMT_007

" Horas           - ZJYPMT_009

SELECTION-SCREEN: BEGIN OF BLOCK b0 WITH FRAME TITLE TEXT-001.
  PARAMETERS: cb_clear AS CHECKBOX.
SELECTION-SCREEN: END OF BLOCK b0.

SELECTION-SCREEN: BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-002.
  PARAMETERS: cb_gener AS CHECKBOX.
SELECTION-SCREEN: END OF BLOCK b1.

CLASS lcl_main DEFINITION.
  PUBLIC SECTION.

    TYPES: tyt_ids TYPE TABLE OF zjypmel_005 WITH EMPTY KEY.

    METHODS: run,
      clear_tables,
      generate_data,
      generate_squads RETURNING VALUE(rv_squad_id) TYPE zjypmel_005,
      generate_project IMPORTING iv_squad_id          TYPE zjypmel_005
                       RETURNING VALUE(rv_project_id) TYPE zjypmel_005,
      generate_tickets IMPORTING iv_project_id     TYPE zjypmel_005
                       RETURNING VALUE(rt_tickets) TYPE tyt_ids,
      generate_hours   IMPORTING it_tickets_id TYPE tyt_ids
      .

ENDCLASS.

CLASS lcl_main IMPLEMENTATION.

  METHOD run.

    clear_tables( ).
    generate_data( ).

  ENDMETHOD.

  METHOD clear_tables.

    CHECK cb_clear EQ abap_true.

    DELETE FROM zjypmt_003. " Projeto
    DELETE FROM zjypmt_004. " Equipe
    DELETE FROM zjypmt_005. " Equipe Perfil
    DELETE FROM zjypmt_007. " Ticket
    DELETE FROM zjypmt_009. " Hora

    COMMIT WORK AND WAIT.

  ENDMETHOD.

  METHOD generate_data.

    CHECK cb_gener EQ abap_true.

    DATA(lv_squad_id)   = generate_squads( ).
    DATA(lv_project_id) = generate_project( lv_squad_id ).
    DATA(lt_tickets)    = generate_tickets( lv_project_id ).
    generate_hours( lt_tickets ).

  ENDMETHOD.

  METHOD generate_squads.

    DATA(lo_squad) = NEW zjypmcl_004( 'ZJYPMT_004' ).

    " Criar Equipe
    DATA(ls_squad_1) = VALUE zjypmt_004( descricao = 'Equipe Carga Dados 1' ).
    DATA(ls_return_squad_1) = lo_squad->create( CHANGING cs_data = ls_squad_1 ).

    rv_squad_id = ls_return_squad_1-message_v1.


    " Adicionar Consultores
    DATA(ls_squad_profile_1) = VALUE zjypmt_005(  equipe      = rv_squad_id
                                                  usuario     = 'CONSULTANT'
                                                  perfil      = '2'
                                                  criado_por  = sy-uname
                                                  criado_em   = sy-datum ).
    MODIFY zjypmt_005 FROM ls_squad_profile_1.

    " Adicionar Admin
    DATA(ls_squad_profile_2) = VALUE zjypmt_005(  equipe      = rv_squad_id
                                                  usuario     = 'ADMIN'
                                                  perfil      = '1'
                                                  criado_por  = sy-uname
                                                  criado_em   = sy-datum ).
    MODIFY zjypmt_005 FROM ls_squad_profile_2.

  ENDMETHOD.

  METHOD generate_project.

    DATA(lo_project) = NEW zjypmcl_002( 'ZJYPMT_003' ).

    DATA(ls_project_1) = VALUE zjypmt_003( titulo       = 'Projeto Carga'
                                         descricao    = 'Testando Carga'
                                         modulo       = 'FI'
                                         setor        = '4'
                                         equipe       = iv_squad_id
                                         responsavel  = sy-uname
                                         data_inicio  = sy-datum
                                         data_fim     = sy-datum + 10 ).
    DATA(ls_return) = lo_project->create( CHANGING cs_data = ls_project_1 ).
    rv_project_id = ls_return-message_v1.

  ENDMETHOD.

  METHOD generate_tickets.

    DATA(lo_ticket) = NEW zjypmcl_006( 'ZJYPMT_007' ).

    " Ticket 1
    DATA(ls_ticket_1) = VALUE zjypmt_007( titulo          = 'Task Carga Dados 1'
                                          descricao       = 'Ticket 1'
                                          projeto         = iv_project_id
                                          responsavel     = sy-uname
                                          hours_expected  = '20'
                                          status          = '1' ).
    DATA(ls_return) = lo_ticket->create( CHANGING cs_data = ls_ticket_1 ).
    APPEND ls_return-message_v1 TO rt_tickets.

    " Ticket 2
    DATA(ls_ticket_2) = VALUE zjypmt_007( titulo          = 'Task Carga Dados 2'
                                          descricao       = 'Ticket 2'
                                          projeto         = iv_project_id
                                          responsavel     = sy-uname
                                          hours_expected  = '30'
                                          status          = '1' ).
    DATA(ls_return_2) = lo_ticket->create( CHANGING cs_data = ls_ticket_2 ).
    APPEND ls_return_2-message_v1 TO rt_tickets.

  ENDMETHOD.

  METHOD generate_hours.

    DATA(lo_hour) = NEW zjypmcl_007( 'ZJYPMT_009' ).

    DATA(lv_hour_1) = VALUE zjypmt_009( ticket    = it_tickets_id[ 1 ]
                                        usuario   = 'CONSULTANT'
                                        horas     = '1'
                                        descricao = 'Horas Apontadas 1' ).
    DATA(ls_return_1) = lo_hour->create( CHANGING cs_data = lv_hour_1 ).
    lo_hour->approve_hour( EXPORTING iv_approve = 'A' CHANGING cs_data = lv_hour_1 ).

    DATA(lv_hour_2) = VALUE zjypmt_009( ticket    = it_tickets_id[ 1 ]
                                        usuario   = 'CONSULTANT'
                                        horas     = '5'
                                        descricao = 'Horas Apontadas 2' ).
    DATA(ls_return_2) = lo_hour->create( CHANGING cs_data = lv_hour_2 ).
    lo_hour->approve_hour( EXPORTING iv_approve = 'A' CHANGING cs_data = lv_hour_2 ).

    DATA(lv_hour_3) = VALUE zjypmt_009( ticket    = it_tickets_id[ 1 ]
                                        usuario   = 'CONSULTANT'
                                        horas     = '10'
                                        descricao = 'Horas Apontadas 3' ).
    DATA(ls_return_3) = lo_hour->create( CHANGING cs_data = lv_hour_3 ).
    lo_hour->approve_hour( EXPORTING iv_approve = 'R' CHANGING cs_data = lv_hour_3 ).

    DATA(lv_hour_4) = VALUE zjypmt_009( ticket    = it_tickets_id[ 2 ]
                                        usuario   = 'CONSULTANT'
                                        horas     = '2'
                                        descricao = 'Horas Apontadas 4' ).
    DATA(ls_return_4) = lo_hour->create( CHANGING cs_data = lv_hour_4 ).
    lo_hour->approve_hour( EXPORTING iv_approve = 'A' CHANGING cs_data = lv_hour_4 ).

    DATA(lv_hour_5) = VALUE zjypmt_009( ticket    = it_tickets_id[ 2 ]
                                        usuario   = 'CONSULTANT'
                                        horas     = '10'
                                        descricao = 'Horas Apontadas 5' ).
    DATA(ls_return_5) = lo_hour->create( CHANGING cs_data = lv_hour_5 ).

  ENDMETHOD.

ENDCLASS.


START-OF-SELECTION.
  DATA(lo_main) = NEW lcl_main( ).
  lo_main->run( ).
