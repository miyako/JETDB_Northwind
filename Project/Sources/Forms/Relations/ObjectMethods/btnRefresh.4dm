// Relations — Refresh: re-run the relation showcase queries.
If (FORM Event.code=On Clicked)
	Form.q0:=ds.Orders.forCustomerCountry("USA")
	Form.q1:=ds.Orders.containingProductsAbove(50)
	Form.q2:=ds.Customers.withOrdersInYear(2006)
	Form.q3:=ds.OrderDetails.forOrderYear(2006)
	Form.q4:=ds.Orders.unshipped()
	Form.q5:=ds.Orders.containingProducts("NWTB-34";"NWTDFN-80")
	Form.q6:=ds.Orders.withStatuses(New collection(0;1))
	Form.q7:=ds.Products.named("chai")
	Form.q8:=ds.Orders.withLargeQuantities(10)
End if
