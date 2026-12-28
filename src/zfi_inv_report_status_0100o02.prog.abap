*----------------------------------------------------------------------*
***INCLUDE ZFI_INV_REPORT_STATUS_0100O02.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
*  SET PF-STATUS 'STANDARD'.
gv_inv_no       = gs_alv-inv_no.
gv_posting_date = gs_alv-posting_date.
gv_due_date     = gs_alv-due_date.
gv_amount       = gs_alv-amount.
* SET TITLEBAR 'xxx'.

IF gs_alv-status = 'O'.
  gv_status_text = 'Open'.
ELSE.
  gv_status_text = 'Paid'.
ENDIF.

ENDMODULE.
