// Orders — btnDetails object method.
If (FORM Event.code=On Clicked)
	If (Form.isNew=True)
		ALERT("Save the order before viewing its details")
	Else
		NWOpen(New object("name"; "OrderDetails"; "title"; "Order Details — Order "+String(Form.selected.orderId); "filterField"; "orderId"; "filterValue"; Form.selected.orderId))
	End if
End if
