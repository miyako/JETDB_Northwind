<!-- cs.InventoryTransactionsEntity — ORDA entity for the InventoryTransactions table. -->

## Description

ORDA entity class for the Access `InventoryTransactions` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `transactionType` | entity (N→1) | InventoryTransactionTypes |
| `product` | entity (N→1) | Products |
| `purchaseOrder` | entity (N→1) | PurchaseOrders |
| `customerOrder` | entity (N→1) | Orders |
| `inventoryTransactionInventoryTransactions` | entity selection (1→N) | OrderDetails |
| `inventoryTransactionInventoryTransactions` | entity selection (1→N) | PurchaseOrderDetails |

| Computed attribute | Type | Description |
|---|---|---|
| `transactionTypeLabel` | Text | Label of the transaction type. |
| `productLabel` | Text | Label of the related product. |
| `purchaseOrderLabel` | Text | Label of the related purchase order. |
| `customerOrderLabel` | Text | Label of the related customer order. |
