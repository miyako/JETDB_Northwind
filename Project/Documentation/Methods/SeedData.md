<!-- Load the Microsoft Access Northwind sample data into the database. -->

## Description

Idempotent: returns immediately when `ds.Orders` is non-empty, so it is safe to run from `onStartup` on every launch. Rows come from the CSV export of `northwind.accdb` produced by jetdb (see `tools/` and the README); date/datetime text goes through `NWDate`, relation attributes are assigned entity objects (never raw foreign keys), and multi-value Access columns (`Supplier IDs`, `Attachments`, `VersionHistory_*`) are skipped. Any row that fails `save()` is counted and reported on stderr.

## Example

```4d
SeedData
```
