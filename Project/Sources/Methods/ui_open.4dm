//%attributes = {"invisible":true}
// GUI diagnostic: opens a browser form via NWOpen (the same call the
// Home switchboard buttons make), then stays open for inspection.
// Usage: 4D Project.4DProject --data=<file> --startup-method=ui_open
//        --user-param "FormName:Window Title"
// Skip On Startup so Start does not also open Home.

var $userParamValue : Text
var $unused : Real
$unused:=Get database parameter(User param value; $userParamValue)

var $params : Collection
$params:=Split string($userParamValue; ":")
If ($params.length<2)
	QUIT 4D
	return
End if

NWOpen(New object("name"; $params[0]; "title"; $params.slice(1).join(":")))

ARRAY LONGINT($ws; 0)
WINDOW LIST($ws)
LOG EVENT(Into system standard outputs; "UIOPEN windows="+String(Size of array($ws)))
