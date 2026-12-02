//%attributes = {"invisible":true}
// GUI smoke-test endpoint: opens a form with DIALOG, screenshots it, quits.
// Usage: 4D Project.4DProject --data=<file> --startup-method=ui_shot //        --user-param "FormName:/path/to/out.png"
// Requires the real 4D app (NOT tool4d, NOT --headless): DIALOG is needed.

var $userParamValue : Text
var $unused : Real
$unused:=Get database parameter(User param value; $userParamValue)

var $params : Collection
$params:=Split string($userParamValue; ":")
If ($params.length<2)
	QUIT 4D
	return
End if

var $formName : Text
$formName:=$params[0]

var $form : Object
$form:={}
$form.__screenshotPath:=$params.slice(1).join(":")

var $window : Integer
$window:=Open form window($formName)
DIALOG($formName; $form; *)

CALL FORM($window; Formula(ui_shot_capture))
