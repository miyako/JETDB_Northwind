<!-- cs.EmployeesEntity — ORDA entity for the Employees table. -->

## Description

ORDA entity class for the Access `Employees` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `employeeEmployees` | entity selection (1→N) | EmployeePrivileges |
| `employeeEmployees` | entity selection (1→N) | Orders |
| `createdByEmployees` | entity selection (1→N) | PurchaseOrders |
| `approvedByEmployees` | entity selection (1→N) | PurchaseOrders |
| `submittedByEmployees` | entity selection (1→N) | PurchaseOrders |

| Computed attribute | Type | Description |
|---|---|---|
| `orderCount` | Integer | Number of orders handled (employeeOrders 1-to-N). |
