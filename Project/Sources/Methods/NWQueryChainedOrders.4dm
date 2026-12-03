#DECLARE($minPrice : Real) -> $result : Variant
// NWQueryChainedOrders — orders containing at least one product whose
// listPrice >= $minPrice. Entity-selection chaining: products ->
// productOrderDetails (1-to-N) -> .order (N-to-1) collapses back to a
// deduplicated Orders selection.
var $parts
var $lines
$parts:=ds.Products.query("listPrice >= :1"; $minPrice)
$lines:=$parts.productOrderDetails
return $lines.order.orderBy("orderId")
