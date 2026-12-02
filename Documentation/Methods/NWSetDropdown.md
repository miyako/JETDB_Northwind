<!-- Select the item whose id matches $id in an object-based dropdown descriptor. -->

## Description

Browser forms keep each foreign-key dropdown as an object `{values; ids; index; currentValue}` stored in `Form.dd_<field>`. This method finds the position of `id` inside `dd.ids` and updates `dd.index`/`dd.currentValue`; `-1`/`Null` clears the selection. Used on load, on selection change and after save.

| Parameter | Type | in/out | Description |
|---|---|---|---|
| dd | Object | in/out | Dropdown descriptor {values; ids; index; currentValue} |
| id | Integer or Null | in | Primary key to select |
