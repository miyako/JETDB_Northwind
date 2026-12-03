// Relations — ORDA relation showcase.
// Each Form.qN is an entity selection produced through relation
// attributes: query paths, entity-selection chaining, projections.
Case of
	: (FORM Event.code=On Load)
		Form.q0:=NWQueryOrdersByCountry("USA")
		Form.q1:=NWQueryChainedOrders(50)
		Form.q2:=NWQueryCustomersWithOrders(2006)
		Form.q3:=NWQueryOrderLinesByYear(2006)
End case
