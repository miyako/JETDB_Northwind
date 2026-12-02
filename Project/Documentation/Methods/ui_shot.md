<!-- GUI smoke-test endpoint: open a form with DIALOG, screenshot it, quit. -->

## Description

Requires the real 4D app — NOT tool4d and NOT `--headless`, because `DIALOG` is needed for `FORM SCREENSHOT`. Reads the user param `FormName:/path.png`, opens the form non-blocking, then `CALL FORM`s `ui_shot_capture` which requeues once (so the form renders a display cycle), writes the screenshot via `FORM SCREENSHOT` + `WRITE PICTURE FILE`, accepts and quits. Marked `invisible` so it does not appear in the method list.

| Parameter | Type | in/out | Description |
|---|---|---|---|
| user param | Text | in | "FormName:/absolute/path.png" — split on ':' |
