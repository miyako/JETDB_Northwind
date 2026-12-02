<!-- Parse an Access ISO date/datetime string into a 4D Date (empty -> Null). -->

## Description

Port of the date handling needed for the Access CSV export, whose date columns come out as `"YYYY-MM-DD"` or `"YYYY-MM-DD HH:MM:SS"` text. `Date("YYYY-MM-DD")` is not a valid 4D constructor, so the components are re-assembled as `YYYY/MM/DD`; the time part is dropped because 4D has no combined DateTime and the times are cosmetic in this dataset.

NWDate(s) -> d : Variant

| Parameter | Type | in/out | Description |
|---|---|---|---|
| s | Text or Null | in | ISO date or datetime text exported from Access |
