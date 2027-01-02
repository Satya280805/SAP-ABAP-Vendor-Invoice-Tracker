*&---------------------------------------------------------------------*
*& Report ZFI_DATA_REF
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zfi_data_ref.

DATA: gs_invoice     TYPE zfi_invoice,
      gr_invoice     TYPE REF TO zfi_invoice,
      gr_new_invoice TYPE REF TO data.

DATA gr_db_invoice TYPE REF TO zfi_invoice.

FIELD-SYMBOLS <fs_invoice> TYPE zfi_invoice.

PARAMETERS: p_inv_no TYPE zfi_invoice-inv_no.

START-OF-SELECTION.


CREATE DATA gr_db_invoice.

  SELECT SINGLE *
    FROM zfi_invoice
    INTO gr_db_invoice->*
    WHERE inv_no = p_inv_no.

  IF sy-subrc = 0.

    WRITE: /.
    WRITE: / 'DATABASE INVOICE DETAILS'.
    WRITE: / 'Invoice Number:', gr_db_invoice->*-inv_no.
    WRITE: / 'Vendor Number:', gr_db_invoice->*-vendor_no.
    WRITE: / 'Vendor Name:', gr_db_invoice->*-vendor_name.
    WRITE: / 'Amount:', gr_db_invoice->*-amount.

  ELSE.

    MESSAGE 'Invalid Invoice Number' TYPE 'I'.
    RETURN.

  ENDIF.



  CREATE DATA gr_new_invoice LIKE gs_invoice.

  ASSIGN gr_new_invoice->* TO <fs_invoice>.

  IF <fs_invoice> IS ASSIGNED.

    <fs_invoice>-inv_no      = '01002'.
    <fs_invoice>-vendor_name = 'Global Tech'.
    <fs_invoice>-amount      = 30000.

    WRITE: / 'DYNAMIC INVOICE DETAILS'.
    WRITE: / 'Invoice Number:', <fs_invoice>-inv_no.
    WRITE: / 'Vendor Name:', <fs_invoice>-vendor_name.
    WRITE: / 'Amount:', <fs_invoice>-amount.

  ENDIF.



  gs_invoice = gr_db_invoice->*.

  GET REFERENCE OF gs_invoice INTO gr_invoice.

  IF gr_invoice IS BOUND.

    WRITE: /.
    WRITE: / 'TYPED DATA REFERENCE DETAILS'.
    WRITE: / 'Invoice Number:', gr_invoice->*-inv_no.
    WRITE: / 'Vendor Number:', gr_invoice->*-vendor_no.
    WRITE: / 'Vendor Name:', gr_invoice->*-vendor_name.
    WRITE: / 'Amount:', gr_invoice->*-amount.

    WRITE: / 'Reference is Assigned'.

  ELSE.

    WRITE: / 'Reference is Not Assigned'.

  ENDIF.
