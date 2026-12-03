<!-- cs.InventoryTransactionTypesEntity — ORDA entity for the InventoryTransactionTypes table. -->

## Description

ORDA entity class for the Access `InventoryTransactionTypes` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `transactionTypeInventoryTransactionTypes` | entity selection (1→N) | InventoryTransactions |
