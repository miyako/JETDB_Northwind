<!-- Orders — browser form ported from the Access 'Orders' form. -->

## Description

Master/detail browser over `ds.Orders`. The list box is bound to `Form.rows` (an ORDA entity selection ordered by primary key) and `Form.selected` holds the entity being edited — `ds.Orders.new()` for a new record. Foreign-key fields use object dropdowns (`Form.dd_<field>`, synced by `NWSetDropdown`/`NWGetDropdown`); Save persists via `entity.save()`, Delete via `entity.drop()`. Related-records panes at the bottom of the list column (`lbRelatedN` bound to `Form.relN`) show the 1-to-N relation selections of `Form.selected` — Order Lines via `orderOrderDetails`, Invoices via `orderInvoices`. Object methods (New / Save / Delete / Refresh, Details, Invoice, Ship, Close Order, Cancel Order) live in `ObjectMethods/`.
