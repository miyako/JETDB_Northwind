// Purchase Orders — form method (Access "Purchase Orders" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.dd_supplierId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Suppliers.all())
			Form.dd_supplierId.values.push($r.label)
			Form.dd_supplierId.ids.push($r.id)
		End for each
		Form.dd_createdById:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Employees.all())
			Form.dd_createdById.values.push($r.label)
			Form.dd_createdById.ids.push($r.id)
		End for each
		Form.dd_statusId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.PurchaseOrderStatus.all())
			Form.dd_statusId.values.push($r.label)
			Form.dd_statusId.ids.push($r.statusId)
		End for each
		Form.dd_approvedById:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Employees.all())
			Form.dd_approvedById.values.push($r.label)
			Form.dd_approvedById.ids.push($r.id)
		End for each
		Form.dd_submittedById:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Employees.all())
			Form.dd_submittedById.values.push($r.label)
			Form.dd_submittedById.ids.push($r.id)
		End for each
		Form.rows:=ds.PurchaseOrders.all().orderBy("purchaseOrderId")
		Form.rel0:=ds.PurchaseOrderDetails.query("id = -1")
		Form.isNew:=True
		Form.selected:=ds.PurchaseOrders.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
			If (Form.selected=Null)
				Form.isNew:=True
				Form.selected:=ds.PurchaseOrders.new()
			Else
				Form.isNew:=False
			End if
			If (Form.selected.supplier=Null)
				NWSetDropdown(Form.dd_supplierId; Null)
			Else
				NWSetDropdown(Form.dd_supplierId; Form.selected.supplier.id)
			End if
			If (Form.selected.createdBy=Null)
				NWSetDropdown(Form.dd_createdById; Null)
			Else
				NWSetDropdown(Form.dd_createdById; Form.selected.createdBy.id)
			End if
			If (Form.selected.status=Null)
				NWSetDropdown(Form.dd_statusId; Null)
			Else
				NWSetDropdown(Form.dd_statusId; Form.selected.status.statusId)
			End if
			If (Form.selected.approvedBy=Null)
				NWSetDropdown(Form.dd_approvedById; Null)
			Else
				NWSetDropdown(Form.dd_approvedById; Form.selected.approvedBy.id)
			End if
			If (Form.selected.submittedBy=Null)
				NWSetDropdown(Form.dd_submittedById; Null)
			Else
				NWSetDropdown(Form.dd_submittedById; Form.selected.submittedBy.id)
			End if
			If (Form.isNew)
				Form.rel0:=ds.PurchaseOrderDetails.query("id = -1")
			Else
				Form.rel0:=Form.selected.purchaseOrderPurchaseOrderDetails
			End if
		End if
End case
