*&---------------------------------------------------------------------*
*& Report zjypmrp_005
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zjypmrp_005.

TABLES: zjypmt_003.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
  SELECT-OPTIONS s_proj FOR zjypmt_003-id.
SELECTION-SCREEN END OF BLOCK b1.

CLASS lcl_main DEFINITION.

  PUBLIC SECTION.

    DATA: lo_ida TYPE REF TO if_salv_gui_table_ida.

    CLASS-METHODS create RETURNING VALUE(r_result) TYPE REF TO lcl_main.

    METHODS: run,
      set_fieldcat.

ENDCLASS.

CLASS lcl_main IMPLEMENTATION.

  METHOD create.
    CREATE OBJECT r_result.
  ENDMETHOD.

  METHOD run.
    " Criar o IDA
    lo_ida = cl_salv_gui_table_ida=>create_for_cds_view( 'ZI_PROGRESSO_PROJETO1' ).

    set_fieldcat( ).

    " Colocar em FullScreen e Exibe
    lo_ida->fullscreen( )->display( ).
  ENDMETHOD.

  METHOD set_fieldcat.

    DATA(lt_field_names) = VALUE if_salv_gui_types_ida=>yts_field_name(
      ( CONV string( 'ID' ) )
      ( CONV string( 'TITULO' ) )
      ( CONV string( 'TOTALHORASAPONTADAS' ) )
      ( CONV string( 'TOTALHORAS' ) )
      ( CONV string( 'PROGRESSO' ) )
  ).

    lo_ida->field_catalog(  )->set_available_fields( lt_field_names ).

  ENDMETHOD.

ENDCLASS.

" Evento Abap

START-OF-SELECTION.
  lcl_main=>create( )->run( ).
