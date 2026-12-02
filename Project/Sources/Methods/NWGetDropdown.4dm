#DECLARE($dd : Object) -> $id : Variant
// NWGetDropdown — id behind the current selection of a dropdown descriptor,
// or Null when nothing is selected.

If ($dd.index>=0)
	return $dd.ids[$dd.index]
End if
return Null
