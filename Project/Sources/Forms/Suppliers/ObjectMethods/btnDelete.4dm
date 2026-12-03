// Suppliers — btnDelete object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the record before deleting it")
	Else
		CONFIRM("Delete this record?")
		If (OK#1)
			Form.selected.drop()
			LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
			Form.rows:=ds.Suppliers.all().orderBy("id")
			Form.isNew:=True
			Form.selected:=ds.Suppliers.new()
			If (Form.isNew)
				Form.rel0:=ds.PurchaseOrders.query("purchaseOrderId = -1")
			Else
				Form.rel0:=Form.selected.supplierPurchaseOrders
			End if
		End if
	End if
End if
