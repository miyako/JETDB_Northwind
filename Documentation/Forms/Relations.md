<!-- Relations — ORDA relation showcase form. -->

## Description

Four read-only list boxes, each bound to a `Form.qN` entity selection produced through relation attributes: a query path (`customer.country`), entity-selection chaining (`products -> productOrderDetails -> order`), a selection projection (`.customer`), and a multi-level query path (`order.orderDate`). Backed by the `NWQuery*` project methods; **Refresh** re-runs them.
