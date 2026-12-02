// cs.OrderDetailsEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "Line "+String(This.id)

// orderLabel — label of the related Orders record ("" when Null)
Function get orderLabel() : Text
	If (This.order=Null)
		return ""
	End if
	return This.order.label

// productLabel — label of the related Products record ("" when Null)
Function get productLabel() : Text
	If (This.product=Null)
		return ""
	End if
	return This.product.label

// statusLabel — label of the related OrderDetailsStatus record ("" when Null)
Function get statusLabel() : Text
	If (This.status=Null)
		return ""
	End if
	return This.status.label

// purchaseOrderLabel — label of the related PurchaseOrders record ("" when Null)
Function get purchaseOrderLabel() : Text
	If (This.purchaseOrder=Null)
		return ""
	End if
	return This.purchaseOrder.label

// inventoryTransactionLabel — label of the related InventoryTransactions record ("" when Null)
Function get inventoryTransactionLabel() : Text
	If (This.inventoryTransaction=Null)
		return ""
	End if
	return This.inventoryTransaction.label

// extendedPrice — quantity * unitPrice * (1 - discount) (Access "Order Details Extended")
Function get extendedPrice() : Real
	return NWNum(This.quantity)*NWNum(This.unitPrice)*(1-NWNum(This.discount))
