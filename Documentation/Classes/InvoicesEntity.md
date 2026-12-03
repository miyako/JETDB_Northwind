<!-- cs.InvoicesEntity — ORDA entity for the Invoices table. -->

## Description

ORDA entity class for the Access `Invoices` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `order` | entity (N→1) | Orders |

| Computed attribute | Type | Description |
|---|---|---|
| `orderLabel` | Text | Label of the related order. |
