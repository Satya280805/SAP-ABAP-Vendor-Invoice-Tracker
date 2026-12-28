REPORT zfi_load.

DATA: gt_invoice      TYPE TABLE OF zfi_invoice,
      gs_invoice      TYPE zfi_invoice,
      lv_inv_num      TYPE i,
      lv_vendor_index TYPE i,
      lv_inv_no       TYPE n LENGTH 5,
      lv_posting_date TYPE d,
      lv_due_date     TYPE d.

DELETE FROM zfi_invoice.

*CLEAR gs_invoice.
*
*gs_invoice-bukrs = '1000'.
*gs_invoice-inv_no = '01001'.
*gs_invoice-vendor_no = 'V0001'.
*gs_invoice-vendor_name = 'ABC Traders'.
*gs_invoice-posting_date = '20261101'.
*gs_invoice-due_date = '20261110'.
*gs_invoice-amount = '15000.00'.
*gs_invoice-waers = 'INR'.
*gs_invoice-status = 'O'.
*
*APPEND gs_invoice TO gt_invoice.
*
*CLEAR gs_invoice.
*
*gs_invoice-bukrs = '1000'.
*gs_invoice-inv_no = '01002'.
*gs_invoice-vendor_no = 'V0002'.
*gs_invoice-vendor_name = 'XYZ Solutions'.
*gs_invoice-posting_date = '20261102'.
*gs_invoice-due_date = '20261215'.
*gs_invoice-amount = '25000.00'.
*gs_invoice-waers = 'INR'.
*gs_invoice-status = 'O'.
*
*APPEND gs_invoice TO gt_invoice.
*
*CLEAR gs_invoice.
*
*gs_invoice-bukrs = '1000'.
*gs_invoice-inv_no = '01003'.
*gs_invoice-vendor_no = 'V0003'.
*gs_invoice-vendor_name = 'Global Tech'.
*gs_invoice-posting_date = '20261103'.
*gs_invoice-due_date = '20261105'.
*gs_invoice-amount = '5000.00'.
*gs_invoice-waers = 'INR'.
*gs_invoice-status = 'O'.
*
*APPEND gs_invoice TO gt_invoice.
*
*CLEAR gs_invoice.
*
*gs_invoice-bukrs = '1000'.
*gs_invoice-inv_no = '01004'.
*gs_invoice-vendor_no = 'V0001'.
*gs_invoice-vendor_name = 'ABC Traders'.
*gs_invoice-posting_date = '20261104'.
*gs_invoice-due_date = '20261115'.
*gs_invoice-amount = '8000.00'.
*gs_invoice-waers = 'INR'.
*gs_invoice-status = 'P'.
*
*APPEND gs_invoice TO gt_invoice.
*
*CLEAR gs_invoice.
*
*gs_invoice-bukrs = '1000'.
*gs_invoice-inv_no = '01005'.
*gs_invoice-vendor_no = 'V0004'.
*gs_invoice-vendor_name = 'Smart Systems'.
*gs_invoice-posting_date = '20261105'.
*gs_invoice-due_date = '20261118'.
*gs_invoice-amount = '12000.00'.
*gs_invoice-waers = 'INR'.
*gs_invoice-status = 'O'.
*
*APPEND gs_invoice TO gt_invoice.

DO 50 TIMES.

  CLEAR gs_invoice.
  lv_inv_num = 1000 + sy-index.
  lv_inv_no = lv_inv_num.
  gs_invoice-inv_no = lv_inv_no.

  gs_invoice-bukrs = '1000'.

  lv_posting_date = '20261031'.
  lv_posting_date = lv_posting_date + sy-index.

  lv_due_date = lv_posting_date + 15.

  gs_invoice-posting_date = lv_posting_date.
  gs_invoice-due_date = lv_due_date.

  lv_vendor_index = sy-index MOD 10.

  CASE lv_vendor_index.

    WHEN 0.
      gs_invoice-vendor_no = 'V0001'.
      gs_invoice-vendor_name = 'ABC Traders'.
    WHEN 1.
      gs_invoice-vendor_no = 'V0002'.
      gs_invoice-vendor_name = 'XYZ Solutions'.
    WHEN 2.
      gs_invoice-vendor_no = 'V0003'.
      gs_invoice-vendor_name = 'Global Tech'.
    WHEN 3.
      gs_invoice-vendor_no = 'V0004'.
      gs_invoice-vendor_name = 'Smart Systems'.
    WHEN 4.
      gs_invoice-vendor_no = 'V0005'.
      gs_invoice-vendor_name = 'Prime Industries'.
    WHEN 5.
      gs_invoice-vendor_no = 'V0006'.
      gs_invoice-vendor_name = 'NextGen Services'.
    WHEN 6.
      gs_invoice-vendor_no = 'V0007'.
      gs_invoice-vendor_name = 'Apex Solutions'.
    WHEN 7.
      gs_invoice-vendor_no = 'V0008'.
      gs_invoice-vendor_name = 'Bright Technologies'.
    WHEN 8.
      gs_invoice-vendor_no = 'V0009'.
      gs_invoice-vendor_name = 'Vertex Enterprises'.
    WHEN 9.
      gs_invoice-vendor_no = 'V0010'.
      gs_invoice-vendor_name = 'Skyline Systems'.

  ENDCASE.

  gs_invoice-amount = 5000 + ( sy-index * 1000 ).

*  IF sy-index MOD 3 = 0.
*    gs_invoice-waers = 'USD'.

*  ELSE.
  gs_invoice-waers = 'INR'.
*
*  ENDIF.

  IF sy-index MOD 3 = 0 or sy-index mod 4 = 0.
    gs_invoice-status = 'O'.

  ELSE.
    gs_invoice-status = 'P'.

  ENDIF.

  APPEND gs_invoice TO gt_invoice.

ENDDO.

INSERT zfi_invoice FROM TABLE gt_invoice.

IF sy-subrc = 0.
  COMMIT WORK.
  WRITE: 'Data inserted Successfuly'.
ELSE.
  ROLLBACK WORK.
  WRITE: 'Error Occured while inserting'.
ENDIF.
