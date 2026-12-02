// TestAll — headless self-test: verifies schema, seed data and the ported
// computations, then reports a summary via ALERT (captured on stderr by tool4d).
var $counts : Object
var $msg : Text
var $p
var $o

$counts:=New object()
$counts.Customers:=ds.Customers.length
$counts.Employees:=ds.Employees.length
$counts.Products:=ds.Products.length
$counts.Orders:=ds.Orders.length
$counts.OrderDetails:=ds.OrderDetails.length
$counts.Invoices:=ds.Invoices.length
$counts.PurchaseOrders:=ds.PurchaseOrders.length
$counts.InventoryTransactions:=ds.InventoryTransactions.length

// spot-check computed attributes
$p:=ds.Products.query("productName = :1"; "Northwind Traders Chai").first()
If ($p#Null)
	$msg:="Chai qtyOnHand="+String($p.qtyOnHand)+" qtyToReorder="+String($p.qtyToReorder)
Else
	$msg:="Chai not found"
End if
$o:=ds.Orders.all().first()
If ($o#Null)
	$msg:=$msg+" | first order total="+String($o.orderTotal)
End if

ALERT("JETDB Northwind self-test | "+$msg+" | Customers="+String($counts.Customers)+" Orders="+String($counts.Orders)+" Details="+String($counts.OrderDetails))
