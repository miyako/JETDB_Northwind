// Orders — btnAction_invoice object method.
If (FORM Event.code=On Clicked)
	var $r : Object
	var $keep
	If (Form.isNew=True)
		ALERT("Select a saved order first")
	Else
		$keep:=Form.selected.orderId
		$r:=NWOrderAction($keep; "invoice")
		ALERT($r.message)
		Form.rows:=ds.Orders.all().orderBy("orderId")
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
	End if
End if
