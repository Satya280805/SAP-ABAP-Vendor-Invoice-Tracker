*&---------------------------------------------------------------------*
*& Report ZFI_VENDOR_SUMMARY
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zfi_vendor_summary.

TYPES : BEGIN OF ty_summary,
          vendor_no      TYPE zfi_invoice-vendor_no,
          vendor_name    TYPE zfi_invoice-vendor_name,
          total_invoices TYPE i,
          total_amount   TYPE zfi_invoice-amount,
          paid_amount    TYPE zfi_invoice-amount,
          outstanding    TYPE zfi_invoice-amount,
          overdue_amount TYPE zfi_invoice-amount,
        END OF ty_summary.

DATA: gt_summary  TYPE TABLE OF ty_summary,
      gs_summary  TYPE ty_summary,
      gt_invoice  TYPE TABLE OF zfi_invoice,
      gs_invoice  TYPE zfi_invoice,
      gt_fieldcat TYPE slis_t_fieldcat_alv,
      gs_fieldcat TYPE slis_fieldcat_alv,
      gs_layout   TYPE slis_layout_alv.

FIELD-SYMBOLS <fs_invoice> TYPE zfi_invoice.

START-OF-SELECTION.

  SELECT * FROM zfi_invoice INTO TABLE gt_invoice.

  LOOP AT gt_invoice ASSIGNING <fs_invoice>.

    CLEAR gs_summary.

    READ TABLE gt_summary INTO gs_summary
      WITH KEY vendor_no = <fs_invoice>-vendor_no.

    IF sy-subrc <> 0.

      CLEAR gs_summary.

      gs_summary-vendor_no = <fs_invoice>-vendor_no.
      gs_summary-vendor_name = <fs_invoice>-vendor_name.

      APPEND gs_summary TO gt_summary.

      READ TABLE gt_summary INTO gs_summary
        WITH KEY vendor_no = <fs_invoice>-vendor_no.

    ENDIF.

    gs_summary-total_invoices = gs_summary-total_invoices + 1.

    gs_summary-total_amount =
      gs_summary-total_amount + <fs_invoice>-amount.

    IF <fs_invoice>-status = 'P'.

      gs_summary-paid_amount =
        gs_summary-paid_amount + <fs_invoice>-amount.

    ELSEIF <fs_invoice>-status = 'O'.

      gs_summary-outstanding =
        gs_summary-outstanding + <fs_invoice>-amount.

      IF <fs_invoice>-due_date < sy-datum.

        gs_summary-overdue_amount =
          gs_summary-overdue_amount + <fs_invoice>-amount.

      ENDIF.

    ENDIF.

    MODIFY gt_summary FROM gs_summary
      TRANSPORTING total_invoices
                   total_amount
                   paid_amount
                   outstanding
                   overdue_amount
      WHERE vendor_no = <fs_invoice>-vendor_no.

  ENDLOOP.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'VENDOR_NO'.
  gs_fieldcat-seltext_m = 'Vendor Number'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'VENDOR_NAME'.
  gs_fieldcat-seltext_m = 'Vendor Name'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'TOTAL_INVOICES'.
  gs_fieldcat-seltext_m = 'Total Invoices'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'TOTAL_AMOUNT'.
  gs_fieldcat-seltext_m = 'Total Amount'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'PAID_AMOUNT'.
  gs_fieldcat-seltext_m = 'Paid Amount'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'OUTSTANDING'.
  gs_fieldcat-seltext_m = 'Outstanding'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'OVERDUE_AMOUNT'.
  gs_fieldcat-seltext_m = 'Overdue Amount'.
  APPEND gs_fieldcat TO gt_fieldcat.

  IF sy-subrc <> 0.
    MESSAGE 'No invoice records found' TYPE 'E'.
    RETURN.
  ENDIF.

  gs_layout-zebra = 'X'.
  gs_layout-colwidth_optimize = 'X'.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
*     I_INTERFACE_CHECK                 = ' '
*     I_BYPASSING_BUFFER                = ' '
*     I_BUFFER_ACTIVE                   = ' '
*     I_CALLBACK_PROGRAM                = ' '
*     I_CALLBACK_PF_STATUS_SET          = ' '
*     I_CALLBACK_USER_COMMAND           = ' '
*     I_CALLBACK_TOP_OF_PAGE            = ' '
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME                  =
*     I_BACKGROUND_ID                   = ' '
*     I_GRID_TITLE  =
*     I_GRID_SETTINGS                   =
      is_layout     = gs_layout
      it_fieldcat   = gt_fieldcat
*     IT_EXCLUDING  =
*     IT_SPECIAL_GROUPS                 =
*     IT_SORT       =
*     IT_FILTER     =
*     IS_SEL_HIDE   =
*     I_DEFAULT     = 'X'
*     I_SAVE        = ' '
*     IS_VARIANT    =
*     IT_EVENTS     =
*     IT_EVENT_EXIT =
*     IS_PRINT      =
*     IS_REPREP_ID  =
*     I_SCREEN_START_COLUMN             = 0
*     I_SCREEN_START_LINE               = 0
*     I_SCREEN_END_COLUMN               = 0
*     I_SCREEN_END_LINE                 = 0
*     I_HTML_HEIGHT_TOP                 = 0
*     I_HTML_HEIGHT_END                 = 0
*     IT_ALV_GRAPHICS                   =
*     IT_HYPERLINK  =
*     IT_ADD_FIELDCAT                   =
*     IT_EXCEPT_QINFO                   =
*     IR_SALV_FULLSCREEN_ADAPTER        =
*     O_PREVIOUS_SRAL_HANDLER           =
*   IMPORTING
*     E_EXIT_CAUSED_BY_CALLER           =
*     ES_EXIT_CAUSED_BY_USER            =
    TABLES
      t_outtab      = gt_summary
    EXCEPTIONS
      program_error = 1
      OTHERS        = 2.
  IF sy-subrc <> 0.
    MESSAGE 'Error displaying the Vendor Summary' TYPE 'I'.
  ENDIF.
