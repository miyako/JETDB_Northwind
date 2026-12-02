// cs.EmployeePrivilegesEntity — computed attributes ported from the Access
// Northwind sample (combo-column labels, Inventory query math,
// order extended/total price). Stored attributes come from the table.
Class extends Entity

// label — display text used by foreign-key dropdowns and list columns
Function get label() : Text
	return "#"+String(This.id)

// employeeLabel — label of the related Employees record ("" when Null)
Function get employeeLabel() : Text
	If (This.employee=Null)
		return ""
	End if
	return This.employee.label

// privilegeLabel — label of the related Privileges record ("" when Null)
Function get privilegeLabel() : Text
	If (This.privilege=Null)
		return ""
	End if
	return This.privilege.label
