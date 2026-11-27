*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZJYPMVW_001.....................................*
TABLES: ZJYPMVW_001, *ZJYPMVW_001. "view work areas
CONTROLS: TCTRL_ZJYPMVW_001
TYPE TABLEVIEW USING SCREEN '0001'.
DATA: BEGIN OF STATUS_ZJYPMVW_001. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZJYPMVW_001.
* Table for entries selected to show on screen
DATA: BEGIN OF ZJYPMVW_001_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZJYPMVW_001.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZJYPMVW_001_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZJYPMVW_001_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZJYPMVW_001.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZJYPMVW_001_TOTAL.

*.........table declarations:.................................*
TABLES: ZJYPMT_004                     .
