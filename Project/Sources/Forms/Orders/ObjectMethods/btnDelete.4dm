// Orders — btnDelete object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the record before deleting it")
	Else
		CONFIRM("Delete this record?")
		If (OK#1)
			Form.selected.drop()
			LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
			Form.rows:=ds.Orders.all().orderBy("orderId")
			Form.isNew:=True
			Form.selected:=ds.Orders.new()
			NWSetDropdown(Form.dd_employeeId; Null)
			NWSetDropdown(Form.dd_customerId; Null)
			NWSetDropdown(Form.dd_shipperId; Null)
			NWSetDropdown(Form.dd_taxStatusId; Null)
			NWSetDropdown(Form.dd_statusId; Null)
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
End if
