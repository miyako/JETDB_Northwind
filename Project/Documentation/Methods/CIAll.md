<!-- Headless CI entry point (tool4d --startup-method=CIAll). -->

## Description

Runs `SeedData`, then assertions on schema, computed attributes and the order workflow (`NWOrderAction(...; "invoice")` on a freshly created order). Reports `CI PASS` / `CI FAIL` plus per-check lines via `LOG EVENT(Into system standard outputs)` — the only channel visible under tool4d — and quits. `ON ERR CALL("CIDumpError")` converts any runtime error into a `CI ERROR in <method>:<line> (<code>)` line instead of a blocking dialog.

## Example

```4d
tool4d --project Project/JETDB_Northwind.4DProject \
  --data /tmp/nw.4dd --create-data --skip-onstartup \
  --startup-method CIAll
```
