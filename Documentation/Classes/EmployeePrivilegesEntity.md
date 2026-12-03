<!-- cs.EmployeePrivilegesEntity — ORDA entity for the EmployeePrivileges table. -->

## Description

ORDA entity class for the Access `EmployeePrivileges` table. Stored attributes map 1:1 to the catalog fields; relation attributes hold related entities (never raw foreign keys).

`label` (Text) — display text used by foreign-key dropdowns and list columns.

| Relation attribute | Kind | Target |
|---|---|---|
| `employee` | entity (N→1) | Employees |
| `privilege` | entity (N→1) | Privileges |

| Computed attribute | Type | Description |
|---|---|---|
| `employeeLabel` | Text | Label of the related employee (Employees). |
| `privilegeLabel` | Text | Label of the related privilege (Privileges). |
