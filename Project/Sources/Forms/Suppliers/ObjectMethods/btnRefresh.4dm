// Suppliers — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.id
	Else
		$keep:=Null
	End if
	Form.rows:=ds.Suppliers.all().orderBy("id")
	If ($keep#Null)
		Form.selected:=ds.Suppliers.get($keep)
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
End if
