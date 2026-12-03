<!-- cs.ShippersEntity — ORDA entity for the Shippers table. -->

## Description

ORDA entity class for the Access `Shippers` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `shipperShippers` | entity selection (1→N) | Orders |

| Computed attribute | Type | Description |
|---|---|---|
| `orderCount` | Integer | Number of orders shipped (shipperOrders 1-to-N). |
