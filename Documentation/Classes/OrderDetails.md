<!-- cs.OrderDetails — dataclass-level query API (Class extends DataClass). -->

## Description

`cs.OrderDetails` extends `DataClass`: business-logic query methods published on `ds.OrderDetails`, so callers write `ds.OrderDetails.method(...)` instead of hand-written `.query()` strings. Relation paths, chaining, projections and advanced query syntax live here; the Relations form exercises every method.

| Method | Parameters | Description |
|---|---|---|
| `forOrderYear(year: Integer)` | $year : Integer | Order lines whose order falls in $year — multi-level path order.orderDate. |
