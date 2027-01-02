# SAP ABAP – Vendor Invoice Management System

A SAP ABAP-based Vendor Invoice Management System developed using SAP GUI and SAP HANA. The project focuses on vendor invoice processing, payment monitoring, financial reporting, overdue identification, reusable programming components, and professional invoice document generation using SAP Smart Forms.

The system demonstrates practical SAP ABAP development through custom database tables, executable reports, ALV Grid Display, Function Modules, Field Symbols, exception handling, and modular programming.

---

## Project Overview

The Vendor Invoice Management System is designed to simplify invoice tracking and payment monitoring within an SAP environment.

The application manages vendor invoice records, tracks payment statuses, identifies overdue invoices, calculates vendor-wise financial summaries, and generates printable invoice documents.

The project follows a modular development approach by combining ABAP reports, custom database tables, internal tables, reusable Function Modules, field symbols, and SAP Smart Forms.

It aims to demonstrate how SAP ABAP can be used to develop practical business applications for financial and vendor management processes.

### Project Objectives

- Develop a structured vendor invoice management application.
- Store and manage invoice information using custom SAP database tables.
- Generate interactive ALV reports for invoice monitoring.
- Track paid, outstanding, and overdue invoice amounts.
- Generate professional invoice documents using SAP Smart Forms.
- Implement reusable business logic using Function Modules.
- Understand dynamic data processing using Field Symbols.
- Apply ABAP programming concepts in a practical business scenario.

---

## Features Implemented

### 1. Invoice Management

- **Invoice Data Loading:** Load invoice records into a custom SAP database table.
- **Custom Database Table:** Store invoice information using the `ZFI_INVOICE` transparent table.
- **Invoice Management Report:** Display invoice records using interactive ALV Grid Display.
- **Vendor-wise Grouping:** Organize invoice records based on vendor numbers.
- **Sorting and Subtotals:** Sort invoice records and display vendor-wise amount subtotals.
- **Overdue Identification:** Identify unpaid invoices whose due dates have passed.
- **Overdue Days Calculation:** Calculate the number of days an invoice is overdue.
- **Payment Status Management:** Maintain invoice payment statuses using Open (`O`) and Paid (`P`).
- **Payment Status Update:** Update invoice payment status from Open to Paid with validation.
- **Already Paid Validation:** Prevent an already-paid invoice from being processed again.
- **Invoice Validation:** Check whether the requested invoice exists in the database.
- **Invoice Details Popup:** Double-click an invoice in the ALV report to view its detailed information.
- **Interactive ALV Features:** Support sorting, filtering, layout management, and data export.

### 2. Vendor Summary Report

**Report Name:** `ZFI_VENDOR_SUMMARY`

Developed a separate vendor-wise financial summary report to provide a consolidated view of invoice information for each vendor.

Implemented functionalities:

- **Vendor-wise Invoice Summary:** Generate a consolidated invoice summary for each vendor.
- **Invoice Count:** Calculate the total number of invoices associated with each vendor.
- **Total Invoice Amount:** Calculate the overall invoice amount vendor-wise.
- **Paid Amount Calculation:** Calculate the total amount of paid invoices.
- **Outstanding Amount Calculation:** Calculate the total amount of unpaid invoices.
- **Overdue Amount Calculation:** Identify and calculate outstanding amounts associated with overdue invoices.
- **Vendor Grouping:** Aggregate invoice information based on vendor numbers.
- **ALV Grid Display:** Present vendor-wise financial summaries using an interactive ALV report.
- **Automatic Column Optimization:** Automatically adjust ALV column widths.
- **Zebra Layout:** Apply alternating row formatting for improved readability.

The report provides a consolidated financial overview that helps monitor vendor payment obligations.

### 3. Smart Form Invoice Generation

**Smart Form:** `ZFI_INVOICE_FORM`
**Driver Program:** `ZFI_INV_PRINT`

Developed a printable vendor invoice document using SAP Smart Forms.

Implemented functionalities:

- **Smart Form Development:** Created a structured invoice layout using SAP Smart Forms.
- **Company Branding:** Display the company logo and company information in the invoice header.
- **Invoice Heading:** Display a professional invoice heading.
- **Dynamic Invoice Details:** Populate invoice information dynamically from the SAP database.
- **Vendor Information:** Display vendor number and vendor name.
- **Invoice Information:** Display invoice number, company code, posting date, and due date.
- **Financial Summary:** Display the invoice amount and financial calculations.
- **GST Calculation:** Calculate GST at an assumed rate of 18% during invoice generation.
- **Total Amount Calculation:** Calculate the final invoice amount by adding the calculated GST to the base invoice amount.
- **Payment Status Display:** Display payment status as Open or Paid.
- **Terms and Conditions:** Include invoice-related terms and conditions.
- **Professional Footer:** Display company-related closing information in the generated invoice.

**Note:** The 18% GST is calculated dynamically during invoice generation and is not stored as a separate tax field in the invoice database table.

### 4. Reusable Function Modules

**Function Group:** `ZFG_INVOICE`
**Function Module:** `ZFM_GET_INVOICE`

Developed a reusable Function Module to retrieve invoice information from the custom database table.

Implemented functionalities:

- **Function Group Creation:** Created a dedicated function group `ZFG_INVOICE` to organize invoice-related Function Modules.
- **Invoice Retrieval:** Developed `ZFM_GET_INVOICE` to retrieve invoice details using an invoice number.
- **Import Parameters:** Accept invoice numbers through the `IV_INV_NO` input parameter.
- **Export Parameters:** Return complete invoice records through the `ES_INVOICE` output parameter.
- **Database Retrieval:** Retrieve invoice information using the Open SQL `SELECT SINGLE` statement.
- **Exception Handling:** Handle invalid invoice numbers using the custom exception `INVOICE_NOT_FOUND`.
- **Function Module Integration:** Integrated `ZFM_GET_INVOICE` into the Smart Form driver report `ZFI_INV_PRINT`.
- **Code Reusability:** Centralize invoice retrieval logic to avoid repeating the same database lookup in different programs.
- **Function Module Testing:** Tested successful invoice retrieval and invalid invoice scenarios.

This implementation demonstrates reusable procedural programming and exception handling in SAP ABAP.

### 5. Field Symbols

Implemented Field Symbols in the Vendor Summary Report to understand dynamic data access and internal table processing.

**Project Integration:** `ZFI_VENDOR_SUMMARY`

Implemented functionalities:

- **Field Symbol Declaration:** Declared field symbols using the `FIELD-SYMBOLS` statement.
- **Dynamic Assignment:** Used field symbols to reference invoice records dynamically.
- **Internal Table Processing:** Implemented `LOOP AT ... ASSIGNING` to access internal table rows directly.
- **Efficient Data Access:** Avoided unnecessary copying of internal table rows into separate work areas.
- **Direct Field Access:** Accessed invoice fields through the assigned field symbol.
- **Project Integration:** Applied field symbols in vendor-wise invoice calculations.
- **Output Validation:** Verified that the vendor summary calculations remained unchanged after implementation.

This demonstrates the practical use of field symbols in processing internal tables.

### 6. Data References

**Report Name:** `ZFI_DATA_REF`

Implemented Data References and dynamic data object creation to understand dynamic memory handling and data access in SAP ABAP.

Implemented functionalities:

- **Typed Data References:** Declared references using `TYPE REF TO`.
- **Reference Assignment:** Used `GET REFERENCE OF` to reference existing data objects.
- **Dereferencing:** Accessed and modified data using the `->*` operator.
- **Reference Validation:** Used `IS BOUND` to check reference assignment.
- **Dynamic Data Creation:** Created data objects dynamically using `CREATE DATA`.
- **Generic Data References:** Implemented `TYPE REF TO data`.
- **Dynamic Structure Creation:** Created invoice structures dynamically using `CREATE DATA ... LIKE`.
- **Field Symbol Integration:** Used `ASSIGN` to access dynamically created structures.
- **Database Integration:** Retrieved invoice records directly into dynamically created data objects.
- **Invoice Validation:** Implemented validation for invalid invoice numbers.

This implementation demonstrates dynamic data handling through Data References and their integration with invoice management processes.

---

## Application Screenshots

The following screenshots demonstrate the implemented functionality and application output.

### 1. Invoice ALV Report

Displays invoice records with vendor grouping, sorting, subtotals, and overdue identification.

![Invoice ALV Report](Screenshots/01-invoice-alv-report.png)

### 2. Invoice Details Popup

Displays detailed invoice information when an invoice is double-clicked in the ALV report.

![Invoice Details](Screenshots/02-invoice-details-popup.png)

### 3. Payment Status Update

Demonstrates updating an invoice payment status from Open to Paid.

![Payment Update](Screenshots/03-payment-status-update.png)

### 4. Already Paid Validation

Demonstrates validation when an invoice is already marked as Paid.

![Already Paid Validation](Screenshots/04-already-paid-validation.png)

### 5. Invoice Not Found

Demonstrates validation when a requested invoice number does not exist in the database.

![Invoice Not Found](Screenshots/05-invoice-not-found.png)

### 6. Smart Form – Invoice Header and Details

Displays the company logo, company information, invoice heading, and dynamically populated invoice details.

![Invoice Upper Section](Screenshots/06-invoice-upper-section.png)

### 7. Smart Form – Financial Summary and Footer

Displays the financial summary, GST calculation, total amount, terms and conditions, and invoice footer.

![Invoice Lower Section](Screenshots/07-invoice-lower-section.png)

### 8. Vendor Summary Report

Displays vendor-wise invoice counts, total amounts, paid amounts, outstanding amounts, and overdue amounts using ALV Grid Display.

![Vendor Summary Report](Screenshots/08-vendor-summary-report.png)

### 9. Successful Function Module Execution

Demonstrates successful execution of `ZFM_GET_INVOICE` using a valid invoice number and retrieval of complete invoice details.

![Successful Invoice Retrieval](Screenshots/09-successful-invoice-retrieval.png)

### 10. Invalid Invoice Validation

Demonstrates exception handling through `INVOICE_NOT_FOUND` when a non-existing invoice number is provided.

![Invalid Invoice Validation](Screenshots/10-invalid-invoice-validation.png)

### 11. Field Symbols Implementation

Demonstrates the use of field symbols and dynamic internal table processing in the Vendor Summary Report.

![Invalid Invoice Validation](Screenshots/11-field-symbol-vendor-summary.png)

### 12. Invoice Function Module Source Code

Displays the reusable `ZFM_GET_INVOICE` Function Module, including database retrieval and exception handling.

![Invalid Invoice Validation](Screenshots/12-invoice-function-module-source.png)

### 13. Data References Implementation

Demonstrates typed and generic Data References, dynamic invoice structure creation, database retrieval, and Field Symbol integration.

![Data References Implementation](Screenshots/13-data-references-implementation.png)

---

## SAP Objects

The following custom SAP objects have been developed as part of the project.

| Object Type     | Object Name          | Purpose                                                    |
| --------------- | -------------------- | ---------------------------------------------------------- |
| Database Table  | `ZFI_INVOICE`        | Stores vendor invoice records                              |
| Report          | `ZFI_LOAD`           | Loads invoice data                                         |
| Report          | `ZFI_INV_REPORT`     | Displays invoice information using ALV                     |
| Report          | `ZFI_PAY_UPDATE`     | Updates invoice payment status                             |
| Report          | `ZFI_INV_PRINT`      | Retrieves invoice details and generates printable invoices |
| Report          | `ZFI_VENDOR_SUMMARY` | Generates vendor-wise financial summaries                  |
| Function Group  | `ZFG_INVOICE`        | Organizes invoice-related Function Modules                 |
| Function Module | `ZFM_GET_INVOICE`    | Retrieves invoice details using invoice number             |
| Smart Form      | `ZFI_INVOICE_FORM`   | Defines the printable invoice layout                       |
| Include         | `ZFI_DECLARE`        | Contains global declarations                               |
| Include         | `ZFI_MAIN`           | Contains main report logic                                 |
| Include         | `ZFI_TOPPAGE`        | Contains ALV header and related routines                   |
| Screen          | `0100`               | Displays invoice details popup                             |

---

## Technologies and ABAP Concepts

### Development Environment

- SAP GUI
- SAP HANA
- SAP ABAP
- ABAP Dictionary (SE11)
- ABAP Workbench (SE38, SE37, SE80)

### ABAP Programming Concepts

- Data Types and Data Objects
- Variables and Structures
- Internal Tables and Work Areas
- Modular Programming
- Control Statements and Loops
- Open SQL
- Database Operations
- Function Modules
- Function Groups
- Import and Export Parameters
- Exception Handling
- Field Symbols
- Dynamic Data Access

### SAP Development Components

- Custom Transparent Tables
- Executable ABAP Reports
- ALV Grid Display
- Screen Programming
- SAP Smart Forms
- Function Module Integration

### Version Control and Repository Management

- Git
- GitHub
- GitHub Desktop
- abapGit

---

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
│   ├── 07-invoice-lower-section.png
│   ├── 08-vendor-summary-report.png
│   ├── 09-successful-invoice-retrieval.png
│   ├── 10-invalid-invoice-validation.png
│   ├── 11-field-symbol-vendor-summary.png
│   └── 12-invoice-function-module-source.png
│
└── src/
    └── ABAP objects serialized using abapGit
```

---

## Project Architecture and Workflow

The application follows a modular structure in which individual ABAP reports and reusable components perform specific business operations.

### Invoice Management Workflow

1. Invoice records are loaded into the custom `ZFI_INVOICE` database table.
2. The invoice management report retrieves and displays invoice records using ALV Grid Display.
3. Users can view invoice details through the interactive popup.
4. Payment status updates are handled through a separate ABAP report.
5. Overdue invoices are identified based on their due dates and payment statuses.

### Vendor Summary Workflow

1. Invoice records are retrieved from `ZFI_INVOICE`.
2. Records are processed and grouped based on vendor numbers.
3. Invoice counts and financial amounts are calculated vendor-wise.
4. Field Symbols are used for direct internal table row access.
5. Consolidated results are displayed using ALV Grid Display.

### Invoice Generation Workflow

1. The user provides an invoice number.
2. The driver report `ZFI_INV_PRINT` calls `ZFM_GET_INVOICE`.
3. The Function Module retrieves the corresponding invoice details.
4. The driver report prepares the financial information.
5. The Smart Form `ZFI_INVOICE_FORM` receives the invoice information.
6. The final invoice document is generated with company branding, financial details, GST calculations, terms and conditions, and footer information.

---

## Project Status

The core Vendor Invoice Management System has been developed with working invoice management, payment status updates, ALV reporting, vendor-wise financial summaries, reusable Function Modules, Field Symbols, and Smart Form-based invoice generation.

### Completed

- Invoice Data Loading
- Invoice Management ALV Report
- Vendor-wise Grouping and Subtotals
- Overdue Identification
- Payment Status Update
- Invoice Details Popup
- Smart Form Invoice Generation
- Company Branding and Invoice Formatting
- Vendor Summary Report
- Reusable Function Module
- Function Module Exception Handling
- Function Module Integration
- Field Symbols and Dynamic Internal Table Processing
- GitHub Version Control and Documentation

### Planned Enhancements

The following concepts and functionalities are planned for further development:

- Data References
- Object-Oriented ABAP – Classes and Methods
- ABAP Interfaces
- Inheritance and Polymorphism
- Exception Classes
- Modern ABAP Syntax
- Invoice Data Import and Export
- Legacy Invoice Data Conversion
- ABAP Enhancements
- Additional RICEF Development
- CDS Views
- AMDP Fundamentals
- SAP BTP and RAP Fundamentals

---

## Learning Objectives

This project is intended to develop practical knowledge of SAP ABAP development and business application programming.

The main learning objectives include:

- Understanding SAP ABAP development environments.
- Creating and maintaining custom database tables.
- Performing database operations using Open SQL.
- Developing executable ABAP reports.
- Working with internal tables and work areas.
- Implementing interactive ALV reports.
- Developing modular ABAP programs using includes.
- Creating and integrating Function Modules.
- Handling exceptions in ABAP.
- Understanding Field Symbols and dynamic data access.
- Developing printable business documents using SAP Smart Forms.
- Implementing business logic for invoice and payment management.
- Understanding Object-Oriented ABAP and advanced SAP development concepts.
- Managing project source code using Git, GitHub, and abapGit.

---

## Future Scope

The application can be extended with additional enterprise-oriented functionality, including:

- Vendor master data management.
- Invoice approval workflows.
- Advanced payment monitoring.
- Automated invoice notifications.
- Additional financial analytics.
- Integration with SAP Fiori applications.
- RESTful ABAP Programming Model (RAP).
- SAP Business Technology Platform integration.

---

## License

This project is licensed under the MIT License.
