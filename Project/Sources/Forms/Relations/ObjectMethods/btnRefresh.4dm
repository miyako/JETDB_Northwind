// Relations — Refresh: re-run the relation showcase queries.
If (FORM Event.code=On Clicked)
	Form.q0:=NWQueryOrdersByCountry("USA")
	Form.q1:=NWQueryChainedOrders(50)
	Form.q2:=NWQueryCustomersWithOrders(2006)
	Form.q3:=NWQueryOrderLinesByYear(2006)
End if
