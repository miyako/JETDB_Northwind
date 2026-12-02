<!-- Purchase Order Details — browser form ported from the Access 'Purchase Order Details' form. -->

## Description

Master/detail browser over `ds.PurchaseOrderDetails`. The list box is bound to `Form.rows` (an ORDA entity selection ordered by primary key) and `Form.selected` holds the entity being edited — `ds.PurchaseOrderDetails.new()` for a new record. Foreign-key fields use object dropdowns (`Form.dd_<field>`, synced by `NWSetDropdown`/`NWGetDropdown`); Save persists via `entity.save()`, Delete via `entity.drop()`. Object methods (New / Save / Delete / Refresh) live in `ObjectMethods/`.
