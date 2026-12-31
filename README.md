# SAP ABAP – Vendor Invoice Management System

A SAP ABAP-based Vendor Invoice Management System developed to manage vendor invoices, monitor payment statuses, identify overdue invoices, and generate professional invoice documents using SAP Smart Forms.

## Project Overview

The Vendor Invoice Management System is designed to simplify invoice tracking and payment monitoring within an SAP environment.

The project uses ABAP reports, custom database tables, internal tables, modular programming, ALV Grid Display, and SAP Smart Forms to provide invoice management and document-generation functionality.

## Features Implemented

### 1. Invoice Management
- **Invoice Data Loading:** Load invoice records into a custom SAP database table.
- **Invoice Management Report:** Display invoice records using interactive ALV Grid Display.
- **Vendor-wise Grouping:** Organize invoice records by vendor.
- **Sorting and Subtotals:** Sort invoice records and display vendor-wise amount subtotals.
- **Overdue Identification:** Identify unpaid invoices past their due dates and calculate overdue days.
- **Payment Status Update:** Update invoice payment status from Open to Paid with validation.
- **Invoice Details Popup:** Double-click an invoice in the ALV report to view its detailed information.

### 2. Vendor Summary Report
- **Vendor-wise Invoice Summary:** Generate a consolidated summary of invoices for each vendor.
- **Invoice Count:** Calculate the total number of invoices associated with each vendor.
- **Total Invoice Amount:** Calculate the overall invoice amount vendor-wise.
- **Paid Amount Calculation:** Calculate the total amount of paid invoices.
- **Outstanding Amount Calculation:** Calculate the amount remaining unpaid.
- **Overdue Amount Calculation:** Identify and calculate outstanding amounts associated with overdue invoices.
- **ALV Grid Display:** Present vendor-wise financial summaries through an interactive ALV report.
- **Automatic Column Optimization:** Adjust column widths and apply a zebra layout for improved readability.

### 3. Smart Form Invoice Generation
- **Smart Form Invoice Generation:** Generate printable vendor invoices using SAP Smart Forms.
- **Company Branding:** Display the company logo and company information in the invoice header.
- **Dynamic Invoice Details:** Populate invoice information dynamically from the SAP database.
- **Financial Summary:** Display invoice amount, calculated GST and total amount.
- **GST Calculation:** Calculate GST at an assumed rate of 18% during invoice generation.
- **Payment Status Display:** Display invoice payment status as Open or Paid.
- **Terms and Conditions:** Include invoice-related terms and conditions.
- **Professional Footer:** Display company-related closing information in the generated invoice.

### 4. Reusable Function Modules
- **Function Group Creation:** Created a dedicated function group `ZFG_INVOICE` to organize invoice-related function modules.
- **Invoice Retrieval Function Module:** Developed `ZFM_GET_INVOICE` to retrieve invoice details using an invoice number.
- **Import Parameters:** Accept invoice numbers through reusable function module input parameters.
- **Export Parameters:** Return complete invoice records through export parameters.
- **Exception Handling:** Handle invalid invoice numbers using the custom exception `INVOICE_NOT_FOUND`.
- **Database Retrieval:** Retrieve invoice information using `SELECT SINGLE` from the custom invoice table.
- **Function Module Integration:** Integrated `ZFM_GET_INVOICE` into the Smart Form driver report `ZFI_INV_PRINT`, reducing the need for repeated database lookup logic.
- **Function Module Testing:** Tested successful invoice retrieval and invalid invoice scenarios.

### 5. Field Symbols
- **Field Symbol Declaration:** Implemented field symbols using `FIELD-SYMBOLS`.
- **Dynamic Internal Table Processing:** Used `LOOP AT ... ASSIGNING` to access invoice records directly.
- **Efficient Data Access:** Reduced unnecessary copying of internal table rows into work areas.
- **Project Integration:** Applied field symbols in `ZFI_VENDOR_SUMMARY` for vendor-wise invoice calculations.

## Application Screenshots

### 1. Invoice ALV Report

Displays invoice records with vendor grouping, sorting, subtotals, and overdue identification.

![Invoice ALV Report](Screenshots/01-invoice-alv-report.png)

### 2. Invoice Details Popup

Displays detailed information when an invoice is double-clicked.

![Invoice Details](Screenshots/02-invoice-details-popup.png)

### 3. Payment Status Update

Demonstrates updating an invoice from Open to Paid.

![Payment Update](Screenshots/03-payment-status-update.png)

### 4. Already Paid Validation

Prevents an invoice from being processed again when it is already paid.

![Already Paid Validation](Screenshots/04-already-paid-validation.png)

### 5. Invoice Not Found

Demonstrates validation when an invoice number does not exist.

![Invoice Not Found](Screenshots/05-invoice-not-found.png)

### 6. Smart Form – Invoice Header and Details

Displays the company logo, company information, invoice heading, and invoice details.

![Invoice Upper Section](Screenshots/06-invoice-upper-section.png)

### 7. Smart Form – Financial Summary and Footer

Displays the financial summary, GST calculation, terms and conditions, and invoice footer.

![Invoice Lower Section](Screenshots/07-invoice-lower-section.png)

### 8. Vendor Summary Report

Displays vendor-wise invoice counts, total amounts, paid amounts, outstanding amounts, and overdue amounts using ALV Grid Display.

![Vendor Summary Report](Screenshots/08-vendor-summary-report.png)

### 9. Successful Function Module Execution

Demonstrates successful execution of ZFM_GET_INVOICE using a valid invoice number and retrieval of complete invoice details.

![Successful Invoice Retrieval](Screenshots/09-successful-invoice-retrieval.png)

### 10. Invalid Invoice Validation

Demonstrates exception handling through INVOICE_NOT_FOUND when a non-existing invoice number is provided.

![Invalid Invoice Validation](Screenshots/10-invalid-invoice-validation.png)

### 11. Field Symbols Implementation

Demonstrates the use of field symbols and dynamic internal table processing in the Vendor Summary Report.

![Invalid Invoice Validation](Screenshots/11-field-symbol-vendor-summary.png)

### 12. Invoice Function Module Source Code

Displays the reusable ZFM_GET_INVOICE function module, including database retrieval and exception handling.

![Invalid Invoice Validation](Screenshots/12-invoice-function-module-source.png)

## SAP Objects

| Object | Name | Purpose |
|---|---|---|
| Database Table | ZFI_INVOICE | Stores invoice records |
| Report | ZFI_LOAD | Loads invoice data |
| Report | ZFI_INV_REPORT | Displays invoice information |
| Report | ZFI_PAY_UPDATE | Updates payment status |
| Report | ZFI_INV_PRINT | Generates printable invoices |
| Smart Form | ZFI_INVOICE_FORM | Defines the invoice print layout |
| Include | ZFI_DECLARE | Global declarations |
| Include | ZFI_MAIN | Main report logic |
| Include | ZFI_TOPPAGE | ALV header display |
| Screen | 0100 | Invoice details popup |

## Technologies and Concepts

- SAP ABAP
- SAP GUI
- Eclipse ADT
- ABAP Dictionary (SE11)
- Internal Tables and Work Areas
- Modular Programming
- Open SQL
- ALV Grid Display
- Screen Programming
- SAP Smart Forms
- ABAP Function Modules
- Git and GitHub
- abapGit

## Repository Structure

```text
SAP-ABAP-Vendor-Invoice-Tracker/
│
├── .abapgit.xml
├── README.md
├── LICENSE
│
├── Documentation/
│   ├── PROJECT_ARCHITECTURE.md
│   └── DATABASE_DESIGN.md
│
├── Screenshots/
│   ├── 01-invoice-alv-report.png
│   ├── 02-invoice-details-popup.png
│   ├── 03-payment-status-update.png
│   ├── 04-already-paid-validation.png
│   ├── 05-invoice-not-found.png
│   ├── 06-invoice-upper-section.png
│   └── 07-invoice-lower-section.png
│
└── src/
    └── ABAP objects serialized using abapGit
```

## Project Status

The core invoice management functionality, ALV reporting, payment status updates, invoice detail display, and Smart Form-based invoice generation have been implemented.

Further development is planned, including:

- Vendor Summary Report
- Reusable Function Modules
- Field Symbols and Data References
- Object-Oriented ABAP
- Interfaces, Inheritance and Polymorphism
- Exception Handling
- Invoice Data Import and Export
- Enhancements
- CDS Views
- AMDP
- SAP BTP and RAP fundamentals

## Learning Objectives

This project aims to develop practical knowledge of SAP ABAP development, including:

- Database operations and Open SQL
- Report development and ALV reporting
- Modular programming
- Screen programming
- Smart Form development
- Invoice processing and financial calculations
- Object-Oriented ABAP
- Modern SAP development practices

## License

This project is licensed under the MIT License.