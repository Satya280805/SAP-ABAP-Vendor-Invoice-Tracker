FUNCTION ZFM_GET_INVOICE.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_INV_NO) TYPE  ZFI_INVOICE-INV_NO
*"  EXPORTING
*"     REFERENCE(ES_INVOICE) TYPE  ZFI_INVOICE
*"  EXCEPTIONS
*"      INVOICE_NOT_FOUND
*"----------------------------------------------------------------------

clear es_invoice.

select SINGLE * from zfi_invoice into es_invoice where inv_no = iv_inv_no.

  IF sy-subrc <> 0.
    RAISE invoice_not_found.
  ENDIF.

ENDFUNCTION.
