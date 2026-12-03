<!-- Orders whose customer is located in a given country (relation path in query). -->

## Description

Showcases ORDA relation attributes inside `.query()`: the path `customer.country` traverses the N-to-1 relation `Orders.customer -> Customers` without a join. Returns an `Orders` entity selection ordered by `orderId`. Used by the Relations form's first pane.

NWQueryOrdersByCountry(country) -> orders : Variant

| Parameter | Type | in/out | Description |
|---|---|---|---|
| country | Text | in | Customers.country value, e.g. "USA" |
