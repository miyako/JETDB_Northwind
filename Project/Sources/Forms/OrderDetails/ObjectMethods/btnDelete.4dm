// Order Details — btnDelete object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the record before deleting it")
	Else
		CONFIRM("Delete this record?")
		If (OK#1)
			Form.selected.drop()
			LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
			If (Value type(Form.filterValue)=Is longint)
				Form.rows:=ds.OrderDetails.query("order.orderId = :1"; Form.filterValue).orderBy("id")
			Else
				Form.rows:=ds.OrderDetails.all().orderBy("id")
			End if
			Form.isNew:=True
			Form.selected:=ds.OrderDetails.new()
			NWSetDropdown(Form.dd_orderId; Null)
			NWSetDropdown(Form.dd_productId; Null)
			NWSetDropdown(Form.dd_statusId; Null)
			NWSetDropdown(Form.dd_purchaseOrderId; Null)
			NWSetDropdown(Form.dd_inventoryId; Null)
		End if
	End if
End if
