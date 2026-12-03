// cs.Orders — dataclass-level query API (ORDA data model class).
// Business logic lives here so callers write ds.Orders.method(...) —
// see the Relations form for the showcase.
Class extends DataClass

// Orders whose customer is in $country — query path customer.country (N-to-1).
Function forCustomerCountry($country : Text) -> $r : Variant
	return This.query("customer.country = :1"; $country).orderBy("orderId")

// Orders containing a product priced >= $minPrice — entity-selection chaining products -> lines -> orders.
Function containingProductsAbove($minPrice : Real) -> $r : Variant
	var $parts
	var $lines
	$parts:=ds.Products.query("listPrice >= :1"; $minPrice)
	$lines:=$parts.productOrderDetails
	return $lines.order.orderBy("orderId")

// Orders with shippedDate = null — literal null in the query string.
Function unshipped() -> $r : Variant
	return This.query("shippedDate = null").orderBy("orderId")

// Orders containing BOTH products — {x} class index for many-to-many via the OrderDetails junction.
Function containingProducts($code1 : Text; $code2 : Text) -> $r : Variant
	return This.query("orderOrderDetails.product.productCode = :1 and orderOrderDetails{2}.product.productCode = :2"; $code1; $code2).orderBy("orderId")

// Orders whose statusId is in $statuses — IN comparator with a collection value.
Function withStatuses($statuses : Collection) -> $r : Variant
	return This.query("statusId IN :1"; $statuses).orderBy("orderId")

// Orders having a line with quantity > $qty — .order projection on an OrderDetails selection (relation attribute as selection property).
Function withLargeQuantities($qty : Real) -> $r : Variant
	return ds.OrderDetails.query("quantity > :1"; $qty).order.orderBy("orderId")
