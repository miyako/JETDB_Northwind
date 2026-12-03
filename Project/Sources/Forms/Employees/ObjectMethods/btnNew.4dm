// Employees — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.Employees.new()
	If (Form.isNew)
		Form.rel0:=ds.Orders.query("orderId = -1")
	Else
		Form.rel0:=Form.selected.employeeOrders
	End if
End if
