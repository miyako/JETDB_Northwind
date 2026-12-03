// Products — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.id
	Else
		$keep:=Null
	End if
	Form.rows:=ds.Products.all().orderBy("id")
	If ($keep#Null)
		Form.selected:=ds.Products.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.Products.new()
		Else
			Form.isNew:=False
		End if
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
