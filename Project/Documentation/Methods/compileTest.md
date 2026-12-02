<!-- Whole-project compile check; writes the result JSON to compile.json. -->

## Description

Runs `Compile project` for `arm64_macOS_lib` + `x86_64_generic` and serialises the result to `/PACKAGE/compile.json`. Invoke with `tool4d --startup-method=compileTest --dataless --skip-onstartup`.

## Example

```4d
tool4d --project Project/JETDB_Northwind.4DProject \
  --startup-method=compileTest --dataless --skip-onstartup
```
