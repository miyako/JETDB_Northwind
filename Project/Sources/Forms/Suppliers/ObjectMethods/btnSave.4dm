// Suppliers — btnSave object method.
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
	If (Form.isNew=True)
		$m:=ds.Suppliers.all().max("id")
		If ($m=Null)
		$m:=0
	End if
		$e.id:=$m+1
	End if
	$status:=$e.save()
	If ($status.success)
		Form.rows:=ds.Suppliers.all().orderBy("id")
		$keep:=$e.id
		Form.selected:=ds.Suppliers.get($keep)
		If (Form.selected=Null)
			Form.isNew:=True
			Form.selected:=ds.Suppliers.new()
		Else
			Form.isNew:=False
		End if
		If (Form.isNew)
			Form.rel0:=ds.PurchaseOrders.query("purchaseOrderId = -1")
		Else
			Form.rel0:=Form.selected.supplierPurchaseOrders
		End if
	Else
		ALERT("Save failed")
	End if
End if
