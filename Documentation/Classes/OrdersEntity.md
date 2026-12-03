<!-- cs.OrdersEntity — ORDA entity for the Orders table. -->

## Description

ORDA entity class for the Access `Orders` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `employee` | entity (N→1) | Employees |
| `customer` | entity (N→1) | Customers |
| `shipper` | entity (N→1) | Shippers |
| `taxStatus` | entity (N→1) | OrdersTaxStatus |
| `status` | entity (N→1) | OrdersStatus |
| `customerOrderOrders` | entity selection (1→N) | InventoryTransactions |
| `orderOrders` | entity selection (1→N) | OrderDetails |
| `orderOrders` | entity selection (1→N) | Invoices |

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
| `orderLineCount` | Integer | Number of lines (orderOrderDetails 1-to-N). |
| `invoiceCount` | Integer | Number of invoices (orderInvoices 1-to-N). |
| `customerCountry` | Text | Chained path order -> customer -> country. |
