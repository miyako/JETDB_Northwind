// Invoices — btnRefresh object method.
If (FORM Event.code=On Clicked)
	var $keep
	If (Form.isNew=False)
		$keep:=Form.selected.invoiceId
	Else
		$keep:=Null
	End if
	Form.rows:=ds.Invoices.all().orderBy("invoiceId")
	If ($keep#Null)
		Form.selected:=ds.Invoices.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.Invoices.new()
		Else
			Form.isNew:=False
		End if
		If (Form.selected.order=Null)
			NWSetDropdown(Form.dd_orderId; Null)
		Else
			NWSetDropdown(Form.dd_orderId; Form.selected.order.orderId)
		End if
	End if
End if
