// Order Details — btnSave object method.
If (FORM Event.code=On Clicked)
	var $e
	var $status : Object
	var $keep
	var $m
	$e:=Form.selected
	If ($e=Null)
		ALERT("Nothing to save")
		return
	End if
	var $fk
	$fk:=NWGetDropdown(Form.dd_orderId)
	If ($fk=Null)
		$e.order:=Null
	Else
		$e.order:=ds.Orders.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_productId)
	If ($fk=Null)
		$e.product:=Null
	Else
		$e.product:=ds.Products.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_statusId)
	If ($fk=Null)
		$e.status:=Null
	Else
		$e.status:=ds.OrderDetailsStatus.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_purchaseOrderId)
	If ($fk=Null)
		$e.purchaseOrder:=Null
	Else
		$e.purchaseOrder:=ds.PurchaseOrders.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_inventoryId)
	If ($fk=Null)
		$e.inventoryTransaction:=Null
	Else
		$e.inventoryTransaction:=ds.InventoryTransactions.get($fk)
	End if
	If (Form.isNew=True)
		$m:=ds.OrderDetails.all().max("id")
		If ($m=Null)
		$m:=0
	End if
		$e.id:=$m+1
	End if
	$status:=$e.save()
	If ($status.success)
		If (Value type(Form.filterValue)=Is longint)
			Form.rows:=ds.OrderDetails.query("order.orderId = :1"; Form.filterValue).orderBy("id")
		Else
			Form.rows:=ds.OrderDetails.all().orderBy("id")
		End if
		$keep:=$e.id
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
	Else
		ALERT("Save failed")
	End if
End if
