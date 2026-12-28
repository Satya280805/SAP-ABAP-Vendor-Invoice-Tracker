# SAP ABAP – Vendor Invoice Management System

A SAP ABAP-based Vendor Invoice Management System developed to manage vendor invoices, monitor payment statuses, identify overdue invoices, and display financial information through interactive ALV reports.

## Project Overview

The Vendor Invoice Management System is designed to simplify invoice tracking and payment monitoring within an SAP environment.

The project uses ABAP reports, database tables, internal tables, modular programming, and ALV Grid Display to provide invoice management functionality.

## Features Implemented

- **Invoice Data Loading:** Load invoice records into the custom SAP database table.
- **Invoice Management Report:** Display invoice records using ALV Grid Display.
- **Vendor-wise Grouping:** Organize invoices by vendor.
- **Sorting and Subtotals:** Sort invoice records and display vendor-wise amount subtotals.
- **Overdue Identification:** Identify unpaid invoices past their due dates and calculate overdue days.
- **Payment Status Update:** Update invoice payment status from Open to Paid with validation.
- **Invoice Details Popup:** Double-click an invoice in the ALV report to view its detailed information.

  ## Application Screenshots

### 1. Invoice ALV Report
Displays invoice records with vendor grouping, sorting, subtotals, and overdue identification.

![Invoice ALV Report](screenshots/01-invoice-alv-report.png)

### 2. Invoice Details Popup
Displays detailed information when an invoice is double-clicked.

![Invoice Details](screenshots/02-invoice-details-popup.png)

### 3. Payment Status Update
Demonstrates updating an invoice from Open to Paid.

![Payment Update](screenshots/03-payment-status-update.png)

### 4. Already Paid Validation
Prevents an invoice from being processed again when it is already paid.

![Already Paid Validation](screenshots/04-already-paid-validation.png)

### 5. Invoice Not Found
Demonstrates validation when an invoice number does not exist.

![Invoice Not Found](screenshots/05-invoice-not-found.png)

## SAP Objects

| Object | Name | Purpose |
|---|---|---|
| Database Table | ZFI_INVOICE | Stores invoice records |
| Report | ZFI_LOAD | Loads invoice data |
| Report | ZFI_INV_REPORT | Displays invoice information |
| Report | ZFI_PAY_UPDATE | Updates payment status |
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
- Function Modules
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
└── src/
    ├── ABAP Reports
    ├── Includes
    ├── Database Objects
    ├── Data Elements
    ├── Domains
    └── Screen Objects
```

The `src` directory contains the ABAP objects serialized using abapGit.

## Project Status

Core invoice management, ALV reporting, payment status updates, and invoice detail display have been implemented.

Additional development is planned, including Smart Forms, reusable function modules, Object-Oriented ABAP, enhancements, CDS Views, and other advanced ABAP concepts.

## Learning Objectives

This project is also intended to develop practical knowledge of SAP ABAP development, including database operations, report development, modularization, ALV reporting, screen programming, and SAP development practices.

## License

This project is licensed under the MIT License.
