<!-- Relations — ORDA relation showcase form. -->

## Description

Nine read-only list boxes in two columns, each bound to a `Form.qN` entity selection produced by a `ds.<Table>` datamodel-class method (`Class extends DataClass`) — the business-logic layer published on the data store. Covered techniques: query path `customer.country`, entity-selection chaining `products -> productOrderDetails -> order`, selection projection `.customer`, multi-level path `order.orderDate`, literal `null`, `{x}` junction syntax, `IN` with a collection, and `%` keyword search. **Refresh** re-runs them.
