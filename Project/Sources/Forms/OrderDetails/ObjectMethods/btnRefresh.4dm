// Order Details — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.id
	Else
		$keep:=Null
	End if
	If (Value type(Form.filterValue)=Is longint)
		Form.rows:=ds.OrderDetails.query("order.orderId = :1"; Form.filterValue).orderBy("id")
	Else
		Form.rows:=ds.OrderDetails.all().orderBy("id")
	End if
	If ($keep#Null)
		Form.selected:=ds.OrderDetails.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.OrderDetails.new()
		Else
			Form.isNew:=False
		End if
		If (Form.selected.order=Null)
			NWSetDropdown(Form.dd_orderId; Null)
		Else
			NWSetDropdown(Form.dd_orderId; Form.selected.order.orderId)
		End if
		If (Form.selected.product=Null)
			NWSetDropdown(Form.dd_productId; Null)
		Else
			NWSetDropdown(Form.dd_productId; Form.selected.product.id)
		End if
		If (Form.selected.status=Null)
			NWSetDropdown(Form.dd_statusId; Null)
		Else
			NWSetDropdown(Form.dd_statusId; Form.selected.status.statusId)
		End if
		If (Form.selected.purchaseOrder=Null)
			NWSetDropdown(Form.dd_purchaseOrderId; Null)
		Else
			NWSetDropdown(Form.dd_purchaseOrderId; Form.selected.purchaseOrder.purchaseOrderId)
		End if
		If (Form.selected.inventoryTransaction=Null)
			NWSetDropdown(Form.dd_inventoryId; Null)
		Else
			NWSetDropdown(Form.dd_inventoryId; Form.selected.inventoryTransaction.transactionId)
		End if
	End if
End if
