// Invoices — btnSave object method.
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
	$fk:=NWGetDropdown(Form.dd_orderId)
	If ($fk=Null)
		$e.order:=Null
	Else
		$e.order:=ds.Orders.get($fk)
	End if
	If (Form.isNew=True)
		$m:=ds.Invoices.all().max("invoiceId")
		If ($m=Null)
		$m:=0
	End if
		$e.invoiceId:=$m+1
	End if
	$status:=$e.save()
	If ($status.success)
		Form.rows:=ds.Invoices.all().orderBy("invoiceId")
		$keep:=$e.invoiceId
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
	Else
		ALERT("Save failed")
	End if
End if
