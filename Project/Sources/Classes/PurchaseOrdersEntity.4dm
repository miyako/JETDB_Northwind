// cs.PurchaseOrdersEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "PO "+String(This.purchaseOrderId)

// supplierLabel — label of the related Suppliers record ("" when Null)
Function get supplierLabel() : Text
	If (This.supplier=Null)
		return ""
	End if
	return This.supplier.label

// createdByLabel — label of the related Employees record ("" when Null)
Function get createdByLabel() : Text
	If (This.createdBy=Null)
		return ""
	End if
	return This.createdBy.label

// statusLabel — label of the related PurchaseOrderStatus record ("" when Null)
Function get statusLabel() : Text
	If (This.status=Null)
		return ""
	End if
	return This.status.label

// approvedByLabel — label of the related Employees record ("" when Null)
Function get approvedByLabel() : Text
	If (This.approvedBy=Null)
		return ""
	End if
	return This.approvedBy.label

// submittedByLabel — label of the related Employees record ("" when Null)
Function get submittedByLabel() : Text
	If (This.submittedBy=Null)
		return ""
	End if
	return This.submittedBy.label

// lineCount — number of lines on this purchase order
Function get lineCount() : Integer
	return This.purchaseOrderPurchaseOrderDetails.length
