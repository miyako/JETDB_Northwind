// Suppliers — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.id
	Else
		$keep:=Null
	End if
	Form.rows:=ds.Suppliers.all().orderBy("id")
	If ($keep#Null)
		Form.selected:=ds.Suppliers.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.Suppliers.new()
		Else
			Form.isNew:=False
		End if
	End if
End if
