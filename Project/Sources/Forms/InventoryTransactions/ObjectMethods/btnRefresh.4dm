// Inventory Transactions — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.transactionId
	Else
		$keep:=Null
	End if
	Form.rows:=ds.InventoryTransactions.all().orderBy("transactionId")
	If ($keep#Null)
		Form.selected:=ds.InventoryTransactions.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.InventoryTransactions.new()
		Else
			Form.isNew:=False
		End if
		If (Form.selected.transactionType=Null)
			NWSetDropdown(Form.dd_transactionType; Null)
		Else
			NWSetDropdown(Form.dd_transactionType; Form.selected.transactionType.id)
		End if
		If (Form.selected.product=Null)
			NWSetDropdown(Form.dd_productId; Null)
		Else
			NWSetDropdown(Form.dd_productId; Form.selected.product.id)
		End if
		If (Form.selected.purchaseOrder=Null)
			NWSetDropdown(Form.dd_purchaseOrderId; Null)
		Else
			NWSetDropdown(Form.dd_purchaseOrderId; Form.selected.purchaseOrder.purchaseOrderId)
		End if
		If (Form.selected.customerOrder=Null)
			NWSetDropdown(Form.dd_customerOrderId; Null)
		Else
			NWSetDropdown(Form.dd_customerOrderId; Form.selected.customerOrder.orderId)
		End if
	End if
End if
