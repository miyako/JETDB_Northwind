#DECLARE($p : Object)
// NWOpen — open a browser form window, reusing an existing window of the
// same title. $p: {name; title; filterField?; filterValue?}

var $window; $left; $top; $right; $bottom : Integer
var $data : Object
var $name : Text
var $title2 : Text

ARRAY LONGINT($windows; 0)
WINDOW LIST($windows)
var $i : Integer
For ($i; 1; Size of array($windows))
	$window:=$windows{$i}
	If (Window process($window)=Current process) && (Get window title($window)=$p.title)
		GET WINDOW RECT($left; $top; $right; $bottom; $window)
		SET WINDOW RECT($left; $top; $right; $bottom; $window)
		return
	End if
End for

$data:=New object()
If (Value type($p.filterField)=Is text) && ($p.filterField#"")
	$data.filterField:=$p.filterField
	$data.filterValue:=$p.filterValue
End if

$name:=$p.name
$title2:=$p.title
$window:=Open form window($name; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title2; $window)
DIALOG($name; $data; *)
