// Invoices — form method (Access "Invoices" port).
// Listbox is bound to an ORDA entity selection (Form.rows); the detail
// panel edits Form.selected directly. Save persists via entity.save().
Case of
	: (FORM Event.code=On Load)
		var $r
		Form.dd_orderId:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")
		For each ($r; ds.Orders.all())
			Form.dd_orderId.values.push($r.label)
			Form.dd_orderId.ids.push($r.orderId)
		End for each
		Form.rows:=ds.Invoices.all().orderBy("invoiceId")
		Form.isNew:=True
		Form.selected:=ds.Invoices.new()

	: (FORM Event.code=On Selection Change)
		If (FORM Event.objectName="lbRecords")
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
End case
