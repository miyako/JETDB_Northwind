// Invoices — btnDelete object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the record before deleting it")
	Else
		CONFIRM("Delete this record?")
		If (OK#1)
			Form.selected.drop()
			LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
			Form.rows:=ds.Invoices.all().orderBy("invoiceId")
			Form.isNew:=True
			Form.selected:=ds.Invoices.new()
			NWSetDropdown(Form.dd_orderId; Null)
		End if
	End if
End if
