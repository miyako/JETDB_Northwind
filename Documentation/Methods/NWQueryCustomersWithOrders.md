<!-- Customers who placed at least one order in a year (selection projection). -->

## Description

Showcases relation attributes as properties of an entity selection: `.customer` on the matching `Orders` selection returns a deduplicated `Customers` entity selection. Used by the Relations form's third pane.

NWQueryCustomersWithOrders(year) -> customers : Variant

| Parameter | Type | in/out | Description |
|---|---|---|---|
| year | Integer | in | Calendar year, e.g. 2006 |
