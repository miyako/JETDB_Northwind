<!-- Return the id behind the current selection of a dropdown descriptor. -->

## Description

Inverse of `NWSetDropdown`: reads `dd.index` and returns `dd.ids[index]`, or Null when nothing is selected. Used by the save handlers to write the chosen foreign key onto `Form.selected`.

NWGetDropdown(dd) -> id : Variant

| Parameter | Type | in/out | Description |
|---|---|---|---|
| dd | Object | in | Dropdown descriptor {values; ids; index; currentValue} |
