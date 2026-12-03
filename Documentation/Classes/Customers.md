<!-- cs.Customers — dataclass-level query API (Class extends DataClass). -->

## Description

`cs.Customers` extends `DataClass`: business-logic query methods published on `ds.Customers`, so callers write `ds.Customers.method(...)` instead of hand-written `.query()` strings. Relation paths, chaining, projections and advanced query syntax live here; the Relations form exercises every method.

| Method | Parameters | Description |
|---|---|---|
| `withOrdersInYear(year: Integer)` | $year : Integer | Customers who ordered in $year — relation projection .customer on an entity selection. |
