// CIDumpError — ON ERR target for CIAll; reports the failure on stdout
// because tool4d discards the runtime error dialog.
var $first : Object
ON ERR CALL(""; ek local)
$first:=Last errors[0]
LOG EVENT(Into system standard outputs; "CI ERROR in "+Error method+":"+String(Error line)+" ("+String($first.errCode)+"): "+$first.message)
