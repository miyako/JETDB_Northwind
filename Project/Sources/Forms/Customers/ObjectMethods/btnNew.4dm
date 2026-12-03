// Customers — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.Customers.new()
	If (Form.isNew)
		Form.rel0:=ds.Orders.query("orderId = -1")
	Else
		Form.rel0:=Form.selected.customerOrders
	End if
End if
