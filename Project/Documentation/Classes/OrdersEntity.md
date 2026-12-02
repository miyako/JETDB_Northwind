<!-- cs.OrdersEntity — ORDA entity for the Orders table. -->

## Description

ORDA entity class for the Access `Orders` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Computed attribute | Type | Description |
|---|---|---|
| `employeeLabel` | Text | Label of the related employee. |
| `customerLabel` | Text | Label of the related customer. |
| `shipperLabel` | Text | Label of the related shipper. |
| `taxStatusLabel` | Text | Label of the tax status. |
| `statusLabel` | Text | Label of the order status. |
| `orderSubtotal` | Real | SUM over order lines of quantity*unitPrice*(1-discount). |
| `orderTotal` | Real | orderSubtotal + shippingFee + taxes (Null-safe). |
| `orderYear` | Integer | Calendar year of orderDate (Access Sales Analysis). |
| `orderQuarter` | Integer | Calendar quarter of orderDate. |
