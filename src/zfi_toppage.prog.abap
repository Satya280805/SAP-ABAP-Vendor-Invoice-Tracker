*&---------------------------------------------------------------------*
*& Include          ZFI_TOPPAGE
*&---------------------------------------------------------------------*


FORM top_of_page.
  REFRESH gt_listheader.

  CLEAR gs_listheader.
  gs_listheader-typ = 'H'.
  gs_listheader-info = 'Vendor Invoice Tracker'.
  APPEND gs_listheader TO gt_listheader.

*  CLEAR gs_listheader.
*  gs_listheader-typ = 'S'.
*  gs_listheader-key = 'Total Amount:'.
*  gs_listheader-info = gv_total_inr.
*  APPEND gs_listheader TO gt_listheader.

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = gt_listheader
*     I_LOGO             =
*     I_END_OF_LIST_GRID =
*     I_ALV_FORM         =
    .
ENDFORM.
