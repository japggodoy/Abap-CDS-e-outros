*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZJYPMT_001......................................*
DATA:  BEGIN OF STATUS_ZJYPMT_001                    .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZJYPMT_001                    .
CONTROLS: TCTRL_ZJYPMT_001
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZJYPMT_001                    .
TABLES: ZJYPMT_001                     .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
