// Purchase Orders — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.purchaseOrderId
	Else
		$keep:=Null
	End if
	Form.rows:=ds.PurchaseOrders.all().orderBy("purchaseOrderId")
	If ($keep#Null)
		Form.selected:=ds.PurchaseOrders.get($keep)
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
End if
