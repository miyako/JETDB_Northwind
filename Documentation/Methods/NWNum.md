<!-- Num() that tolerates Null (returns 0 instead of raising error 59). -->

## Description

`Num(Null)` raises `[59] 4D was expecting a text expression...`. Every computed attribute that reads a nullable numeric field (discount, shippingFee, taxes, targetLevel, ...) goes through this helper so a missing value behaves like 0, matching Access `Nz()` semantics.

NWNum(v) -> r : Real

| Parameter | Type | in/out | Description |
|---|---|---|---|
| v | number or Null | in | Value to convert; Null becomes 0 |
