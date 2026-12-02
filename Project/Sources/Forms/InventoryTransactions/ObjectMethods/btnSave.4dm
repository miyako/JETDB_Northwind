// Inventory Transactions — btnSave object method.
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
	$fk:=NWGetDropdown(Form.dd_transactionType)
	If ($fk=Null)
		$e.transactionType:=Null
	Else
		$e.transactionType:=ds.InventoryTransactionTypes.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_productId)
	If ($fk=Null)
		$e.product:=Null
	Else
		$e.product:=ds.Products.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_purchaseOrderId)
	If ($fk=Null)
		$e.purchaseOrder:=Null
	Else
		$e.purchaseOrder:=ds.PurchaseOrders.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_customerOrderId)
	If ($fk=Null)
		$e.customerOrder:=Null
	Else
		$e.customerOrder:=ds.Orders.get($fk)
	End if
	If (Form.isNew=True)
		$m:=ds.InventoryTransactions.all().max("transactionId")
		If ($m=Null)
		$m:=0
	End if
		$e.transactionId:=$m+1
	End if
	$status:=$e.save()
	If ($status.success)
		Form.rows:=ds.InventoryTransactions.all().orderBy("transactionId")
		$keep:=$e.transactionId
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
	Else
		ALERT("Save failed")
	End if
End if
