<!-- Database startup: seed the sample data, then open the Home window. -->

## Description

Runs `SeedData` (idempotent — only fills an empty database) followed by `Start`, which opens the Home switchboard in a worker so startup never blocks.

## Example

```4d
SeedData
Start
```
