#DECLARE($v) -> $r : Real
// NWNum — Num() that tolerates Null (Num(Null) raises error 59).
If ($v=Null)
	return 0
End if
return Num($v)
