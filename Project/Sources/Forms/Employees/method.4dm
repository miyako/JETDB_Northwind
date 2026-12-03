// Employees — form method (Access "Employees" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.rows:=ds.Employees.all().orderBy("id")
		Form.rel0:=ds.Orders.query("orderId = -1")
		Form.isNew:=True
		Form.selected:=ds.Employees.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
			If (Form.selected=Null)
				Form.isNew:=True
				Form.selected:=ds.Employees.new()
			Else
				Form.isNew:=False
			End if
			If (Form.isNew)
				Form.rel0:=ds.Orders.query("orderId = -1")
			Else
				Form.rel0:=Form.selected.employeeOrders
			End if
		End if
End case
