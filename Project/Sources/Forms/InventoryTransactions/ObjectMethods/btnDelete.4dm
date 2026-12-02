// Inventory Transactions — btnDelete object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the record before deleting it")
	Else
		CONFIRM("Delete this record?")
		If (OK#1)
			Form.selected.drop()
			LISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)
			Form.rows:=ds.InventoryTransactions.all().orderBy("transactionId")
			Form.isNew:=True
			Form.selected:=ds.InventoryTransactions.new()
			NWSetDropdown(Form.dd_transactionType; Null)
			NWSetDropdown(Form.dd_productId; Null)
			NWSetDropdown(Form.dd_purchaseOrderId; Null)
			NWSetDropdown(Form.dd_customerOrderId; Null)
		End if
	End if
End if
