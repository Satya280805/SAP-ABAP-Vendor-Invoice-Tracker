# Vendor Invoice Management System – Project Architecture

## 1. Overview

The Vendor Invoice Management System is developed using SAP ABAP. It provides invoice loading, invoice reporting, payment status management and invoice detail viewing.

The custom database table `ZFI_INVOICE` acts as the central storage for invoice records.

## 2. System Architecture

The application consists of three main executable reports, supporting includes, a database table and a custom screen.

```text
                 ZFI_INVOICE
                (Database Table)
                       |
          +------------+------------+
          |                         |
          v                         v
      ZFI_LOAD               ZFI_INV_REPORT
   (Data Loading)             (ALV Reporting)
                                    |
                             Double Click Event
                                    |
                                    v
                              Screen 0100
                           (Invoice Details)
          
          ZFI_PAY_UPDATE
          (Payment Processing)
                  |
                  v
             ZFI_INVOICE
             (Status Update)
```

## 3. Main Components

### Database Layer

**ZFI_INVOICE**

The custom transparent table stores vendor invoice information, including:

- Company Code
- Invoice Number
- Vendor Number
- Vendor Name
- Posting Date
- Due Date
- Invoice Amount
- Currency
- Payment Status

### Report Layer

**ZFI_LOAD**

Responsible for loading invoice records into the custom database table.

**ZFI_INV_REPORT**

Displays invoice records through ALV Grid Display.

Implemented functionality:

- Invoice listing
- Vendor-wise grouping
- Sorting and subtotals
- Overdue identification
- Days overdue calculation
- Interactive ALV functionality
- Double-click invoice details

**ZFI_PAY_UPDATE**

Manages invoice payment status.

Processing flow:

1. Accepts an invoice number.
2. Checks whether the invoice exists.
3. Validates its current payment status.
4. Updates an Open invoice to Paid.
5. Saves the database change using COMMIT WORK.
6. Displays the updated invoice information using ALV.

### Screen Layer

**Screen 0100 – Invoice Details Popup**

Displays the selected invoice details when a user double-clicks an invoice in the ALV report.

### Modularization Layer

The main invoice report uses the following includes:

| Include | Responsibility |
|---|---|
| ZFI_DECLARE | Global declarations |
| ZFI_MAIN | Main report processing and logic |
| ZFI_TOPPAGE | ALV header and top-of-page display |

## 4. Application Workflow

1. Invoice records are loaded into `ZFI_INVOICE`.
2. The invoice report retrieves the stored records.
3. Users examine invoices through ALV.
4. Users can group, sort and analyse invoice information.
5. Double-clicking an invoice opens its details.
6. The payment update report validates and updates payment status.
7. The updated information can be viewed through ALV.

## 5. Development Environment

- SAP ABAP
- SAP GUI
- Eclipse ADT
- ABAP Dictionary
- Open SQL
- ALV Grid Display
- Screen Programming
- abapGit
- GitHub

## 6. Future Enhancements

Planned enhancements include:

- Smart Forms for invoice printing
- Function Modules
- ABAP Object-Oriented Programming
- Exception Handling
- File Upload and Data Conversion
- Interfaces and Enhancements
- CDS Views and AMDP
- SAP BTP and RAP fundamentals
- Workflow-based invoice approval