// cs.Customers — dataclass-level query API (ORDA data model class).
// Business logic lives here so callers write ds.Customers.method(...) —
// see the Relations form for the showcase.
Class extends DataClass

// Customers who ordered in $year — relation projection .customer on an entity selection.
Function withOrdersInYear($year : Integer) -> $r : Variant
	var $from : Date
	var $to : Date
	$from:=NWDate(String($year)+"-01-01")
	$to:=NWDate(String($year)+"-12-31")
	return ds.Orders.query("orderDate >= :1 and orderDate <= :2"; $from; $to).customer.orderBy("company")
