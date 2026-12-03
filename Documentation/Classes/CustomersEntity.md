<!-- cs.CustomersEntity — ORDA entity for the Customers table. -->

## Description

ORDA entity class for the Access `Customers` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `customerCustomers` | entity selection (1→N) | Orders |

| Computed attribute | Type | Description |
|---|---|---|
| `orderCount` | Integer | Number of orders (customerOrders 1-to-N). |
| `lifetimeSales` | Real | Sum of orderTotal over the customer's orders. |
