<!-- cs.ProductsEntity — ORDA entity for the Products table. -->

## Description

ORDA entity class for the Access `Products` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `productProducts` | entity selection (1→N) | InventoryTransactions |
| `productProducts` | entity selection (1→N) | OrderDetails |
| `productProducts` | entity selection (1→N) | PurchaseOrderDetails |

| Computed attribute | Type | Description |
|---|---|---|
| `timesOrdered` | Integer | Number of order lines (productOrderDetails 1-to-N). |
| `qtyPurchased` | Real | Inventory transactions of type Purchased (1). |
| `qtySold` | Real | Inventory transactions of type Sold (2). |
| `qtyOnHold` | Real | Inventory transactions of type On Hold (3). |
| `qtyOnHand` | Real | qtyPurchased - qtySold. |
| `qtyAvailable` | Real | qtyOnHand - qtyOnHold. |
| `qtyOnOrder` | Real | PO detail lines not yet posted to inventory. |
| `qtyOnBackOrder` | Real | Order lines whose status is On Order (4). |
| `qtyCurrentLevel` | Real | qtyAvailable + qtyOnOrder - qtyOnBackOrder. |
| `qtyBelowTarget` | Real | targetLevel - qtyCurrentLevel. |
| `qtyToReorder` | Real | Access Inventory IIf chain: 0 when not below target, else max(belowTarget, minReorderQuantity). |
