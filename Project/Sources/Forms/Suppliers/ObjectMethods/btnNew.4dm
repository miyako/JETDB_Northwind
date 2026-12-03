// Suppliers — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.Suppliers.new()
	If (Form.isNew)
		Form.rel0:=ds.PurchaseOrders.query("purchaseOrderId = -1")
	Else
		Form.rel0:=Form.selected.supplierPurchaseOrders
	End if
End if
