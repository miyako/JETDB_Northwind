//%attributes = {"invisible":true}
// Called via CALL FORM inside a DIALOG context. Requeues once so the form
// has rendered a display cycle, then screenshots, accepts, and quits.

If (Form.__shotHop=Null)
	Form.__shotHop:=1
	CALL FORM(Current form window; Formula(ui_shot_capture))
	return
End if

var $screenshotPath : Text
$screenshotPath:=Form.__screenshotPath

If ($screenshotPath#"")
	var $screenshot : Picture
	FORM SCREENSHOT($screenshot)
	var $file : 4D.File
	$file:=File($screenshotPath)
	$file.parent.create()
	WRITE PICTURE FILE($file.platformPath; $screenshot)
End if

ACCEPT
QUIT 4D
