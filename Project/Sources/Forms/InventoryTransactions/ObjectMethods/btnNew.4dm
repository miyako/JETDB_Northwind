// Inventory Transactions — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.InventoryTransactions.new()
	NWSetDropdown(Form.dd_transactionType; Null)
	NWSetDropdown(Form.dd_productId; Null)
	NWSetDropdown(Form.dd_purchaseOrderId; Null)
	NWSetDropdown(Form.dd_customerOrderId; Null)
End if
