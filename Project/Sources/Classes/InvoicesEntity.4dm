// cs.InvoicesEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "Invoice "+String(This.invoiceId)

// orderLabel — label of the related Orders record ("" when Null)
Function get orderLabel() : Text
	If (This.order=Null)
		return ""
	End if
	return This.order.label
