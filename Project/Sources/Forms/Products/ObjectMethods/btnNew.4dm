// Products — btnNew object method.
If (FORM Event.code=On Clicked)
	LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
	Form.isNew:=True
	Form.selected:=ds.Products.new()
	If (Form.isNew)
		Form.rel0:=ds.OrderDetails.query("id = -1")
	Else
		Form.rel0:=Form.selected.productOrderDetails
	End if
	If (Form.isNew)
		Form.rel1:=ds.InventoryTransactions.query("transactionId = -1")
	Else
		Form.rel1:=Form.selected.productInventoryTransactions
	End if
End if
