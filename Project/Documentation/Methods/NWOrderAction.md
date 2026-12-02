<!-- Port of the Access order workflow: invoice, ship, close or cancel an order. -->

## Description

Replaces the VBA in `CustomerOrders.bas` / `Form_Order Details`. `"invoice"` creates an Invoices row whose amount is `SUM(quantity*unitPrice*(1-discount)) + shippingFee + taxes` and moves the order status to Invoiced; `"ship"` sets shippedDate and status Shipped; `"close"` requires Shipped and sets Closed; `"cancel"` cancels an order that is not yet invoiced. Returns `{success; message}` — callers display `message` on failure.

NWOrderAction(orderId; action) -> result : Object

| Parameter | Type | in/out | Description |
|---|---|---|---|
| orderId | Integer | in | Orders.orderId primary key |
| action | Text | in | "invoice", "ship", "close" or "cancel" |
