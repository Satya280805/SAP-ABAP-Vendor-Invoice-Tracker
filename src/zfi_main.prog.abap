*&---------------------------------------------------------------------*
*& Include          ZFI_MAIN
*&---------------------------------------------------------------------*

IF sy-subrc = 0.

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
  gs_fieldcat-do_sum = 'X'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'waers'.
  gs_fieldcat-seltext_m = 'Currency'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'status'.
  gs_fieldcat-seltext_m = 'Status'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'overdue'.
  gs_fieldcat-seltext_m = 'Overdue'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_fieldcat.
  gs_fieldcat-fieldname = 'days_overdue'.
  gs_fieldcat-seltext_m = 'Days Past Overdue'.
  APPEND gs_fieldcat TO gt_fieldcat.

  CLEAR gs_event.
  gs_event-name = 'TOP_OF_PAGE'.
  gs_event-form = 'TOP_OF_PAGE'.
  APPEND gs_event TO gt_events.

  CLEAR gs_sort.
  gs_sort-spos = 1.
  gs_sort-fieldname = 'vendor_no'.
  gs_sort-up = 'X'.
  gs_sort-subtot = 'X'.
  APPEND gs_sort TO gt_sort.

  CLEAR gs_sort.
  gs_sort-spos = 2.
  gs_sort-fieldname = 'vendor_name'.
  APPEND gs_sort TO gt_sort.

  CLEAR gs_sort.
  gs_sort-spos = 3.
  gs_sort-fieldname = 'amount'.
  gs_sort-down = 'X'.
  APPEND gs_sort TO gt_sort.

  LOOP AT gt_alv INTO gs_alv.

*    IF gs_alv-waers = 'INR'.
    gv_total_inr = gv_total_inr + gs_alv-amount.

*    ELSEIF gs_alv-waers = 'USD'.
*      gv_total_usd = gv_total_usd + gs_alv-amount.
*
*    ENDIF.

*    WRITE: / gs_invoice-inv_no,
*            gs_invoice-vendor_no,
*            gs_invoice-vendor_name,
*            gs_invoice-amount,
*            gs_invoice-waers,
*            gs_invoice-status.

    IF gs_alv-due_date < sy-datum AND gs_alv-status = 'O'.

      gs_alv-overdue = 'YES'.
      gs_alv-days_overdue = sy-datum - gs_alv-due_date.

    ELSE.

      gs_alv-overdue = 'NO'.
      gs_alv-days_overdue = 0.

    ENDIF.


    MODIFY gt_alv FROM gs_alv  INDEX sy-tabix.

  ENDLOOP.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = sy-repid
*     i_callback_pf_status_set = 'pf_status'
      i_callback_user_command = 'USER_COMMAND'
*     I_CALLBACK_TOP_OF_PAGE  = ' '
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
*     IS_LAYOUT               =
      it_fieldcat             = gt_fieldcat
*     IT_EXCLUDING            =
*     IT_SPECIAL_GROUPS       =
      it_sort                 = gt_sort
*     IT_FILTER               =
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'A'
      is_variant              = gs_variant
      it_events               = gt_events
*     IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
*     O_PREVIOUS_SRAL_HANDLER =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    TABLES
      t_outtab                = gt_alv
    EXCEPTIONS
      program_error           = 1
      OTHERS                  = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.


ELSE.

  WRITE: / 'No invoice is found'.
ENDIF.

FORM user_command USING r_ucomm LIKE sy-ucomm
                        rs_selfield TYPE slis_selfield.

  IF r_ucomm = '&IC1'.

    READ TABLE gt_alv INTO gs_alv INDEX rs_selfield-tabindex.
    IF sy-subrc = 0.
*      MESSAGE |Invoice: { gs_alv-inv_no } Date: { gs_alv-posting_date } Due: { gs_alv-due_date } Amount: { gs_alv-amount }| TYPE 'I'.

      gv_inv_no       = gs_alv-inv_no.
      gv_posting_date = gs_alv-posting_date.
      gv_due_date     = gs_alv-due_date.
      gv_amount       = gs_alv-amount.
*      MESSAGE |{ gv_inv_no } / { gv_posting_date } / { gv_due_date } / { gv_amount }| TYPE 'I'.
      CALL SCREEN 0100.
    ENDIF.

  ENDIF.
ENDFORM.
