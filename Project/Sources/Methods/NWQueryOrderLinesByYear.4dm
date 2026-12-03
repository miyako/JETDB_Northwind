#DECLARE($year : Integer) -> $result : Variant
// NWQueryOrderLinesByYear — order lines whose order falls in $year.
// Multi-level path "order.orderDate" inside .query(): OrderDetails ->
// order (N-to-1) -> orderDate.
var $from : Date
var $to : Date
$from:=NWDate(String($year)+"-01-01")
$to:=NWDate(String($year)+"-12-31")
return ds.OrderDetails.query("order.orderDate >= :1 and order.orderDate <= :2"; $from; $to).orderBy("id")
