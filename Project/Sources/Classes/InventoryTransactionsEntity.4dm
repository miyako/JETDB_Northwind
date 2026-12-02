// cs.InventoryTransactionsEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "Txn "+String(This.transactionId)

// transactionTypeLabel — label of the related InventoryTransactionTypes record ("" when Null)
Function get transactionTypeLabel() : Text
	If (This.transactionType=Null)
		return ""
	End if
	return This.transactionType.label

// productLabel — label of the related Products record ("" when Null)
Function get productLabel() : Text
	If (This.product=Null)
		return ""
	End if
	return This.product.label

// purchaseOrderLabel — label of the related PurchaseOrders record ("" when Null)
Function get purchaseOrderLabel() : Text
	If (This.purchaseOrder=Null)
		return ""
	End if
	return This.purchaseOrder.label

// customerOrderLabel — label of the related Orders record ("" when Null)
Function get customerOrderLabel() : Text
	If (This.customerOrder=Null)
		return ""
	End if
	return This.customerOrder.label
