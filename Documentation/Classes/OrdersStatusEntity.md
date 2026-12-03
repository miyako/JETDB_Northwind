<!-- cs.OrdersStatusEntity — ORDA entity for the OrdersStatus table. -->

## Description

ORDA entity class for the Access `OrdersStatus` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `statusOrdersStatus` | entity selection (1→N) | Orders |
