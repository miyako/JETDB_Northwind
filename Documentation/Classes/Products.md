<!-- cs.Products — dataclass-level query API (Class extends DataClass). -->

## Description

`cs.Products` extends `DataClass`: business-logic query methods published on `ds.Products`, so callers write `ds.Products.method(...)` instead of hand-written `.query()` strings. Relation paths, chaining, projections and advanced query syntax live here; the Relations form exercises every method.

| Method | Parameters | Description |
|---|---|---|
| `named(kw: Text)` | $kw : Text | Products whose name contains keyword $kw — % contains-keyword comparator. |
