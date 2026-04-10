# Stock.ioo

A Microsoft Dynamics 365 Business Central AL extension for stock and inventory management, featuring **Cost Center (CC)** tracking.

## Features

- **Stock Item management** – Create and maintain stock items with quantities, unit costs, and location codes.
- **Cost Center (CC) allocation** – Assign each stock item to a Cost Center for cost accounting and reporting.
- **Stock Item Ledger Entries** – Full audit trail of all stock movements (purchases, sales, adjustments, transfers) with Cost Center tagging.

## Objects

| Object Type | ID    | Name                        | Description                                      |
|-------------|-------|-----------------------------|--------------------------------------------------|
| Table       | 50100 | Stock Item                  | Master table for stock items with CC field       |
| Table       | 50101 | Stock Item Ledger Entry     | Ledger entries for stock movements               |
| Enum        | 50100 | Stock Entry Type            | Positive/Negative Adjustment, Purchase, Sale, Transfer |
| Page        | 50100 | Stock Item List             | List of all stock items                          |
| Page        | 50101 | Stock Item Card             | Detail card for a single stock item              |
| Page        | 50102 | Stock Item Ledger Entries   | List view of ledger entries per stock item       |

## ID Range

Object IDs: **50100 – 50199**

## Publisher

CC
