<!-- CALL FORM target of ui_shot: screenshot the current form, accept, quit. -->

## Description

Runs inside the DIALOG'd form's context. The first call requeues itself (`Form.__shotHop`) so the screenshot happens after a full render cycle; the second call writes `Form.__screenshotPath` and `ACCEPT`s the dialog before `QUIT 4D`.
