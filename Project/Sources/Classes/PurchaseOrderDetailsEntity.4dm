// cs.PurchaseOrderDetailsEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "POLine "+String(This.id)

// purchaseOrderLabel — label of the related PurchaseOrders record ("" when Null)
Function get purchaseOrderLabel() : Text
	If (This.purchaseOrder=Null)
		return ""
	End if
	return This.purchaseOrder.label

// productLabel — label of the related Products record ("" when Null)
Function get productLabel() : Text
	If (This.product=Null)
		return ""
	End if
	return This.product.label

// inventoryTransactionLabel — label of the related InventoryTransactions record ("" when Null)
Function get inventoryTransactionLabel() : Text
	If (This.inventoryTransaction=Null)
		return ""
	End if
	return This.inventoryTransaction.label
