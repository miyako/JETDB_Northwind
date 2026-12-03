// Orders — btnSave object method.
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
	$fk:=NWGetDropdown(Form.dd_employeeId)
	If ($fk=Null)
		$e.employee:=Null
	Else
		$e.employee:=ds.Employees.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_customerId)
	If ($fk=Null)
		$e.customer:=Null
	Else
		$e.customer:=ds.Customers.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_shipperId)
	If ($fk=Null)
		$e.shipper:=Null
	Else
		$e.shipper:=ds.Shippers.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_taxStatusId)
	If ($fk=Null)
		$e.taxStatus:=Null
	Else
		$e.taxStatus:=ds.OrdersTaxStatus.get($fk)
	End if
	$fk:=NWGetDropdown(Form.dd_statusId)
	If ($fk=Null)
		$e.status:=Null
	Else
		$e.status:=ds.OrdersStatus.get($fk)
	End if
	If (Form.isNew=True)
		$m:=ds.Orders.all().max("orderId")
		If ($m=Null)
		$m:=0
	End if
		$e.orderId:=$m+1
	End if
	$status:=$e.save()
	If ($status.success)
		Form.rows:=ds.Orders.all().orderBy("orderId")
		$keep:=$e.orderId
		Form.selected:=ds.Orders.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.Orders.new()
		Else
			Form.isNew:=False
		End if
		If (Form.selected.employee=Null)
			NWSetDropdown(Form.dd_employeeId; Null)
		Else
			NWSetDropdown(Form.dd_employeeId; Form.selected.employee.id)
		End if
		If (Form.selected.customer=Null)
			NWSetDropdown(Form.dd_customerId; Null)
		Else
			NWSetDropdown(Form.dd_customerId; Form.selected.customer.id)
		End if
		If (Form.selected.shipper=Null)
			NWSetDropdown(Form.dd_shipperId; Null)
		Else
			NWSetDropdown(Form.dd_shipperId; Form.selected.shipper.id)
		End if
		If (Form.selected.taxStatus=Null)
			NWSetDropdown(Form.dd_taxStatusId; Null)
		Else
			NWSetDropdown(Form.dd_taxStatusId; Form.selected.taxStatus.id)
		End if
		If (Form.selected.status=Null)
			NWSetDropdown(Form.dd_statusId; Null)
		Else
			NWSetDropdown(Form.dd_statusId; Form.selected.status.statusId)
		End if
		If (Form.isNew)
			Form.rel0:=ds.OrderDetails.query("id = -1")
		Else
			Form.rel0:=Form.selected.orderOrderDetails
		End if
		If (Form.isNew)
			Form.rel1:=ds.Invoices.query("invoiceId = -1")
		Else
			Form.rel1:=Form.selected.orderInvoices
		End if
	Else
		ALERT("Save failed")
	End if
End if
