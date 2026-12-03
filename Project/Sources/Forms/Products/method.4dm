// Products — form method (Access "Products" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.rows:=ds.Products.all().orderBy("id")
		Form.rel0:=ds.OrderDetails.query("id = -1")
		Form.rel1:=ds.InventoryTransactions.query("transactionId = -1")
		Form.isNew:=True
		Form.selected:=ds.Products.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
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
End case
