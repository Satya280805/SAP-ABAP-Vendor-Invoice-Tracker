*&---------------------------------------------------------------------*
*& Include          ZFI_DECLARE
*&---------------------------------------------------------------------*

TYPES: BEGIN OF ty_alv,
         inv_no       TYPE zfi_invoice-inv_no,
         vendor_no    TYPE zfi_invoice-vendor_no,
         vendor_name  TYPE zfi_invoice-vendor_name,
         posting_date TYPE zfi_invoice-posting_date,
         due_date     TYPE zfi_invoice-due_date,
         amount       TYPE zfi_invoice-amount,
         waers        TYPE zfi_invoice-waers,
         status       TYPE zfi_invoice-status,
         overdue      TYPE char3,
         days_overdue TYPE i,
       END OF ty_alv.

DATA: gv_vendor_no    TYPE zfi_invoice-vendor_no,
*      gt_invoice   TYPE TABLE OF zfi_invoice,
*      gs_invoice   TYPE zfi_invoice,
      gv_total_inr    TYPE p DECIMALS 2,
      gv_total_usd    TYPE p DECIMALS 2,
      gt_alv          TYPE TABLE OF ty_alv,
      gs_alv          TYPE ty_alv,
      gt_fieldcat     TYPE slis_t_fieldcat_alv,
      gs_fieldcat     TYPE slis_fieldcat_alv,
      gt_events       TYPE slis_t_event,
      gs_event        TYPE slis_alv_event,
      gt_listheader   TYPE slis_t_listheader,
      gs_listheader   TYPE slis_listheader,
      gs_sort         TYPE slis_sortinfo_alv,
      gt_sort         TYPE slis_t_sortinfo_alv,
      gs_variant      TYPE disvariant,
      go_grid         TYPE  REF TO cl_gui_alv_grid,
      lv_message      TYPE string,
      gv_inv_no       TYPE c LENGTH 10,
      gv_posting_date TYPE c LENGTH 10,
      gv_due_date     TYPE c LENGTH 10,
      gv_amount       TYPE c LENGTH 10,
      gv_status_text  TYPE c LENGTH 10.

PARAMETERS p_bukrs TYPE bukrs.

SELECT-OPTIONS s_vendor FOR gv_vendor_no.

PARAMETERS p_status TYPE zde_inv_status.
