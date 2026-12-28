REPORT zfi_inv_report.


* Declaring the all the data, types, parameters and the select-options.
INCLUDE zfi_declare.


* the Select statement that is used to retrive data from the database table to the internal table we defined.
SELECT inv_no vendor_no vendor_name posting_date due_date amount waers status FROM zfi_invoice INTO CORRESPONDING FIELDS OF TABLE gt_alv .
*  WHERE bukrs = p_bukrs AND vendor_no IN s_vendor AND status = p_status.


* The main part of the program that contains the if block, loops, contents of table and Reuse_ALV_grid_display.
INCLUDE zfi_main.


* The header of the page and also the Reuse_ALV_commentary_write for the comments or the matter to display
INCLUDE zfi_toppage.

INCLUDE zfi_inv_report_user_commandi01.

INCLUDE zfi_inv_report_status_0100o02.
