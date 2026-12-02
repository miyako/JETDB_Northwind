#DECLARE($s) -> $d : Variant
// NWDate — parse an Access-exported ISO date/datetime string
// ("YYYY-MM-DD" or "YYYY-MM-DD HH:MM:SS") into a 4D Date; empty -> Null.
// 4D Date(text) accepts "YYYY/MM/DD"; the time part is dropped
// (4D Date+Time does not combine; times are cosmetic in this dataset).

If (($s=Null) || ($s=""))
	return Null
End if
return Date(Substring($s; 1; 4)+"/"+Substring($s; 6; 2)+"/"+Substring($s; 9; 2))
