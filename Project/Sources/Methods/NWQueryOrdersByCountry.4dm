#DECLARE($country : Text) -> $result : Variant
// NWQueryOrdersByCountry — orders whose customer is located in $country.
// The query path "customer.country" traverses the N-to-1 relation
// attribute Orders.customer -> Customers inside .query().
return ds.Orders.query("customer.country = :1"; $country).orderBy("orderId")
