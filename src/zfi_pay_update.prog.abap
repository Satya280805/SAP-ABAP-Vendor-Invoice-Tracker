REPORT zfi_pay_update.

TYPE-POOLS : slis.

TYPES: BEGIN OF ty_alv,
         inv_no       TYPE zfi_invoice-inv_no,
         vendor_no    TYPE zfi_invoice-vendor_no,
         vendor_name  TYPE zfi_invoice-vendor_name,
         posting_date TYPE zfi_invoice-posting_date,
         due_date     TYPE zfi_invoice-due_date,
         amount       TYPE zfi_invoice-amount,
         waers        TYPE zfi_invoice-waers,
         status       TYPE zfi_invoice-status,
       END OF ty_alv.

PARAMETERS : p_invno TYPE zfi_invoice-inv_no.

DATA : gs_invoice  TYPE zfi_invoice,
       gt_alv      TYPE TABLE OF ty_alv,
       gt_fieldcat TYPE slis_t_fieldcat_alv,
       gs_fieldcat TYPE slis_fieldcat_alv.

SELECT SINGLE * FROM zfi_invoice INTO gs_invoice WHERE inv_no = p_invno.

IF sy-subrc = 0.
  MESSAGE 'Invoice found Sucessfully.' TYPE 'S'.
  IF gs_invoice-status = 'P'.
    MESSAGE 'Invoice is already Paid' TYPE 'E'.
  ELSE.
    MESSAGE 'Invoice is Open' TYPE 'S'.
    UPDATE zfi_invoice
    SET status = 'P'
    WHERE inv_no = p_invno.

    IF sy-subrc = 0.
      COMMIT WORK.
      MESSAGE 'Invoice updated Sucessfully.' TYPE 'S'.
    ELSE.
      MESSAGE 'Invoice update Failed.' TYPE 'E'.
    ENDIF.
  ENDIF.
ELSE.
  MESSAGE 'Invoice not Found.' TYPE 'E'.
ENDIF.

CLEAR gt_alv.
SELECT inv_no vendor_no vendor_name posting_date due_date amount waers status FROM zfi_invoice INTO CORRESPONDING FIELDS OF TABLE gt_alv WHERE inv_no = p_invno.

CLEAR gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'inv_no'.
gs_fieldcat-seltext_m = 'Invoice Number'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'vendor_no'.
gs_fieldcat-seltext_m = 'Vendor Number'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'vendor_name'.
gs_fieldcat-seltext_m = 'Vendor Name'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'posting_date'.
gs_fieldcat-seltext_m = 'Posting Date'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'due_date'.
gs_fieldcat-seltext_m = 'Due Date'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'amount'.
gs_fieldcat-seltext_m = 'Amount'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'waers'.
gs_fieldcat-seltext_m = 'Currency'.
APPEND gs_fieldcat TO gt_fieldcat.

CLEAR gs_fieldcat.
gs_fieldcat-fieldname = 'status'.
gs_fieldcat-seltext_m = 'Status'.
APPEND gs_fieldcat TO gt_fieldcat.

CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
  EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
*   I_CALLBACK_PROGRAM                = ' '
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
*   I_STRUCTURE_NAME                  =
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
*   IS_LAYOUT   =
    it_fieldcat = gt_fieldcat
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT     =
*   IT_FILTER   =
*   IS_SEL_HIDE =
*   I_DEFAULT   = 'X'
*   I_SAVE      = ' '
*   IS_VARIANT  =
*   IT_EVENTS   =
*   IT_EVENT_EXIT                     =
*   IS_PRINT    =
*   IS_REPREP_ID                      =
*   I_SCREEN_START_COLUMN             = 0
*   I_SCREEN_START_LINE               = 0
*   I_SCREEN_END_COLUMN               = 0
*   I_SCREEN_END_LINE                 = 0
*   I_HTML_HEIGHT_TOP                 = 0
*   I_HTML_HEIGHT_END                 = 0
*   IT_ALV_GRAPHICS                   =
*   IT_HYPERLINK                      =
*   IT_ADD_FIELDCAT                   =
*   IT_EXCEPT_QINFO                   =
*   IR_SALV_FULLSCREEN_ADAPTER        =
*   O_PREVIOUS_SRAL_HANDLER           =
*   IMPORTING
*   E_EXIT_CAUSED_BY_CALLER           =
*   ES_EXIT_CAUSED_BY_USER            =
  TABLES
    t_outtab    = gt_alv
*   EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS      = 2
  .
