// CIAll — headless CI entry point (tool4d --startup-method=CIAll).
// Seeds the database, runs assertions on schema + computed attributes,
// reports via LOG EVENT (stdout) and quits. Dialog commands are forbidden
// under tool4d, so results go to stderr/stdout markers, not ALERT.
ON ERR CALL("CIDumpError"; ek local)

SeedData

var $fails : Integer
var $p
var $o
var $d

$fails:=0

$p:=ds.Products.query("productName = :1"; "Northwind Traders Chai").first()
If (($p=Null) || ($p.qtyOnHand<=0) || ($p.qtyToReorder<0))
	$fails:=$fails+1
End if

$o:=ds.Orders.all().first()
If ($o=Null)
	$fails:=$fails+1
Else
	If ($o.orderTotal<=0)
		$fails:=$fails+1
	End if
End if

$d:=ds.OrderDetails.query("order.orderId = :1"; 30)
If ($d.length<1)
	$fails:=$fails+1
End if

// end-to-end: create an order + line, then invoice it via NWOrderAction
var $no : Integer
var $ne
var $nd
var $st : Object
var $st2 : Object
var $r : Object

$no:=ds.Orders.all().max("orderId")+1
$ne:=ds.Orders.new()
$ne.orderId:=$no
$ne.customer:=ds.Customers.all().first()
$ne.orderDate:=Current date
$ne.status:=ds.OrdersStatus.query("statusName = :1"; "New").first()
$st:=$ne.save()
If ($st.success)
	$nd:=ds.OrderDetails.new()
	$nd.id:=ds.OrderDetails.all().max("id")+1
	$nd.order:=$ne
	$nd.product:=ds.Products.all().first()
	$nd.quantity:=2
	$nd.unitPrice:=10
	$st2:=$nd.save()
	If ($st2.success)
		$r:=NWOrderAction($no; "invoice")
		LOG EVENT(Into system standard outputs; "CI order action: "+$r.message)
		If ($r.success=False)
			$fails:=$fails+1
		End if
	Else
		$fails:=$fails+1
	End if
Else
	$fails:=$fails+1
End if

// relation showcase: datamodel-class methods, aggregates, edge-case syntax
var $q
var $c
$q:=ds.Orders.forCustomerCountry("USA")
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Orders.containingProductsAbove(50)
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Customers.withOrdersInYear(2006)
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.OrderDetails.forOrderYear(2006)
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Orders.unshipped()
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Orders.containingProducts("NWTB-34";"NWTDFN-80")
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Orders.withStatuses(New collection(0;1))
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Products.named("chai")
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$q:=ds.Orders.withLargeQuantities(10)
If (($q=Null)||($q.length<1))
	$fails:=$fails+1
End if
$c:=ds.Customers.all().first()
If (($c=Null)||($c.orderCount<0)||($c.lifetimeSales<0))
	$fails:=$fails+1
End if
$q:=ds.Orders.newSelection()
If ($q=Null)
	$fails:=$fails+1
End if
LOG EVENT(Into system standard outputs; "relations: USA="+String(ds.Orders.forCustomerCountry("USA").length)+" chained="+String(ds.Orders.containingProductsAbove(50).length)+" cust2006="+String(ds.Customers.withOrdersInYear(2006).length)+" lines2006="+String(ds.OrderDetails.forOrderYear(2006).length)+" unshipped="+String(ds.Orders.unshipped().length)+" both="+String(ds.Orders.containingProducts("NWTB-34";"NWTDFN-80").length)+" statuses="+String(ds.Orders.withStatuses(New collection(0;1)).length)+" chai="+String(ds.Products.named("chai").length)+" largeqty="+String(ds.Orders.withLargeQuantities(10).length))

LOG EVENT(Into system standard outputs; "CI checks fails="+String($fails))
If ($fails=0)
	LOG EVENT(Into system standard outputs; "CI PASS")
Else
	LOG EVENT(Into system standard outputs; "CI FAIL")
End if
QUIT 4D
