// Products — btnDelete object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the record before deleting it")
	Else
		CONFIRM("Delete this record?")
		If (OK#1)
			Form.selected.drop()
			LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
			Form.rows:=ds.Products.all().orderBy("id")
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
	End if
End if
