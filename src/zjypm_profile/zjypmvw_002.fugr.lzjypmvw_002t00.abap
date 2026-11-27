*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZJYPMVW_002.....................................*
TABLES: ZJYPMVW_002, *ZJYPMVW_002. "view work areas
CONTROLS: TCTRL_ZJYPMVW_002
TYPE TABLEVIEW USING SCREEN '0001'.
DATA: BEGIN OF STATUS_ZJYPMVW_002. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZJYPMVW_002.
* Table for entries selected to show on screen
DATA: BEGIN OF ZJYPMVW_002_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZJYPMVW_002.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZJYPMVW_002_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZJYPMVW_002_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZJYPMVW_002.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZJYPMVW_002_TOTAL.

*.........table declarations:.................................*
TABLES: ZJYPMT_005                     .
