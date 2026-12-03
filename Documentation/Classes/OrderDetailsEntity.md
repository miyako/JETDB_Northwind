<!-- cs.OrderDetailsEntity — ORDA entity for the OrderDetails table. -->

## Description

ORDA entity class for the Access `OrderDetails` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `order` | entity (N→1) | Orders |
| `product` | entity (N→1) | Products |
| `status` | entity (N→1) | OrderDetailsStatus |
| `purchaseOrder` | entity (N→1) | PurchaseOrders |
| `inventoryTransaction` | entity (N→1) | InventoryTransactions |

| Computed attribute | Type | Description |
|---|---|---|
| `orderLabel` | Text | Label of the related order. |
| `productLabel` | Text | Label of the related product. |
| `statusLabel` | Text | Label of the order-details status. |
| `purchaseOrderLabel` | Text | Label of the related purchase order. |
| `inventoryTransactionLabel` | Text | Label of the related inventory transaction. |
| `extendedPrice` | Real | quantity * unitPrice * (1 - discount) — the Access \"Order Details Extended\" line total. |
