// cs.OrderDetails — dataclass-level query API (ORDA data model class).
// Business logic lives here so callers write ds.OrderDetails.method(...) —
// see the Relations form for the showcase.
Class extends DataClass

// Order lines whose order falls in $year — multi-level path order.orderDate.
Function forOrderYear($year : Integer) -> $r : Variant
	var $from : Date
	var $to : Date
	$from:=NWDate(String($year)+"-01-01")
	$to:=NWDate(String($year)+"-12-31")
	return This.query("order.orderDate >= :1 and order.orderDate <= :2"; $from; $to).orderBy("id")
