<!-- cs.Orders — dataclass-level query API (Class extends DataClass). -->

## Description

`cs.Orders` extends `DataClass`: business-logic query methods published on `ds.Orders`, so callers write `ds.Orders.method(...)` instead of hand-written `.query()` strings. Relation paths, chaining, projections and advanced query syntax live here; the Relations form exercises every method.

| Method | Parameters | Description |
|---|---|---|
| `forCustomerCountry(country: Text)` | $country : Text | Orders whose customer is in $country — query path customer.country (N-to-1). |
| `containingProductsAbove(minPrice: Real)` | $minPrice : Real | Orders containing a product priced >= $minPrice — entity-selection chaining products -> lines -> orders. |
| `unshipped(—)` | — | Orders with shippedDate = null — literal null in the query string. |
| `containingProducts(code1: Text; code2: Text)` | $code1 : Text; $code2 : Text | Orders containing BOTH products — {x} class index for many-to-many via the OrderDetails junction. |
| `withStatuses(statuses: Collection)` | $statuses : Collection | Orders whose statusId is in $statuses — IN comparator with a collection value. |
| `withLargeQuantities(qty: Real)` | $qty : Real | Orders having a line with quantity > $qty — .order projection on an OrderDetails selection (relation attribute as selection property). |
