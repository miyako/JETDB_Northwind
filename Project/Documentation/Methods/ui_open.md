<!-- GUI diagnostic: open a browser form via NWOpen (the Home button path). -->

## Description

Reads `--user-param "FormName:Window Title"` and calls `NWOpen(New object("name"; ...; "title"; ...))` — the exact call the Home switchboard buttons make — then writes the resulting `WINDOW LIST` size to `/tmp/uiopen_result.txt` for headless verification. Run with `--skip-onstartup` so `Start` does not also open Home.

| Parameter | Type | in/out | Description |
|---|---|---|---|
| user param | Text | in | "FormName:Window Title" |
