// cs.Products — dataclass-level query API (ORDA data model class).
// Business logic lives here so callers write ds.Products.method(...) —
// see the Relations form for the showcase.
Class extends DataClass

// Products whose name contains keyword $kw — % contains-keyword comparator.
Function named($kw : Text) -> $r : Variant
	return This.query("productName % :1"; $kw).orderBy("productName")
