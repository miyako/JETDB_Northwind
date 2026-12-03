<!-- cs.PurchaseOrderDetailsEntity — ORDA entity for the PurchaseOrderDetails table. -->

## Description

ORDA entity class for the Access `PurchaseOrderDetails` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `purchaseOrder` | entity (N→1) | PurchaseOrders |
| `product` | entity (N→1) | Products |
| `inventoryTransaction` | entity (N→1) | InventoryTransactions |

| Computed attribute | Type | Description |
|---|---|---|
| `purchaseOrderLabel` | Text | Label of the related purchase order. |
| `productLabel` | Text | Label of the related product. |
| `inventoryTransactionLabel` | Text | Label of the related inventory transaction. |
