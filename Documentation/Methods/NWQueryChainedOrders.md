<!-- Orders containing at least one product above a price (entity-selection chaining). -->

## Description

Showcases chaining relation attributes across entity selections: `ds.Products.query(...)` -> `.productOrderDetails` (1-to-N) -> `.order` (N-to-1) collapses back to a deduplicated `Orders` entity selection. Used by the Relations form's second pane.

NWQueryChainedOrders(minPrice) -> orders : Variant

| Parameter | Type | in/out | Description |
|---|---|---|---|
| minPrice | Real | in | Minimum Products.listPrice |
