<!-- ON ERR target for CIAll; reports the failure on stdout. -->

## Description

tool4d discards runtime error dialogs, so this handler logs the error location (`Error method`, `Error line`, `Last errors[0]`) to standard outputs and disarms itself (`ON ERR CALL("")`) to avoid recursion.
