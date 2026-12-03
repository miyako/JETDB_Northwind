<!-- cs.SuppliersEntity — ORDA entity for the Suppliers table. -->

## Description

ORDA entity class for the Access `Suppliers` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `supplierSuppliers` | entity selection (1→N) | PurchaseOrders |

| Computed attribute | Type | Description |
|---|---|---|
| `purchaseOrderCount` | Integer | Number of POs issued (supplierPurchaseOrders 1-to-N). |
