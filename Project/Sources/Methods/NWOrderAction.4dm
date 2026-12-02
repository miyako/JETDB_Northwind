#DECLARE($orderId : Integer; $action : Text) -> $result : Object
// NWOrderAction — port of the Access order workflow (CustomerOrders.bas /
// Form_Order Details). $action: "invoice" | "ship" | "close" | "cancel".
// Returns an object {success; message}.

var $o
var $status : Object
var $det
var $total : Real
var $inv
var $invStatus : Object
var $name : Text
var $m
var $dc

$o:=ds.Orders.get($orderId)
If ($o=Null)
	return New object("success"; False; "message"; "Order not found")
End if

// resolve status ids by name (Orders Status lookup table)
var $stNew; $stInvoiced; $stShipped; $stClosed : Integer
$stNew:=ds.OrdersStatus.query("statusName = :1"; "New").first().statusId
$stInvoiced:=ds.OrdersStatus.query("statusName = :1"; "Invoiced").first().statusId
$stShipped:=ds.OrdersStatus.query("statusName = :1"; "Shipped").first().statusId
$stClosed:=ds.OrdersStatus.query("statusName = :1"; "Closed").first().statusId

Case of
	: ($action="invoice")
		If (ds.Invoices.query("order.orderId = :1"; $orderId).length>0)
			return New object("success"; False; "message"; "Order already invoiced")
		End if
		// subtotal = SUM(quantity*unitPrice*(1-discount)) + shipping + taxes
		$total:=0
		For each ($det; ds.OrderDetails.query("order.orderId = :1"; $orderId))
			$dc:=$det.discount
			If ($dc=Null)
				$dc:=0
			End if
			If (($det.quantity#Null) && ($det.unitPrice#Null))
				$total:=$total+$det.quantity*$det.unitPrice*(1-$dc)
			End if
		End for each
		If ($total=0)
			return New object("success"; False; "message"; "Order does not contain line items")
		End if
		If ($o.shippingFee#Null)
			$total:=$total+$o.shippingFee
		End if
		If ($o.taxes#Null)
			$total:=$total+$o.taxes
		End if
		$inv:=ds.Invoices.new()
		$m:=ds.Invoices.all().max("invoiceId")
		If ($m=Null)
			$m:=0
		End if
		$inv.invoiceId:=$m+1
		$inv.order:=$o
		$inv.invoiceDate:=Current date
		$inv.amountDue:=$total
		$invStatus:=$inv.save()
		If ($invStatus.success=False)
			return New object("success"; False; "message"; "Invoice save failed")
		End if
		$o.status:=ds.OrdersStatus.get($stInvoiced)
		$status:=$o.save()
		return New object("success"; $status.success; "message"; "Invoiced order "+String($orderId)+" for "+String($total))
		
	: ($action="ship")
		If (ds.Invoices.query("order.orderId = :1"; $orderId).length=0)
			return New object("success"; False; "message"; "Order is not invoiced")
		End if
		$o.status:=ds.OrdersStatus.get($stShipped)
		$o.shippedDate:=Current date
		$status:=$o.save()
		return New object("success"; $status.success; "message"; "Order "+String($orderId)+" shipped")
		
	: ($action="close")
		If ($o.status=Null)
			return New object("success"; False; "message"; "Order must be shipped to close")
		Else
			If ($o.status.statusId#$stShipped)
				return New object("success"; False; "message"; "Order must be shipped to close")
			End if
		End if
		$o.status:=ds.OrdersStatus.get($stClosed)
		$status:=$o.save()
		return New object("success"; $status.success; "message"; "Order "+String($orderId)+" closed")
		
	: ($action="cancel")
		If (ds.Invoices.query("order.orderId = :1"; $orderId).length>0)
			return New object("success"; False; "message"; "Cannot cancel an invoiced order")
		End if
		If ($o.status=Null)
		Else
			If ($o.status.statusId>=$stShipped)
				return New object("success"; False; "message"; "Cannot cancel a shipped order")
			End if
		End if
		// delete details then order
		For each ($det; ds.OrderDetails.query("order.orderId = :1"; $orderId))
			$det.drop()
		End for each
		$o.drop()
		return New object("success"; True; "message"; "Order "+String($orderId)+" cancelled")
End case

return New object("success"; False; "message"; "Unknown action")
