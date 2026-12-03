// Purchase Orders — btnSave object method.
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
	$fk:=NWGetDropdown(Form.dd_supplierId)
	If ($fk=Null)
		$e.supplier:=Null
	Else
		$e.supplier:=ds.Suppliers.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_createdById)
	If ($fk=Null)
		$e.createdBy:=Null
	Else
		$e.createdBy:=ds.Employees.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_statusId)
	If ($fk=Null)
		$e.status:=Null
	Else
		$e.status:=ds.PurchaseOrderStatus.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_approvedById)
	If ($fk=Null)
		$e.approvedBy:=Null
	Else
		$e.approvedBy:=ds.Employees.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_submittedById)
	If ($fk=Null)
		$e.submittedBy:=Null
	Else
		$e.submittedBy:=ds.Employees.get($fk)
	End if
	If (Form.isNew=True)
		$m:=ds.PurchaseOrders.all().max("purchaseOrderId")
		If ($m=Null)
		$m:=0
	End if
		$e.purchaseOrderId:=$m+1
	End if
	$status:=$e.save()
	If ($status.success)
		Form.rows:=ds.PurchaseOrders.all().orderBy("purchaseOrderId")
		$keep:=$e.purchaseOrderId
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
	Else
		ALERT("Save failed")
	End if
End if
