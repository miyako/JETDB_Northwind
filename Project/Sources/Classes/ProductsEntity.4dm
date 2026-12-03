// cs.ProductsEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return This.productName

// Inventory query math (Access "Inventory" + "Inventory *" sub-queries):
// type 1=Purchased adds, 2=Sold subtracts, 3=On Hold reduces availability.
Function get qtyPurchased() : Real
	var $s : Real
	var $t
	var $tt
	For each ($t; This.productInventoryTransactions)
		$tt:=$t.transactionType
		If ($tt.id=1)
			$s:=$s+NWNum($t.quantity)
		End if
	End for each
	return $s

Function get qtySold() : Real
	var $s : Real
	var $t
	var $tt
	For each ($t; This.productInventoryTransactions)
		$tt:=$t.transactionType
		If ($tt.id=2)
			$s:=$s+NWNum($t.quantity)
		End if
	End for each
	return $s

Function get qtyOnHold() : Real
	var $s : Real
	var $t
	var $tt
	For each ($t; This.productInventoryTransactions)
		$tt:=$t.transactionType
		If ($tt.id=3)
			$s:=$s+NWNum($t.quantity)
		End if
	End for each
	return $s

// qtyOnHand = purchased - sold; qtyAvailable = onHand - onHold
Function get qtyOnHand() : Real
	return This.qtyPurchased-This.qtySold

Function get qtyAvailable() : Real
	return This.qtyOnHand-This.qtyOnHold

// qtyOnOrder — PO detail lines not yet posted to inventory
Function get qtyOnOrder() : Real
	var $s : Real
	var $d
	For each ($d; This.productPurchaseOrderDetails)
		If ($d.postedToInventory=False)
			$s:=$s+NWNum($d.quantity)
		End if
	End for each
	return $s

// qtyOnBackOrder — order lines with statusId 4 ("On Order")
Function get qtyOnBackOrder() : Real
	var $s : Real
	var $d
	var $st
	For each ($d; This.productOrderDetails)
		$st:=$d.status
		If ($st.statusId=4)
			$s:=$s+NWNum($d.quantity)
		End if
	End for each
	return $s

Function get qtyCurrentLevel() : Real
	return This.qtyAvailable+This.qtyOnOrder-This.qtyOnBackOrder

Function get qtyBelowTarget() : Real
	return NWNum(This.targetLevel)-This.qtyCurrentLevel

// qtyToReorder — IIf chain from the Access Inventory query
Function get qtyToReorder() : Real
	var $below : Real
	var $min : Real
	$below:=This.qtyBelowTarget
	If ($below<=0)
		return 0
	End if
	$min:=NWNum(This.minReorderQuantity)
	If (($min>0) && ($below<$min))
		return $min
	End if
	return $below

// timesOrdered — number of order lines mentioning this product
Function get timesOrdered() : Integer
	return This.productOrderDetails.length
