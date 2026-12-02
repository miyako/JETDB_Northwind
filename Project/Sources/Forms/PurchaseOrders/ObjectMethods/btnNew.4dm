// Purchase Orders — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.PurchaseOrders.new()
	NWSetDropdown(Form.dd_supplierId; Null)
	NWSetDropdown(Form.dd_createdById; Null)
	NWSetDropdown(Form.dd_statusId; Null)
	NWSetDropdown(Form.dd_approvedById; Null)
	NWSetDropdown(Form.dd_submittedById; Null)
End if
