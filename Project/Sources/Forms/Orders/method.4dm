// Orders — form method (Access "Orders" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.dd_employeeId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Employees.all())
			Form.dd_employeeId.values.push($r.label)
			Form.dd_employeeId.ids.push($r.id)
		End for each
		Form.dd_customerId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Customers.all())
			Form.dd_customerId.values.push($r.label)
			Form.dd_customerId.ids.push($r.id)
		End for each
		Form.dd_shipperId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Shippers.all())
			Form.dd_shipperId.values.push($r.label)
			Form.dd_shipperId.ids.push($r.id)
		End for each
		Form.dd_taxStatusId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.OrdersTaxStatus.all())
			Form.dd_taxStatusId.values.push($r.label)
			Form.dd_taxStatusId.ids.push($r.id)
		End for each
		Form.dd_statusId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.OrdersStatus.all())
			Form.dd_statusId.values.push($r.label)
			Form.dd_statusId.ids.push($r.statusId)
		End for each
		Form.rows:=ds.Orders.all().orderBy("orderId")
		Form.rel0:=ds.OrderDetails.query("id = -1")
		Form.rel1:=ds.Invoices.query("invoiceId = -1")
		Form.isNew:=True
		Form.selected:=ds.Orders.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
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
End case
