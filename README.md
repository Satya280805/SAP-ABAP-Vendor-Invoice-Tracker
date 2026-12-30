# SAP ABAP – Vendor Invoice Management System

A SAP ABAP-based Vendor Invoice Management System developed to manage vendor invoices, monitor payment statuses, identify overdue invoices, and generate professional invoice documents using SAP Smart Forms.

## Project Overview

The Vendor Invoice Management System is designed to simplify invoice tracking and payment monitoring within an SAP environment.

The project uses ABAP reports, custom database tables, internal tables, modular programming, ALV Grid Display, and SAP Smart Forms to provide invoice management and document-generation functionality.

## Features Implemented

- **Invoice Data Loading:** Load invoice records into a custom SAP database table.
- **Invoice Management Report:** Display invoice records using ALV Grid Display.
- **Vendor-wise Grouping:** Organize invoices by vendor.
- **Sorting and Subtotals:** Sort invoice records and display vendor-wise amount subtotals.
- **Overdue Identification:** Identify unpaid invoices past their due dates and calculate overdue days.
- **Payment Status Update:** Update invoice payment status from Open to Paid with validation.
- **Invoice Details Popup:** Double-click an invoice in the ALV report to view its detailed information.
- **Smart Form Invoice Generation:** Generate printable vendor invoices using SAP Smart Forms.
- **Company Branding:** Display company logo and company information in the invoice header.
- **Dynamic Invoice Details:** Populate invoice information dynamically from the SAP database.
- **Financial Summary:** Display invoice amount, calculated GST and total amount.
- **GST Calculation:** Calculate GST at an assumed rate of 18% during invoice generation.
- **Terms and Conditions:** Include invoice-related terms and conditions.
- **Professional Footer:** Display company-related closing information in the generated invoice.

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

![Vendor Summary Report](Screenshots/08-vendor-summary-report.png)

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