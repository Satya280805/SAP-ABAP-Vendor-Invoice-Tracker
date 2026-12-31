*&---------------------------------------------------------------------*
*& Report ZFI_INV_PRINT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zfi_inv_print.

PARAMETERS : p_inv_no TYPE zfi_invoice-inv_no.

DATA : gs_invoice TYPE zfi_invoice,
       gs_control TYPE ssfctrlop,
       gv_amount  TYPE char20,
       gv_status  TYPE char10,
       gv_tax     TYPE char20,
       gv_total   TYPE char20,
       lv_tax     TYPE p LENGTH  8 DECIMALS 2,
       lv_total   TYPE p LENGTH 8 DECIMALS 2.

START-OF-SELECTION.

*  SELECT SINGLE * FROM zfi_invoice INTO gs_invoice WHERE inv_no = p_inv_no.

CALL FUNCTION 'ZFM_GET_INVOICE'
  EXPORTING
    iv_inv_no               = p_inv_no
 IMPORTING
   ES_INVOICE              = gs_invoice
 EXCEPTIONS
   INVOICE_NOT_FOUND       = 1
   OTHERS                  = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
  MESSAGE 'Invoice not found' TYPE 'I'.
  RETURN.
ENDIF.



  IF sy-subrc <> 0.
    MESSAGE 'Invoice not found' TYPE 'E'.

  ELSE.
    MESSAGE 'Invoice retrieved Successfully' TYPE 'S'.
    gv_amount = |{ gs_invoice-amount CURRENCY = gs_invoice-waers }|.
    CONDENSE gv_amount.

    lv_tax = gs_invoice-amount * 18 / 100.
    lv_total = gs_invoice-amount + lv_tax.

    gv_tax = lv_tax.
    gv_total = lv_total.

    IF gs_invoice-status = 'P'.
      gv_status = 'Paid'.
    ELSEIF gs_invoice-status = 'O'.
      gv_status = 'Open'.
    ENDIF.

  ENDIF.

  gs_control-no_dialog = 'X'.
  gs_control-preview = 'X'.

  CALL FUNCTION '/1BCDWB/SF00000043'
    EXPORTING
*     ARCHIVE_INDEX      =
*     ARCHIVE_INDEX_TAB  =
*     ARCHIVE_PARAMETERS =
      control_parameters = gs_control
*     MAIL_APPL_OBJ      =
*     MAIL_RECIPIENT     =
*     MAIL_SENDER        =
*     OUTPUT_OPTIONS     =
      user_settings      = space
      is_invoice         = gs_invoice
      iv_amount          = gv_amount
      iv_status          = gv_status
      iv_tax             = gv_tax
      iv_total           = gv_total
* IMPORTING
*     DOCUMENT_OUTPUT_INFO       =
*     JOB_OUTPUT_INFO    =
*     JOB_OUTPUT_OPTIONS =
    EXCEPTIONS
      formatting_error   = 1
      internal_error     = 2
      send_error         = 3
      user_canceled      = 4
      OTHERS             = 5.

  IF sy-subrc = 0.
    MESSAGE 'Invoice generated successfully.' TYPE 'S'.
    RETURN.
  ELSE.
    MESSAGE 'Error generating invoice.' TYPE 'E'.
  ENDIF.
