<!-- cs.PurchaseOrdersEntity — ORDA entity for the PurchaseOrders table. -->

## Description

ORDA entity class for the Access `PurchaseOrders` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `supplier` | entity (N→1) | Suppliers |
| `createdBy` | entity (N→1) | Employees |
| `status` | entity (N→1) | PurchaseOrderStatus |
| `approvedBy` | entity (N→1) | Employees |
| `submittedBy` | entity (N→1) | Employees |
| `purchaseOrderPurchaseOrders` | entity selection (1→N) | InventoryTransactions |
| `purchaseOrderPurchaseOrders` | entity selection (1→N) | OrderDetails |
| `purchaseOrderPurchaseOrders` | entity selection (1→N) | PurchaseOrderDetails |

| Computed attribute | Type | Description |
|---|---|---|
| `supplierLabel` | Text | Label of the related supplier. |
| `createdByLabel` | Text | Label of the employee who created the PO. |
| `statusLabel` | Text | Label of the PO status. |
| `approvedByLabel` | Text | Label of the approving employee. |
| `submittedByLabel` | Text | Label of the submitting employee. |
| `lineCount` | Integer | Number of lines (purchaseOrderPurchaseOrderDetails 1-to-N). |
