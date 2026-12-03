#DECLARE($year : Integer) -> $result : Variant
// NWQueryCustomersWithOrders — customers who placed at least one order in
// $year. Relation projection on an entity selection: .customer maps the
// matching orders to their related customers, deduplicated.
var $from : Date
var $to : Date
$from:=NWDate(String($year)+"-01-01")
$to:=NWDate(String($year)+"-12-31")
return ds.Orders.query("orderDate >= :1 and orderDate <= :2"; $from; $to).customer.orderBy("company")
