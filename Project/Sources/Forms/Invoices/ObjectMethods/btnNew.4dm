// Invoices — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.Invoices.new()
	NWSetDropdown(Form.dd_orderId; Null)
End if
