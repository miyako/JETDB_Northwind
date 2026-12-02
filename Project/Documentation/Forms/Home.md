<!-- Home switchboard — port of the Access Home form. -->

## Description

Dark full-window switchboard with one button per browser form (Customers … Suppliers) plus **Self Test** (`TestAll`). Buttons call `NWOpen`, which opens or reuses the target browser window; object methods live in `ObjectMethods/`.

## Example

```4d
NWOpen(New object("name"; "Orders"; "title"; "Orders"))
```
