// Inventory Transactions — form method (Access "Inventory Transactions" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.dd_transactionType:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.InventoryTransactionTypes.all())
			Form.dd_transactionType.values.push($r.label)
			Form.dd_transactionType.ids.push($r.id)
		End for each
		Form.dd_productId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Products.all())
			Form.dd_productId.values.push($r.label)
			Form.dd_productId.ids.push($r.id)
		End for each
		Form.dd_purchaseOrderId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.PurchaseOrders.all())
			Form.dd_purchaseOrderId.values.push($r.label)
			Form.dd_purchaseOrderId.ids.push($r.purchaseOrderId)
		End for each
		Form.dd_customerOrderId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Orders.all())
			Form.dd_customerOrderId.values.push($r.label)
			Form.dd_customerOrderId.ids.push($r.orderId)
		End for each
		Form.rows:=ds.InventoryTransactions.all().orderBy("transactionId")
		Form.isNew:=True
		Form.selected:=ds.InventoryTransactions.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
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
End case
