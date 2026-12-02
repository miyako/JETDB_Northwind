// Order Details — form method (Access "Order Details" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.dd_orderId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Orders.all())
			Form.dd_orderId.values.push($r.label)
			Form.dd_orderId.ids.push($r.orderId)
		End for each
		Form.dd_productId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Products.all())
			Form.dd_productId.values.push($r.label)
			Form.dd_productId.ids.push($r.id)
		End for each
		Form.dd_statusId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.OrderDetailsStatus.all())
			Form.dd_statusId.values.push($r.label)
			Form.dd_statusId.ids.push($r.statusId)
		End for each
		Form.dd_purchaseOrderId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.PurchaseOrders.all())
			Form.dd_purchaseOrderId.values.push($r.label)
			Form.dd_purchaseOrderId.ids.push($r.purchaseOrderId)
		End for each
		Form.dd_inventoryId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.InventoryTransactions.all())
			Form.dd_inventoryId.values.push($r.label)
			Form.dd_inventoryId.ids.push($r.transactionId)
		End for each
		If (Value type(Form.filterValue)=Is longint)
			Form.rows:=ds.OrderDetails.query("order.orderId = :1"; Form.filterValue).orderBy("id")
		Else
			Form.rows:=ds.OrderDetails.all().orderBy("id")
		End if
		Form.isNew:=True
		Form.selected:=ds.OrderDetails.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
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
End case
