# Database Design – Vendor Invoice Management System

## 1. Overview

The Vendor Invoice Management System uses a custom SAP transparent table named `ZFI_INVOICE` to store vendor invoice information.

The table acts as the central data source for invoice reporting, payment processing and invoice detail display.

## 2. Database Table

**Table Name:** `ZFI_INVOICE`  
**Table Type:** Transparent Table  
**Description:** Stores vendor invoice records.

## 3. Table Fields

| Field Name | Description |
|---|---|
| BUKRS | Company Code |
| INV_NO | Invoice Number |
| VENDOR_NO | Vendor Number |
| VENDOR_NAME | Vendor Name |
| POSTING_DATE | Invoice Posting Date |
| DUE_DATE | Invoice Due Date |
| AMOUNT | Invoice Amount |
| WAERS | Currency |
| STATUS | Payment Status |

*Note: Refer to SE11 for the exact data types, field lengths and primary key configuration.*

## 4. Payment Status Configuration

The application uses two payment status values:

| Status | Description |
|---|---|
| O | Open |
| P | Paid |

An invoice initially marked Open can be updated to Paid through the payment update report.

## 5. Database Operations

The application uses ABAP Open SQL for database operations.

| Operation | Application |
|---|---|
| INSERT | Loading invoice records |
| SELECT | Retrieving invoice information |
| SELECT SINGLE | Checking individual invoice records |
| UPDATE | Changing invoice payment status |

## 6. Data Flow

1. `ZFI_LOAD` loads invoice records into `ZFI_INVOICE`.
2. `ZFI_INV_REPORT` retrieves invoice records for ALV reporting.
3. Screen 0100 displays the selected invoice details.
4. `ZFI_PAY_UPDATE` validates and updates payment status.
5. Updated information is retrieved from the database for display.

## 7. Data Integrity

The application performs invoice existence checks before payment updates and validates the existing payment status to prevent duplicate payment-status changes.