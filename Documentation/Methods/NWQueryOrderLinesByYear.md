<!-- Order lines whose order falls in a year (multi-level query path). -->

## Description

Showcases a two-level attribute path inside `.query()`: `order.orderDate` goes OrderDetails -> order (N-to-1) -> orderDate. Used by the Relations form's fourth pane.

NWQueryOrderLinesByYear(year) -> lines : Variant

| Parameter | Type | in/out | Description |
|---|---|---|---|
| year | Integer | in | Calendar year, e.g. 2006 |
