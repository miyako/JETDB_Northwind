// Inventory — form method (Access "Inventory query" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.rows:=ds.Products.all().orderBy("id")
		Form.isNew:=True
		Form.selected:=ds.Products.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
			If (Form.selected=Null)
				Form.isNew:=True
				Form.selected:=ds.Products.new()
			Else
				Form.isNew:=False
			End if
		End if
End case
