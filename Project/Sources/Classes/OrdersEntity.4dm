// cs.OrdersEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "Order "+String(This.orderId)

// employeeLabel — label of the related Employees record ("" when Null)
Function get employeeLabel() : Text
	If (This.employee=Null)
		return ""
	End if
	return This.employee.label

// customerLabel — label of the related Customers record ("" when Null)
Function get customerLabel() : Text
	If (This.customer=Null)
		return ""
	End if
	return This.customer.label

// shipperLabel — label of the related Shippers record ("" when Null)
Function get shipperLabel() : Text
	If (This.shipper=Null)
		return ""
	End if
	return This.shipper.label

// taxStatusLabel — label of the related OrdersTaxStatus record ("" when Null)
Function get taxStatusLabel() : Text
	If (This.taxStatus=Null)
		return ""
	End if
	return This.taxStatus.label

// statusLabel — label of the related OrdersStatus record ("" when Null)
Function get statusLabel() : Text
	If (This.status=Null)
		return ""
	End if
	return This.status.label

// orderSubtotal — SUM(quantity*unitPrice*(1-discount)) over order lines
Function get orderSubtotal() : Real
	var $s : Real
	var $d
	For each ($d; This.orderOrderDetails)
		$s:=$s+NWNum($d.quantity)*NWNum($d.unitPrice)*(1-NWNum($d.discount))
	End for each
	return $s

// orderTotal — subtotal + shipping + taxes (Access "Order Price Totals")
Function get orderTotal() : Real
	return This.orderSubtotal+NWNum(This.shippingFee)+NWNum(This.taxes)

// orderYear / orderQuarter — Sales Analysis grouping (Access "Sales Analysis")
Function get orderYear() : Integer
	If (This.orderDate=Null)
		return 0
	End if
	return Year of(This.orderDate)

Function get orderQuarter() : Integer
	If (This.orderDate=Null)
		return 0
	End if
	return Int((Month of(This.orderDate)-1)/3)+1

// orderLineCount — number of lines on this order (orderOrderDetails)
Function get orderLineCount() : Integer
	return This.orderOrderDetails.length

// invoiceCount — number of invoices issued for this order
Function get invoiceCount() : Integer
	return This.orderInvoices.length

// customerCountry — chained N-to-1 path: order -> customer -> country
Function get customerCountry() : Text
	If (This.customer=Null)
		return ""
	End if
	If (This.customer.country=Null)
		return ""
	End if
	return This.customer.country
