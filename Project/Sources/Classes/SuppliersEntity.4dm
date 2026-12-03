// cs.SuppliersEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	If ((This.company#Null) && (This.company#""))
		return This.company
	End if
	If ((This.lastName#Null) && (This.firstName#Null))
		If ((This.lastName#"") && (This.firstName#""))
			return This.lastName+", "+This.firstName
		End if
	End if
	If (This.lastName#Null)
		If (This.lastName#"")
			return This.lastName
		End if
	End if
	If (This.firstName#Null)
		If (This.firstName#"")
			return This.firstName
		End if
	End if
	return ""

// purchaseOrderCount — number of POs issued to this supplier
Function get purchaseOrderCount() : Integer
	return This.supplierPurchaseOrders.length
