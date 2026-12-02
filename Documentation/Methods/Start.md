<!-- Open the Home switchboard window (non-blocking startup pattern). -->

## Description

Database startup method called by `onStartup` after `SeedData`. Runs in a worker on first call (`CALL WORKER`) so the UI is not blocked; the worker re-enters with params and opens `Home` via `Open form window` + `DIALOG(...; *)`. Before opening it scans `WINDOW LIST` for an existing window titled `"Northwind"` and just raises it, so the switchboard never opens twice.

| Parameter | Type | in/out | Description |
|---|---|---|---|
| params | Object (optional) | in | Form data passed to the Home form; empty on the worker path |
