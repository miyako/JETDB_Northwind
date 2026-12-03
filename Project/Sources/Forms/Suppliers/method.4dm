// Suppliers — form method (Access "Suppliers" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.rows:=ds.Suppliers.all().orderBy("id")
		Form.rel0:=ds.PurchaseOrders.query("purchaseOrderId = -1")
		Form.isNew:=True
		Form.selected:=ds.Suppliers.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
			If (Form.selected=Null)
				Form.isNew:=True
				Form.selected:=ds.Suppliers.new()
			Else
				Form.isNew:=False
			End if
			If (Form.isNew)
				Form.rel0:=ds.PurchaseOrders.query("purchaseOrderId = -1")
			Else
				Form.rel0:=Form.selected.supplierPurchaseOrders
			End if
		End if
End case
