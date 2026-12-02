// Order Details — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.OrderDetails.new()
	NWSetDropdown(Form.dd_orderId; Null)
	NWSetDropdown(Form.dd_productId; Null)
	NWSetDropdown(Form.dd_statusId; Null)
	NWSetDropdown(Form.dd_purchaseOrderId; Null)
	NWSetDropdown(Form.dd_inventoryId; Null)
End if
