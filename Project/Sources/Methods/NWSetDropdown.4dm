#DECLARE($dd : Object; $id)
// NWSetDropdown — select the item whose id matches $id in an object-based
// dropdown descriptor {values; ids; index; currentValue}.

var $i : Integer
For ($i; 0; $dd.ids.length-1)
	If ($dd.ids[$i]=$id)
		$dd.index:=$i
		return
	End if
End for
$dd.index:=-1
