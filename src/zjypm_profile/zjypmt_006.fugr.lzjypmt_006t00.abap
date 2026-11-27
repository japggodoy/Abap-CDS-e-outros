*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZJYPMT_006......................................*
DATA:  BEGIN OF STATUS_ZJYPMT_006                    .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZJYPMT_006                    .
CONTROLS: TCTRL_ZJYPMT_006
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZJYPMT_006                    .
TABLES: ZJYPMT_006                     .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
