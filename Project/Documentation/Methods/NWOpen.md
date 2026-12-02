<!-- Open a browser form window, reusing an existing window of the same title. -->

## Description

Called by the Home switchboard buttons and `ui_open`. Looks through `WINDOW LIST` for a window of the same process whose title equals `p.title`; if found it is raised to the front, otherwise a new `Open form window` + non-blocking `DIALOG(...; *)` is created. `p.filterField`/`p.filterValue` optionally pre-filter `Form.rows` (`filterField` is `"orderId"` or `"purchaseOrderId\` — the Order Details / Purchase Order Details detail forms use it).

| Parameter | Type | in/out | Description |
|---|---|---|---|
| p | Object | in | {name; title; filterField?; filterValue?} |
