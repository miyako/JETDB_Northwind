// SeedData — ports the Microsoft Access sample data verbatim.
// Source: northwind.accdb (ACE14) extracted with jetdb; see README.
// Idempotent: runs only when the database is empty.

var $e
var $status : Object
var $failures : Integer
var $row : Object
var $rows : Collection

If (ds.Orders.all().length>0)
	return
End if

// --- Customers (29 rows) ---
$rows:=New collection()
	$rows.push(New object("id";1;"company";"Company A";"lastName";"Bedecs";"firstName";"Anna";"email";Null;"jobTitle";"Owner";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 1st Street";"city";"Seattle";"state";"WA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";2;"company";"Company B";"lastName";"Gratacos Solsona";"firstName";"Antonio";"email";Null;"jobTitle";"Owner";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 2nd Street";"city";"Boston";"state";"MA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";3;"company";"Company C";"lastName";"Axen";"firstName";"Thomas";"email";Null;"jobTitle";"Purchasing Representative";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 3rd Street";"city";"Los Angelas";"state";"CA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";4;"company";"Company D";"lastName";"Lee";"firstName";"Christina";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 4th Street";"city";"New York";"state";"NY";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";5;"company";"Company E";"lastName";"O’Donnell";"firstName";"Martin";"email";Null;"jobTitle";"Owner";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 5th Street";"city";"Minneapolis";"state";"MN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";6;"company";"Company F";"lastName";"Pérez-Olaeta";"firstName";"Francisco";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 6th Street";"city";"Milwaukee";"state";"WI";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";7;"company";"Company G";"lastName";"Xie";"firstName";"Ming-Yang";"email";Null;"jobTitle";"Owner";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 7th Street";"city";"Boise";"state";"ID";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";8;"company";"Company H";"lastName";"Andersen";"firstName";"Elizabeth";"email";Null;"jobTitle";"Purchasing Representative";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 8th Street";"city";"Portland";"state";"OR";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";9;"company";"Company I";"lastName";"Mortensen";"firstName";"Sven";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 9th Street";"city";"Salt Lake City";"state";"UT";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";10;"company";"Company J";"lastName";"Wacker";"firstName";"Roland";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 10th Street";"city";"Chicago";"state";"IL";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";11;"company";"Company K";"lastName";"Krschne";"firstName";"Peter";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 11th Street";"city";"Miami";"state";"FL";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";12;"company";"Company L";"lastName";"Edwards";"firstName";"John";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"123 12th Street";"city";"Las Vegas";"state";"NV";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";13;"company";"Company M";"lastName";"Ludick";"firstName";"Andre";"email";Null;"jobTitle";"Purchasing Representative";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"456 13th Street";"city";"Memphis";"state";"TN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";14;"company";"Company N";"lastName";"Grilo";"firstName";"Carlos";"email";Null;"jobTitle";"Purchasing Representative";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"456 14th Street";"city";"Denver";"state";"CO";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";15;"company";"Company O";"lastName";"Kupkova";"firstName";"Helena";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"456 15th Street";"city";"Honolulu";"state";"HI";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";16;"company";"Company P";"lastName";"Goldschmidt";"firstName";"Daniel";"email";Null;"jobTitle";"Purchasing Representative";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"456 16th Street";"city";"San Francisco";"state";"CA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";17;"company";"Company Q";"lastName";"Bagel";"firstName";"Jean Philippe";"email";Null;"jobTitle";"Owner";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"456 17th Street";"city";"Seattle";"state";"WA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";18;"company";"Company R";"lastName";"Autier Miconi";"firstName";"Catherine";"email";Null;"jobTitle";"Purchasing Representative";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"456 18th Street";"city";"Boston";"state";"MA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";19;"company";"Company S";"lastName";"Eggerer";"firstName";"Alexander";"email";Null;"jobTitle";"Accounting Assistant";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 19th Street";"city";"Los Angelas";"state";"CA";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";20;"company";"Company T";"lastName";"Li";"firstName";"George";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 20th Street";"city";"New York";"state";"NY";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";21;"company";"Company U";"lastName";"Tham";"firstName";"Bernard";"email";Null;"jobTitle";"Accounting Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 21th Street";"city";"Minneapolis";"state";"MN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";22;"company";"Company V";"lastName";"Ramos";"firstName";"Luciana";"email";Null;"jobTitle";"Purchasing Assistant";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 22th Street";"city";"Milwaukee";"state";"WI";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";23;"company";"Company W";"lastName";"Entin";"firstName";"Michael";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 23th Street";"city";"Portland";"state";"OR";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";24;"company";"Company X";"lastName";"Hasselberg";"firstName";"Jonas";"email";Null;"jobTitle";"Owner";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 24th Street";"city";"Salt Lake City";"state";"UT";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";25;"company";"Company Y";"lastName";"Rodman";"firstName";"John";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 25th Street";"city";"Chicago";"state";"IL";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";26;"company";"Company Z";"lastName";"Liu";"firstName";"Run";"email";Null;"jobTitle";"Accounting Assistant";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 26th Street";"city";"Miami";"state";"FL";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";27;"company";"Company AA";"lastName";"Toh";"firstName";"Karen";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 27th Street";"city";"Las Vegas";"state";"NV";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";28;"company";"Company BB";"lastName";"Raghav";"firstName";"Amritansh";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 28th Street";"city";"Memphis";"state";"TN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";29;"company";"Company CC";"lastName";"Lee";"firstName";"Soo Jung";"email";Null;"jobTitle";"Purchasing Manager";"businessPhone";"(123)555-0100";"homePhone";Null;"mobilePhone";Null;"faxNumber";"(123)555-0101";"address";"789 29th Street";"city";"Denver";"state";"CO";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
For each ($row; $rows)
	$e:=ds.Customers.new()
	$e.id:=$row.id
	$e.company:=$row.company
	$e.lastName:=$row.lastName
	$e.firstName:=$row.firstName
	$e.email:=$row.email
	$e.jobTitle:=$row.jobTitle
	$e.businessPhone:=$row.businessPhone
	$e.homePhone:=$row.homePhone
	$e.mobilePhone:=$row.mobilePhone
	$e.faxNumber:=$row.faxNumber
	$e.address:=$row.address
	$e.city:=$row.city
	$e.state:=$row.state
	$e.zip:=$row.zip
	$e.country:=$row.country
	$e.webPage:=$row.webPage
	$e.notes:=$row.notes
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Employees (9 rows) ---
$rows:=New collection()
	$rows.push(New object("id";1;"company";"Northwind Traders";"lastName";"Freehafer";"firstName";"Nancy";"email";"nancy@northwindtraders.com";"jobTitle";"Sales Representative";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 1st Avenue";"city";"Seattle";"state";"WA";"zip";"99999";"country";"USA";"webPage";"#http://northwindtraders.com#";"notes";Null))
	$rows.push(New object("id";2;"company";"Northwind Traders";"lastName";"Cencini";"firstName";"Andrew";"email";"andrew@northwindtraders.com";"jobTitle";"Vice President, Sales";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 2nd Avenue";"city";"Bellevue";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";"Joined the company as a sales representative, was promoted to sales manager and was then named vice president of sales."))
	$rows.push(New object("id";3;"company";"Northwind Traders";"lastName";"Kotas";"firstName";"Jan";"email";"jan@northwindtraders.com";"jobTitle";"Sales Representative";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 3rd Avenue";"city";"Redmond";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";"Was hired as a sales associate and was promoted to sales representative."))
	$rows.push(New object("id";4;"company";"Northwind Traders";"lastName";"Sergienko";"firstName";"Mariya";"email";"mariya@northwindtraders.com";"jobTitle";"Sales Representative";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 4th Avenue";"city";"Kirkland";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";Null))
	$rows.push(New object("id";5;"company";"Northwind Traders";"lastName";"Thorpe";"firstName";"Steven";"email";"steven@northwindtraders.com";"jobTitle";"Sales Manager";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 5th Avenue";"city";"Seattle";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";"Joined the company as a sales representative and was promoted to sales manager.  Fluent in French."))
	$rows.push(New object("id";6;"company";"Northwind Traders";"lastName";"Neipper";"firstName";"Michael";"email";"michael@northwindtraders.com";"jobTitle";"Sales Representative";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 6th Avenue";"city";"Redmond";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";"Fluent in Japanese and can read and write French, Portuguese, and Spanish."))
	$rows.push(New object("id";7;"company";"Northwind Traders";"lastName";"Zare";"firstName";"Robert";"email";"robert@northwindtraders.com";"jobTitle";"Sales Representative";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 7th Avenue";"city";"Seattle";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";Null))
	$rows.push(New object("id";8;"company";"Northwind Traders";"lastName";"Giussani";"firstName";"Laura";"email";"laura@northwindtraders.com";"jobTitle";"Sales Coordinator";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 8th Avenue";"city";"Redmond";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";"Reads and writes French."))
	$rows.push(New object("id";9;"company";"Northwind Traders";"lastName";"Hellung-Larsen";"firstName";"Anne";"email";"anne@northwindtraders.com";"jobTitle";"Sales Representative";"businessPhone";"(123)555-0100";"homePhone";"(123)555-0102";"mobilePhone";Null;"faxNumber";"(123)555-0103";"address";"123 9th Avenue";"city";"Seattle";"state";"WA";"zip";"99999";"country";"USA";"webPage";"http://northwindtraders.com#http://northwindtraders.com/#";"notes";"Fluent in French and German."))
For each ($row; $rows)
	$e:=ds.Employees.new()
	$e.id:=$row.id
	$e.company:=$row.company
	$e.lastName:=$row.lastName
	$e.firstName:=$row.firstName
	$e.email:=$row.email
	$e.jobTitle:=$row.jobTitle
	$e.businessPhone:=$row.businessPhone
	$e.homePhone:=$row.homePhone
	$e.mobilePhone:=$row.mobilePhone
	$e.faxNumber:=$row.faxNumber
	$e.address:=$row.address
	$e.city:=$row.city
	$e.state:=$row.state
	$e.zip:=$row.zip
	$e.country:=$row.country
	$e.webPage:=$row.webPage
	$e.notes:=$row.notes
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Shippers (3 rows) ---
$rows:=New collection()
	$rows.push(New object("id";1;"company";"Shipping Company A";"lastName";Null;"firstName";Null;"email";Null;"jobTitle";Null;"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";"123 Any Street";"city";"Memphis";"state";"TN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";2;"company";"Shipping Company B";"lastName";Null;"firstName";Null;"email";Null;"jobTitle";Null;"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";"123 Any Street";"city";"Memphis";"state";"TN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
	$rows.push(New object("id";3;"company";"Shipping Company C";"lastName";Null;"firstName";Null;"email";Null;"jobTitle";Null;"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";"123 Any Street";"city";"Memphis";"state";"TN";"zip";"99999";"country";"USA";"webPage";Null;"notes";Null))
For each ($row; $rows)
	$e:=ds.Shippers.new()
	$e.id:=$row.id
	$e.company:=$row.company
	$e.lastName:=$row.lastName
	$e.firstName:=$row.firstName
	$e.email:=$row.email
	$e.jobTitle:=$row.jobTitle
	$e.businessPhone:=$row.businessPhone
	$e.homePhone:=$row.homePhone
	$e.mobilePhone:=$row.mobilePhone
	$e.faxNumber:=$row.faxNumber
	$e.address:=$row.address
	$e.city:=$row.city
	$e.state:=$row.state
	$e.zip:=$row.zip
	$e.country:=$row.country
	$e.webPage:=$row.webPage
	$e.notes:=$row.notes
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Suppliers (10 rows) ---
$rows:=New collection()
	$rows.push(New object("id";1;"company";"Supplier A";"lastName";"Andersen";"firstName";"Elizabeth A.";"email";Null;"jobTitle";"Sales Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";2;"company";"Supplier B";"lastName";"Weiler";"firstName";"Cornelia";"email";Null;"jobTitle";"Sales Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";3;"company";"Supplier C";"lastName";"Kelley";"firstName";"Madeleine";"email";Null;"jobTitle";"Sales Representative";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";4;"company";"Supplier D";"lastName";"Sato";"firstName";"Naoki";"email";Null;"jobTitle";"Marketing Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";5;"company";"Supplier E";"lastName";"Hernandez-Echevarria";"firstName";"Amaya";"email";Null;"jobTitle";"Sales Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";6;"company";"Supplier F";"lastName";"Hayakawa";"firstName";"Satomi";"email";Null;"jobTitle";"Marketing Assistant";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";7;"company";"Supplier G";"lastName";"Glasson";"firstName";"Stuart";"email";Null;"jobTitle";"Marketing Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";8;"company";"Supplier H";"lastName";"Dunton";"firstName";"Bryn Paul";"email";Null;"jobTitle";"Sales Representative";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";9;"company";"Supplier I";"lastName";"Sandberg";"firstName";"Mikael";"email";Null;"jobTitle";"Sales Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
	$rows.push(New object("id";10;"company";"Supplier J";"lastName";"Sousa";"firstName";"Luis";"email";Null;"jobTitle";"Sales Manager";"businessPhone";Null;"homePhone";Null;"mobilePhone";Null;"faxNumber";Null;"address";Null;"city";Null;"state";Null;"zip";Null;"country";Null;"webPage";Null;"notes";Null))
For each ($row; $rows)
	$e:=ds.Suppliers.new()
	$e.id:=$row.id
	$e.company:=$row.company
	$e.lastName:=$row.lastName
	$e.firstName:=$row.firstName
	$e.email:=$row.email
	$e.jobTitle:=$row.jobTitle
	$e.businessPhone:=$row.businessPhone
	$e.homePhone:=$row.homePhone
	$e.mobilePhone:=$row.mobilePhone
	$e.faxNumber:=$row.faxNumber
	$e.address:=$row.address
	$e.city:=$row.city
	$e.state:=$row.state
	$e.zip:=$row.zip
	$e.country:=$row.country
	$e.webPage:=$row.webPage
	$e.notes:=$row.notes
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Privileges (1 rows) ---
$rows:=New collection()
	$rows.push(New object("privilegeId";2;"privilegeName";"Purchase Approvals"))
For each ($row; $rows)
	$e:=ds.Privileges.new()
	$e.privilegeId:=$row.privilegeId
	$e.privilegeName:=$row.privilegeName
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- EmployeePrivileges (1 rows) ---
$rows:=New collection()
	$rows.push(New object("employeeId";2;"privilegeId";2))
For each ($row; $rows)
	$e:=ds.EmployeePrivileges.new()
	If ($row.employeeId=Null)
		$e.employee:=Null
	Else
		$e.employee:=ds.Employees.get($row.employeeId)
	End if
	If ($row.privilegeId=Null)
		$e.privilege:=Null
	Else
		$e.privilege:=ds.Privileges.get($row.privilegeId)
	End if
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- InventoryTransactionTypes (4 rows) ---
$rows:=New collection()
	$rows.push(New object("id";1;"typeName";"Purchased"))
	$rows.push(New object("id";2;"typeName";"Sold"))
	$rows.push(New object("id";3;"typeName";"On Hold"))
	$rows.push(New object("id";4;"typeName";"Waste"))
For each ($row; $rows)
	$e:=ds.InventoryTransactionTypes.new()
	$e.id:=$row.id
	$e.typeName:=$row.typeName
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Products (45 rows) ---
$rows:=New collection()
	$rows.push(New object("id";1;"productCode";"NWTB-1";"productName";"Northwind Traders Chai";"description";Null;"standardCost";13.5000;"listPrice";18.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"10 boxes x 20 bags";"discontinued";False;"minReorderQuantity";10;"category";"Beverages"))
	$rows.push(New object("id";3;"productCode";"NWTCO-3";"productName";"Northwind Traders Syrup";"description";Null;"standardCost";7.5000;"listPrice";10.0000;"reorderLevel";25;"targetLevel";100;"quantityPerUnit";"12 - 550 ml bottles";"discontinued";False;"minReorderQuantity";25;"category";"Condiments"))
	$rows.push(New object("id";4;"productCode";"NWTCO-4";"productName";"Northwind Traders Cajun Seasoning";"description";Null;"standardCost";16.5000;"listPrice";22.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"48 - 6 oz jars";"discontinued";False;"minReorderQuantity";10;"category";"Condiments"))
	$rows.push(New object("id";5;"productCode";"NWTO-5";"productName";"Northwind Traders Olive Oil";"description";Null;"standardCost";16.0125;"listPrice";21.3500;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"36 boxes";"discontinued";False;"minReorderQuantity";10;"category";"Oil"))
	$rows.push(New object("id";6;"productCode";"NWTJP-6";"productName";"Northwind Traders Boysenberry Spread";"description";Null;"standardCost";18.7500;"listPrice";25.0000;"reorderLevel";25;"targetLevel";100;"quantityPerUnit";"12 - 8 oz jars";"discontinued";False;"minReorderQuantity";25;"category";"Jams, Preserves"))
	$rows.push(New object("id";7;"productCode";"NWTDFN-7";"productName";"Northwind Traders Dried Pears";"description";Null;"standardCost";22.5000;"listPrice";30.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"12 - 1 lb pkgs.";"discontinued";False;"minReorderQuantity";10;"category";"Dried Fruit & Nuts"))
	$rows.push(New object("id";8;"productCode";"NWTS-8";"productName";"Northwind Traders Curry Sauce";"description";Null;"standardCost";30.0000;"listPrice";40.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"12 - 12 oz jars";"discontinued";False;"minReorderQuantity";10;"category";"Sauces"))
	$rows.push(New object("id";14;"productCode";"NWTDFN-14";"productName";"Northwind Traders Walnuts";"description";Null;"standardCost";17.4375;"listPrice";23.2500;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"40 - 100 g pkgs.";"discontinued";False;"minReorderQuantity";10;"category";"Dried Fruit & Nuts"))
	$rows.push(New object("id";17;"productCode";"NWTCFV-17";"productName";"Northwind Traders Fruit Cocktail";"description";Null;"standardCost";29.2500;"listPrice";39.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"15.25 OZ";"discontinued";False;"minReorderQuantity";10;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";19;"productCode";"NWTBGM-19";"productName";"Northwind Traders Chocolate Biscuits Mix";"description";Null;"standardCost";6.9000;"listPrice";9.2000;"reorderLevel";5;"targetLevel";20;"quantityPerUnit";"10 boxes x 12 pieces";"discontinued";False;"minReorderQuantity";5;"category";"Baked Goods & Mixes"))
	$rows.push(New object("id";20;"productCode";"NWTJP-6";"productName";"Northwind Traders Marmalade";"description";Null;"standardCost";60.7500;"listPrice";81.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"30 gift boxes";"discontinued";False;"minReorderQuantity";10;"category";"Jams, Preserves"))
	$rows.push(New object("id";21;"productCode";"NWTBGM-21";"productName";"Northwind Traders Scones";"description";Null;"standardCost";7.5000;"listPrice";10.0000;"reorderLevel";5;"targetLevel";20;"quantityPerUnit";"24 pkgs. x 4 pieces";"discontinued";False;"minReorderQuantity";5;"category";"Baked Goods & Mixes"))
	$rows.push(New object("id";34;"productCode";"NWTB-34";"productName";"Northwind Traders Beer";"description";Null;"standardCost";10.5000;"listPrice";14.0000;"reorderLevel";15;"targetLevel";60;"quantityPerUnit";"24 - 12 oz bottles";"discontinued";False;"minReorderQuantity";15;"category";"Beverages"))
	$rows.push(New object("id";40;"productCode";"NWTCM-40";"productName";"Northwind Traders Crab Meat";"description";Null;"standardCost";13.8000;"listPrice";18.4000;"reorderLevel";30;"targetLevel";120;"quantityPerUnit";"24 - 4 oz tins";"discontinued";False;"minReorderQuantity";30;"category";"Canned Meat"))
	$rows.push(New object("id";41;"productCode";"NWTSO-41";"productName";"Northwind Traders Clam Chowder";"description";Null;"standardCost";7.2375;"listPrice";9.6500;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"12 - 12 oz cans";"discontinued";False;"minReorderQuantity";10;"category";"Soups"))
	$rows.push(New object("id";43;"productCode";"NWTB-43";"productName";"Northwind Traders Coffee";"description";Null;"standardCost";34.5000;"listPrice";46.0000;"reorderLevel";25;"targetLevel";100;"quantityPerUnit";"16 - 500 g tins";"discontinued";False;"minReorderQuantity";25;"category";"Beverages"))
	$rows.push(New object("id";48;"productCode";"NWTCA-48";"productName";"Northwind Traders Chocolate";"description";Null;"standardCost";9.5625;"listPrice";12.7500;"reorderLevel";25;"targetLevel";100;"quantityPerUnit";"10 pkgs";"discontinued";False;"minReorderQuantity";25;"category";"Candy"))
	$rows.push(New object("id";51;"productCode";"NWTDFN-51";"productName";"Northwind Traders Dried Apples";"description";Null;"standardCost";39.7500;"listPrice";53.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"50 - 300 g pkgs.";"discontinued";False;"minReorderQuantity";10;"category";"Dried Fruit & Nuts"))
	$rows.push(New object("id";52;"productCode";"NWTG-52";"productName";"Northwind Traders Long Grain Rice";"description";Null;"standardCost";5.2500;"listPrice";7.0000;"reorderLevel";25;"targetLevel";100;"quantityPerUnit";"16 - 2 kg boxes";"discontinued";False;"minReorderQuantity";25;"category";"Grains"))
	$rows.push(New object("id";56;"productCode";"NWTP-56";"productName";"Northwind Traders Gnocchi";"description";Null;"standardCost";28.5000;"listPrice";38.0000;"reorderLevel";30;"targetLevel";120;"quantityPerUnit";"24 - 250 g pkgs.";"discontinued";False;"minReorderQuantity";30;"category";"Pasta"))
	$rows.push(New object("id";57;"productCode";"NWTP-57";"productName";"Northwind Traders Ravioli";"description";Null;"standardCost";14.6250;"listPrice";19.5000;"reorderLevel";20;"targetLevel";80;"quantityPerUnit";"24 - 250 g pkgs.";"discontinued";False;"minReorderQuantity";20;"category";"Pasta"))
	$rows.push(New object("id";65;"productCode";"NWTS-65";"productName";"Northwind Traders Hot Pepper Sauce";"description";Null;"standardCost";15.7875;"listPrice";21.0500;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"32 - 8 oz bottles";"discontinued";False;"minReorderQuantity";10;"category";"Sauces"))
	$rows.push(New object("id";66;"productCode";"NWTS-66";"productName";"Northwind Traders Tomato Sauce";"description";Null;"standardCost";12.7500;"listPrice";17.0000;"reorderLevel";20;"targetLevel";80;"quantityPerUnit";"24 - 8 oz jars";"discontinued";False;"minReorderQuantity";20;"category";"Sauces"))
	$rows.push(New object("id";72;"productCode";"NWTD-72";"productName";"Northwind Traders Mozzarella";"description";Null;"standardCost";26.1000;"listPrice";34.8000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"24 - 200 g pkgs.";"discontinued";False;"minReorderQuantity";10;"category";"Dairy Products"))
	$rows.push(New object("id";74;"productCode";"NWTDFN-74";"productName";"Northwind Traders Almonds";"description";Null;"standardCost";7.5000;"listPrice";10.0000;"reorderLevel";5;"targetLevel";20;"quantityPerUnit";"5 kg pkg.";"discontinued";False;"minReorderQuantity";5;"category";"Dried Fruit & Nuts"))
	$rows.push(New object("id";77;"productCode";"NWTCO-77";"productName";"Northwind Traders Mustard";"description";Null;"standardCost";9.7500;"listPrice";13.0000;"reorderLevel";15;"targetLevel";60;"quantityPerUnit";"12 boxes";"discontinued";False;"minReorderQuantity";15;"category";"Condiments"))
	$rows.push(New object("id";80;"productCode";"NWTDFN-80";"productName";"Northwind Traders Dried Plums";"description";Null;"standardCost";3.0000;"listPrice";3.5000;"reorderLevel";50;"targetLevel";75;"quantityPerUnit";"1 lb bag";"discontinued";False;"minReorderQuantity";25;"category";"Dried Fruit & Nuts"))
	$rows.push(New object("id";81;"productCode";"NWTB-81";"productName";"Northwind Traders Green Tea";"description";Null;"standardCost";2.0000;"listPrice";2.9900;"reorderLevel";100;"targetLevel";125;"quantityPerUnit";"20 bags per box";"discontinued";False;"minReorderQuantity";25;"category";"Beverages"))
	$rows.push(New object("id";82;"productCode";"NWTC-82";"productName";"Northwind Traders Granola";"description";Null;"standardCost";2.0000;"listPrice";4.0000;"reorderLevel";20;"targetLevel";100;"quantityPerUnit";Null;"discontinued";False;"minReorderQuantity";Null;"category";"Cereal"))
	$rows.push(New object("id";83;"productCode";"NWTCS-83";"productName";"Northwind Traders Potato Chips";"description";Null;"standardCost";0.5000;"listPrice";1.8000;"reorderLevel";30;"targetLevel";200;"quantityPerUnit";Null;"discontinued";False;"minReorderQuantity";Null;"category";"Chips, Snacks"))
	$rows.push(New object("id";85;"productCode";"NWTBGM-85";"productName";"Northwind Traders Brownie Mix";"description";Null;"standardCost";9.0000;"listPrice";12.4900;"reorderLevel";10;"targetLevel";20;"quantityPerUnit";"3 boxes";"discontinued";False;"minReorderQuantity";5;"category";"Baked Goods & Mixes"))
	$rows.push(New object("id";86;"productCode";"NWTBGM-86";"productName";"Northwind Traders Cake Mix";"description";Null;"standardCost";10.5000;"listPrice";15.9900;"reorderLevel";10;"targetLevel";20;"quantityPerUnit";"4 boxes";"discontinued";False;"minReorderQuantity";5;"category";"Baked Goods & Mixes"))
	$rows.push(New object("id";87;"productCode";"NWTB-87";"productName";"Northwind Traders Tea";"description";Null;"standardCost";2.0000;"listPrice";4.0000;"reorderLevel";20;"targetLevel";50;"quantityPerUnit";"100 count per box";"discontinued";False;"minReorderQuantity";Null;"category";"Beverages"))
	$rows.push(New object("id";88;"productCode";"NWTCFV-88";"productName";"Northwind Traders Pears";"description";Null;"standardCost";1.0000;"listPrice";1.3000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"15.25 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";89;"productCode";"NWTCFV-89";"productName";"Northwind Traders Peaches";"description";Null;"standardCost";1.0000;"listPrice";1.5000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"15.25 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";90;"productCode";"NWTCFV-90";"productName";"Northwind Traders Pineapple";"description";Null;"standardCost";1.0000;"listPrice";1.8000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"15.25 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";91;"productCode";"NWTCFV-91";"productName";"Northwind Traders Cherry Pie Filling";"description";Null;"standardCost";1.0000;"listPrice";2.0000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"15.25 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";92;"productCode";"NWTCFV-92";"productName";"Northwind Traders Green Beans";"description";Null;"standardCost";1.0000;"listPrice";1.2000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"14.5 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";93;"productCode";"NWTCFV-93";"productName";"Northwind Traders Corn";"description";Null;"standardCost";1.0000;"listPrice";1.2000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"14.5 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";94;"productCode";"NWTCFV-94";"productName";"Northwind Traders Peas";"description";Null;"standardCost";1.0000;"listPrice";1.5000;"reorderLevel";10;"targetLevel";40;"quantityPerUnit";"14.5 OZ";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Fruit & Vegetables"))
	$rows.push(New object("id";95;"productCode";"NWTCM-95";"productName";"Northwind Traders Tuna Fish";"description";Null;"standardCost";0.5000;"listPrice";2.0000;"reorderLevel";30;"targetLevel";50;"quantityPerUnit";"5 oz";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Meat"))
	$rows.push(New object("id";96;"productCode";"NWTCM-96";"productName";"Northwind Traders Smoked Salmon";"description";Null;"standardCost";2.0000;"listPrice";4.0000;"reorderLevel";30;"targetLevel";50;"quantityPerUnit";"5 oz";"discontinued";False;"minReorderQuantity";Null;"category";"Canned Meat"))
	$rows.push(New object("id";97;"productCode";"NWTC-82";"productName";"Northwind Traders Hot Cereal";"description";Null;"standardCost";3.0000;"listPrice";5.0000;"reorderLevel";50;"targetLevel";200;"quantityPerUnit";Null;"discontinued";False;"minReorderQuantity";Null;"category";"Cereal"))
	$rows.push(New object("id";98;"productCode";"NWTSO-98";"productName";"Northwind Traders Vegetable Soup";"description";Null;"standardCost";1.0000;"listPrice";1.8900;"reorderLevel";100;"targetLevel";200;"quantityPerUnit";Null;"discontinued";False;"minReorderQuantity";Null;"category";"Soups"))
	$rows.push(New object("id";99;"productCode";"NWTSO-99";"productName";"Northwind Traders Chicken Soup";"description";Null;"standardCost";1.0000;"listPrice";1.9500;"reorderLevel";100;"targetLevel";200;"quantityPerUnit";Null;"discontinued";False;"minReorderQuantity";Null;"category";"Soups"))
For each ($row; $rows)
	$e:=ds.Products.new()
	$e.id:=$row.id
	$e.productCode:=$row.productCode
	$e.productName:=$row.productName
	$e.description:=$row.description
	$e.standardCost:=$row.standardCost
	$e.listPrice:=$row.listPrice
	$e.reorderLevel:=$row.reorderLevel
	$e.targetLevel:=$row.targetLevel
	$e.quantityPerUnit:=$row.quantityPerUnit
	$e.discontinued:=$row.discontinued
	$e.minReorderQuantity:=$row.minReorderQuantity
	$e.category:=$row.category
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- InventoryTransactions (102 rows) ---
$rows:=New collection()
	$rows.push(New object("transactionId";35;"transactionType";1;"createdDate";"2006-03-22 16:02:28";"modifiedDate";"2006-03-22 16:02:28";"productId";80;"quantity";75;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";36;"transactionType";1;"createdDate";"2006-03-22 16:02:48";"modifiedDate";"2006-03-22 16:02:48";"productId";72;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";37;"transactionType";1;"createdDate";"2006-03-22 16:03:04";"modifiedDate";"2006-03-22 16:03:04";"productId";52;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";38;"transactionType";1;"createdDate";"2006-03-22 16:03:09";"modifiedDate";"2006-03-22 16:03:09";"productId";56;"quantity";120;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";39;"transactionType";1;"createdDate";"2006-03-22 16:03:14";"modifiedDate";"2006-03-22 16:03:14";"productId";57;"quantity";80;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";40;"transactionType";1;"createdDate";"2006-03-22 16:03:40";"modifiedDate";"2006-03-22 16:03:40";"productId";6;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";41;"transactionType";1;"createdDate";"2006-03-22 16:03:47";"modifiedDate";"2006-03-22 16:03:47";"productId";7;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";42;"transactionType";1;"createdDate";"2006-03-22 16:03:54";"modifiedDate";"2006-03-22 16:03:54";"productId";8;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";43;"transactionType";1;"createdDate";"2006-03-22 16:04:02";"modifiedDate";"2006-03-22 16:04:02";"productId";14;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";44;"transactionType";1;"createdDate";"2006-03-22 16:04:07";"modifiedDate";"2006-03-22 16:04:07";"productId";17;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";45;"transactionType";1;"createdDate";"2006-03-22 16:04:12";"modifiedDate";"2006-03-22 16:04:12";"productId";19;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";46;"transactionType";1;"createdDate";"2006-03-22 16:04:17";"modifiedDate";"2006-03-22 16:04:17";"productId";20;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";47;"transactionType";1;"createdDate";"2006-03-22 16:04:20";"modifiedDate";"2006-03-22 16:04:20";"productId";21;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";48;"transactionType";1;"createdDate";"2006-03-22 16:04:24";"modifiedDate";"2006-03-22 16:04:24";"productId";40;"quantity";120;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";49;"transactionType";1;"createdDate";"2006-03-22 16:04:28";"modifiedDate";"2006-03-22 16:04:28";"productId";41;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";50;"transactionType";1;"createdDate";"2006-03-22 16:04:31";"modifiedDate";"2006-03-22 16:04:31";"productId";48;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";51;"transactionType";1;"createdDate";"2006-03-22 16:04:38";"modifiedDate";"2006-03-22 16:04:38";"productId";51;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";52;"transactionType";1;"createdDate";"2006-03-22 16:04:41";"modifiedDate";"2006-03-22 16:04:41";"productId";74;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";53;"transactionType";1;"createdDate";"2006-03-22 16:04:45";"modifiedDate";"2006-03-22 16:04:45";"productId";77;"quantity";60;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";54;"transactionType";1;"createdDate";"2006-03-22 16:05:07";"modifiedDate";"2006-03-22 16:05:07";"productId";3;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";55;"transactionType";1;"createdDate";"2006-03-22 16:05:11";"modifiedDate";"2006-03-22 16:05:11";"productId";4;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";56;"transactionType";1;"createdDate";"2006-03-22 16:05:14";"modifiedDate";"2006-03-22 16:05:14";"productId";5;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";57;"transactionType";1;"createdDate";"2006-03-22 16:05:26";"modifiedDate";"2006-03-22 16:05:26";"productId";65;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";58;"transactionType";1;"createdDate";"2006-03-22 16:05:32";"modifiedDate";"2006-03-22 16:05:32";"productId";66;"quantity";80;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";59;"transactionType";1;"createdDate";"2006-03-22 16:05:47";"modifiedDate";"2006-03-22 16:05:47";"productId";1;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";60;"transactionType";1;"createdDate";"2006-03-22 16:05:51";"modifiedDate";"2006-03-22 16:05:51";"productId";34;"quantity";60;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";61;"transactionType";1;"createdDate";"2006-03-22 16:06:00";"modifiedDate";"2006-03-22 16:06:00";"productId";43;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";62;"transactionType";1;"createdDate";"2006-03-22 16:06:03";"modifiedDate";"2006-03-22 16:06:03";"productId";81;"quantity";125;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";63;"transactionType";2;"createdDate";"2006-03-22 16:07:56";"modifiedDate";"2006-03-24 11:03:00";"productId";80;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";64;"transactionType";2;"createdDate";"2006-03-22 16:08:19";"modifiedDate";"2006-03-22 16:08:59";"productId";7;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";65;"transactionType";2;"createdDate";"2006-03-22 16:08:29";"modifiedDate";"2006-03-22 16:08:59";"productId";51;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";66;"transactionType";2;"createdDate";"2006-03-22 16:08:37";"modifiedDate";"2006-03-22 16:08:59";"productId";80;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";67;"transactionType";2;"createdDate";"2006-03-22 16:09:46";"modifiedDate";"2006-03-22 16:10:27";"productId";1;"quantity";15;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";68;"transactionType";2;"createdDate";"2006-03-22 16:10:06";"modifiedDate";"2006-03-22 16:10:27";"productId";43;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";69;"transactionType";2;"createdDate";"2006-03-22 16:11:39";"modifiedDate";"2006-03-24 11:00:55";"productId";19;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";70;"transactionType";2;"createdDate";"2006-03-22 16:11:56";"modifiedDate";"2006-03-24 10:59:41";"productId";48;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";71;"transactionType";2;"createdDate";"2006-03-22 16:12:29";"modifiedDate";"2006-03-24 10:57:38";"productId";8;"quantity";17;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";72;"transactionType";1;"createdDate";"2006-03-24 10:41:30";"modifiedDate";"2006-03-24 10:41:30";"productId";81;"quantity";200;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";73;"transactionType";2;"createdDate";"2006-03-24 10:41:33";"modifiedDate";"2006-03-24 10:41:42";"productId";81;"quantity";200;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #40"))
	$rows.push(New object("transactionId";74;"transactionType";1;"createdDate";"2006-03-24 10:53:13";"modifiedDate";"2006-03-24 10:53:13";"productId";48;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";75;"transactionType";2;"createdDate";"2006-03-24 10:53:16";"modifiedDate";"2006-03-24 10:55:46";"productId";48;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #39"))
	$rows.push(New object("transactionId";76;"transactionType";1;"createdDate";"2006-03-24 10:53:36";"modifiedDate";"2006-03-24 10:53:36";"productId";43;"quantity";300;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";77;"transactionType";2;"createdDate";"2006-03-24 10:53:39";"modifiedDate";"2006-03-24 10:56:57";"productId";43;"quantity";300;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #38"))
	$rows.push(New object("transactionId";78;"transactionType";1;"createdDate";"2006-03-24 10:54:04";"modifiedDate";"2006-03-24 10:54:04";"productId";41;"quantity";200;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";79;"transactionType";2;"createdDate";"2006-03-24 10:54:07";"modifiedDate";"2006-03-24 10:58:40";"productId";41;"quantity";200;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #36"))
	$rows.push(New object("transactionId";80;"transactionType";1;"createdDate";"2006-03-24 10:54:33";"modifiedDate";"2006-03-24 10:54:33";"productId";19;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";81;"transactionType";2;"createdDate";"2006-03-24 10:54:35";"modifiedDate";"2006-03-24 11:02:02";"productId";19;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #33"))
	$rows.push(New object("transactionId";82;"transactionType";1;"createdDate";"2006-03-24 10:54:58";"modifiedDate";"2006-03-24 10:54:58";"productId";34;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";83;"transactionType";2;"createdDate";"2006-03-24 10:55:02";"modifiedDate";"2006-03-24 11:03:00";"productId";34;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #30"))
	$rows.push(New object("transactionId";84;"transactionType";2;"createdDate";"2006-03-24 14:48:15";"modifiedDate";"2006-04-04 11:41:14";"productId";6;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";85;"transactionType";2;"createdDate";"2006-03-24 14:48:23";"modifiedDate";"2006-04-04 11:41:14";"productId";4;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";86;"transactionType";3;"createdDate";"2006-03-24 14:49:16";"modifiedDate";"2006-03-24 14:49:16";"productId";80;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";87;"transactionType";3;"createdDate";"2006-03-24 14:49:20";"modifiedDate";"2006-03-24 14:49:20";"productId";81;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";88;"transactionType";3;"createdDate";"2006-03-24 14:50:09";"modifiedDate";"2006-03-24 14:50:09";"productId";1;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";89;"transactionType";3;"createdDate";"2006-03-24 14:50:14";"modifiedDate";"2006-03-24 14:50:14";"productId";43;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";90;"transactionType";3;"createdDate";"2006-03-24 14:50:18";"modifiedDate";"2006-03-24 14:50:18";"productId";81;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";91;"transactionType";2;"createdDate";"2006-03-24 14:51:03";"modifiedDate";"2006-04-04 11:09:24";"productId";40;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";92;"transactionType";2;"createdDate";"2006-03-24 14:55:03";"modifiedDate";"2006-04-04 11:06:56";"productId";21;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";93;"transactionType";2;"createdDate";"2006-03-24 14:55:39";"modifiedDate";"2006-04-04 11:06:13";"productId";5;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";94;"transactionType";2;"createdDate";"2006-03-24 14:55:52";"modifiedDate";"2006-04-04 11:06:13";"productId";41;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";95;"transactionType";2;"createdDate";"2006-03-24 14:56:09";"modifiedDate";"2006-04-04 11:06:13";"productId";40;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";96;"transactionType";3;"createdDate";"2006-03-30 16:46:34";"modifiedDate";"2006-03-30 16:46:34";"productId";34;"quantity";12;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";97;"transactionType";3;"createdDate";"2006-03-30 17:23:27";"modifiedDate";"2006-03-30 17:23:27";"productId";34;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";98;"transactionType";3;"createdDate";"2006-03-30 17:24:33";"modifiedDate";"2006-03-30 17:24:33";"productId";34;"quantity";1;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";99;"transactionType";2;"createdDate";"2006-04-03 13:50:08";"modifiedDate";"2006-04-03 13:50:15";"productId";48;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";100;"transactionType";1;"createdDate";"2006-04-04 11:00:54";"modifiedDate";"2006-04-04 11:00:54";"productId";57;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";101;"transactionType";2;"createdDate";"2006-04-04 11:00:56";"modifiedDate";"2006-04-04 11:08:49";"productId";57;"quantity";100;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #46"))
	$rows.push(New object("transactionId";102;"transactionType";1;"createdDate";"2006-04-04 11:01:14";"modifiedDate";"2006-04-04 11:01:14";"productId";34;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";103;"transactionType";1;"createdDate";"2006-04-04 11:01:35";"modifiedDate";"2006-04-04 11:01:35";"productId";43;"quantity";250;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";104;"transactionType";3;"createdDate";"2006-04-04 11:01:37";"modifiedDate";"2006-04-04 11:01:37";"productId";43;"quantity";300;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #41"))
	$rows.push(New object("transactionId";105;"transactionType";1;"createdDate";"2006-04-04 11:01:55";"modifiedDate";"2006-04-04 11:01:55";"productId";8;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";106;"transactionType";2;"createdDate";"2006-04-04 11:01:58";"modifiedDate";"2006-04-04 11:07:37";"productId";8;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #48"))
	$rows.push(New object("transactionId";107;"transactionType";1;"createdDate";"2006-04-04 11:02:17";"modifiedDate";"2006-04-04 11:02:17";"productId";34;"quantity";300;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";108;"transactionType";2;"createdDate";"2006-04-04 11:02:19";"modifiedDate";"2006-04-04 11:08:14";"productId";34;"quantity";300;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #47"))
	$rows.push(New object("transactionId";109;"transactionType";1;"createdDate";"2006-04-04 11:02:37";"modifiedDate";"2006-04-04 11:02:37";"productId";19;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";110;"transactionType";2;"createdDate";"2006-04-04 11:02:39";"modifiedDate";"2006-04-04 11:41:14";"productId";19;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #42"))
	$rows.push(New object("transactionId";111;"transactionType";1;"createdDate";"2006-04-04 11:02:56";"modifiedDate";"2006-04-04 11:02:56";"productId";19;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";112;"transactionType";2;"createdDate";"2006-04-04 11:02:58";"modifiedDate";"2006-04-04 11:07:37";"productId";19;"quantity";25;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #48"))
	$rows.push(New object("transactionId";113;"transactionType";1;"createdDate";"2006-04-04 11:03:12";"modifiedDate";"2006-04-04 11:03:12";"productId";72;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";114;"transactionType";2;"createdDate";"2006-04-04 11:03:14";"modifiedDate";"2006-04-04 11:08:49";"productId";72;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #46"))
	$rows.push(New object("transactionId";115;"transactionType";1;"createdDate";"2006-04-04 11:03:38";"modifiedDate";"2006-04-04 11:03:38";"productId";41;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";116;"transactionType";2;"createdDate";"2006-04-04 11:03:39";"modifiedDate";"2006-04-04 11:09:24";"productId";41;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";"Fill Back Ordered product, Order #45"))
	$rows.push(New object("transactionId";117;"transactionType";2;"createdDate";"2006-04-04 11:04:55";"modifiedDate";"2006-04-04 11:05:04";"productId";34;"quantity";87;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";118;"transactionType";2;"createdDate";"2006-04-04 11:35:50";"modifiedDate";"2006-04-04 11:35:54";"productId";51;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";119;"transactionType";2;"createdDate";"2006-04-04 11:35:51";"modifiedDate";"2006-04-04 11:35:54";"productId";7;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";120;"transactionType";2;"createdDate";"2006-04-04 11:36:15";"modifiedDate";"2006-04-04 11:36:21";"productId";17;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";121;"transactionType";2;"createdDate";"2006-04-04 11:36:39";"modifiedDate";"2006-04-04 11:36:47";"productId";6;"quantity";90;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";122;"transactionType";2;"createdDate";"2006-04-04 11:37:06";"modifiedDate";"2006-04-04 11:37:09";"productId";4;"quantity";30;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";123;"transactionType";2;"createdDate";"2006-04-04 11:37:45";"modifiedDate";"2006-04-04 11:37:49";"productId";48;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";124;"transactionType";2;"createdDate";"2006-04-04 11:38:07";"modifiedDate";"2006-04-04 11:38:11";"productId";48;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";125;"transactionType";2;"createdDate";"2006-04-04 11:38:27";"modifiedDate";"2006-04-04 11:38:32";"productId";41;"quantity";10;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";126;"transactionType";2;"createdDate";"2006-04-04 11:38:48";"modifiedDate";"2006-04-04 11:38:53";"productId";43;"quantity";5;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";127;"transactionType";2;"createdDate";"2006-04-04 11:39:12";"modifiedDate";"2006-04-04 11:39:29";"productId";40;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";128;"transactionType";2;"createdDate";"2006-04-04 11:39:50";"modifiedDate";"2006-04-04 11:39:53";"productId";8;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";129;"transactionType";2;"createdDate";"2006-04-04 11:40:13";"modifiedDate";"2006-04-04 11:40:16";"productId";80;"quantity";15;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";130;"transactionType";2;"createdDate";"2006-04-04 11:40:32";"modifiedDate";"2006-04-04 11:40:38";"productId";74;"quantity";20;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";131;"transactionType";2;"createdDate";"2006-04-04 11:41:39";"modifiedDate";"2006-04-04 11:41:45";"productId";72;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";132;"transactionType";2;"createdDate";"2006-04-04 11:42:17";"modifiedDate";"2006-04-04 11:42:26";"productId";3;"quantity";50;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";133;"transactionType";2;"createdDate";"2006-04-04 11:42:24";"modifiedDate";"2006-04-04 11:42:26";"productId";8;"quantity";3;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";134;"transactionType";2;"createdDate";"2006-04-04 11:42:48";"modifiedDate";"2006-04-04 11:43:08";"productId";20;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";135;"transactionType";2;"createdDate";"2006-04-04 11:43:05";"modifiedDate";"2006-04-04 11:43:08";"productId";52;"quantity";40;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
	$rows.push(New object("transactionId";136;"transactionType";3;"createdDate";"2006-04-25 17:04:05";"modifiedDate";"2006-04-25 17:04:57";"productId";56;"quantity";110;"purchaseOrderId";Null;"customerOrderId";Null;"comments";Null))
For each ($row; $rows)
	$e:=ds.InventoryTransactions.new()
	$e.transactionId:=$row.transactionId
	If ($row.transactionType=Null)
		$e.transactionType:=Null
	Else
		$e.transactionType:=ds.InventoryTransactionTypes.get($row.transactionType)
	End if
	$e.createdDate:=NWDate($row.createdDate)
	$e.modifiedDate:=NWDate($row.modifiedDate)
	If ($row.productId=Null)
		$e.product:=Null
	Else
		$e.product:=ds.Products.get($row.productId)
	End if
	$e.quantity:=$row.quantity
	If ($row.purchaseOrderId=Null)
		$e.purchaseOrder:=Null
	Else
		$e.purchaseOrder:=ds.PurchaseOrders.get($row.purchaseOrderId)
	End if
	If ($row.customerOrderId=Null)
		$e.customerOrder:=Null
	Else
		$e.customerOrder:=ds.Orders.get($row.customerOrderId)
	End if
	$e.comments:=$row.comments
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- OrdersStatus (4 rows) ---
$rows:=New collection()
	$rows.push(New object("statusId";0;"statusName";"New"))
	$rows.push(New object("statusId";1;"statusName";"Invoiced"))
	$rows.push(New object("statusId";2;"statusName";"Shipped"))
	$rows.push(New object("statusId";3;"statusName";"Closed"))
For each ($row; $rows)
	$e:=ds.OrdersStatus.new()
	$e.statusId:=$row.statusId
	$e.statusName:=$row.statusName
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- OrdersTaxStatus (2 rows) ---
$rows:=New collection()
	$rows.push(New object("id";0;"taxStatusName";"Tax Exempt"))
	$rows.push(New object("id";1;"taxStatusName";"Taxable"))
For each ($row; $rows)
	$e:=ds.OrdersTaxStatus.new()
	$e.id:=$row.id
	$e.taxStatusName:=$row.taxStatusName
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- OrderDetailsStatus (6 rows) ---
$rows:=New collection()
	$rows.push(New object("statusId";0;"statusName";"None"))
	$rows.push(New object("statusId";1;"statusName";"Allocated"))
	$rows.push(New object("statusId";2;"statusName";"Invoiced"))
	$rows.push(New object("statusId";3;"statusName";"Shipped"))
	$rows.push(New object("statusId";4;"statusName";"On Order"))
	$rows.push(New object("statusId";5;"statusName";"No Stock"))
For each ($row; $rows)
	$e:=ds.OrderDetailsStatus.new()
	$e.statusId:=$row.statusId
	$e.statusName:=$row.statusName
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Orders (48 rows) ---
$rows:=New collection()
	$rows.push(New object("orderId";30;"employeeId";9;"customerId";27;"orderDate";"2006-01-15";"shippedDate";"2006-01-22";"shipperId";2;"shipName";"Karen Toh";"shipAddress";"789 27th Street";"shipCity";"Las Vegas";"shipState";"NV";"shipZip";"99999";"shipCountry";"USA";"shippingFee";200.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-01-15";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";31;"employeeId";3;"customerId";4;"orderDate";"2006-01-20";"shippedDate";"2006-01-22";"shipperId";1;"shipName";"Christina Lee";"shipAddress";"123 4th Street";"shipCity";"New York";"shipState";"NY";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-01-20";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";32;"employeeId";4;"customerId";12;"orderDate";"2006-01-22";"shippedDate";"2006-01-22";"shipperId";2;"shipName";"John Edwards";"shipAddress";"123 12th Street";"shipCity";"Las Vegas";"shipState";"NV";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-01-22";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";33;"employeeId";6;"customerId";8;"orderDate";"2006-01-30";"shippedDate";"2006-01-31";"shipperId";3;"shipName";"Elizabeth Andersen";"shipAddress";"123 8th Street";"shipCity";"Portland";"shipState";"OR";"shipZip";"99999";"shipCountry";"USA";"shippingFee";50.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-01-30";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";34;"employeeId";9;"customerId";4;"orderDate";"2006-02-06";"shippedDate";"2006-02-07";"shipperId";3;"shipName";"Christina Lee";"shipAddress";"123 4th Street";"shipCity";"New York";"shipState";"NY";"shipZip";"99999";"shipCountry";"USA";"shippingFee";4.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-02-06";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";35;"employeeId";3;"customerId";29;"orderDate";"2006-02-10";"shippedDate";"2006-02-12";"shipperId";2;"shipName";"Soo Jung Lee";"shipAddress";"789 29th Street";"shipCity";"Denver";"shipState";"CO";"shipZip";"99999";"shipCountry";"USA";"shippingFee";7.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-02-10";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";36;"employeeId";4;"customerId";3;"orderDate";"2006-02-23";"shippedDate";"2006-02-25";"shipperId";2;"shipName";"Thomas Axen";"shipAddress";"123 3rd Street";"shipCity";"Los Angelas";"shipState";"CA";"shipZip";"99999";"shipCountry";"USA";"shippingFee";7.0000;"taxes";0.0000;"paymentType";"Cash";"paidDate";"2006-02-23";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";37;"employeeId";8;"customerId";6;"orderDate";"2006-03-06";"shippedDate";"2006-03-09";"shipperId";2;"shipName";"Francisco Pérez-Olaeta";"shipAddress";"123 6th Street";"shipCity";"Milwaukee";"shipState";"WI";"shipZip";"99999";"shipCountry";"USA";"shippingFee";12.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-03-06";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";38;"employeeId";9;"customerId";28;"orderDate";"2006-03-10";"shippedDate";"2006-03-11";"shipperId";3;"shipName";"Amritansh Raghav";"shipAddress";"789 28th Street";"shipCity";"Memphis";"shipState";"TN";"shipZip";"99999";"shipCountry";"USA";"shippingFee";10.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-03-10";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";39;"employeeId";3;"customerId";8;"orderDate";"2006-03-22";"shippedDate";"2006-03-24";"shipperId";3;"shipName";"Elizabeth Andersen";"shipAddress";"123 8th Street";"shipCity";"Portland";"shipState";"OR";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-03-22";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";40;"employeeId";4;"customerId";10;"orderDate";"2006-03-24";"shippedDate";"2006-03-24";"shipperId";2;"shipName";"Roland Wacker";"shipAddress";"123 10th Street";"shipCity";"Chicago";"shipState";"IL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";9.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-03-24";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";41;"employeeId";1;"customerId";7;"orderDate";"2006-03-24";"shippedDate";Null;"shipperId";Null;"shipName";"Ming-Yang Xie";"shipAddress";"123 7th Street";"shipCity";"Boise";"shipState";"ID";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";42;"employeeId";1;"customerId";10;"orderDate";"2006-03-24";"shippedDate";"2006-04-07";"shipperId";1;"shipName";"Roland Wacker";"shipAddress";"123 10th Street";"shipCity";"Chicago";"shipState";"IL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";2))
	$rows.push(New object("orderId";43;"employeeId";1;"customerId";11;"orderDate";"2006-03-24";"shippedDate";Null;"shipperId";3;"shipName";"Peter Krschne";"shipAddress";"123 11th Street";"shipCity";"Miami";"shipState";"FL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";44;"employeeId";1;"customerId";1;"orderDate";"2006-03-24";"shippedDate";Null;"shipperId";Null;"shipName";"Anna Bedecs";"shipAddress";"123 1st Street";"shipCity";"Seattle";"shipState";"WA";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";45;"employeeId";1;"customerId";28;"orderDate";"2006-04-07";"shippedDate";"2006-04-07";"shipperId";3;"shipName";"Amritansh Raghav";"shipAddress";"789 28th Street";"shipCity";"Memphis";"shipState";"TN";"shipZip";"99999";"shipCountry";"USA";"shippingFee";40.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-04-07";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";46;"employeeId";7;"customerId";9;"orderDate";"2006-04-05";"shippedDate";"2006-04-05";"shipperId";1;"shipName";"Sven Mortensen";"shipAddress";"123 9th Street";"shipCity";"Salt Lake City";"shipState";"UT";"shipZip";"99999";"shipCountry";"USA";"shippingFee";100.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";47;"employeeId";6;"customerId";6;"orderDate";"2006-04-08";"shippedDate";"2006-04-08";"shipperId";2;"shipName";"Francisco Pérez-Olaeta";"shipAddress";"123 6th Street";"shipCity";"Milwaukee";"shipState";"WI";"shipZip";"99999";"shipCountry";"USA";"shippingFee";300.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-04-08";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";48;"employeeId";4;"customerId";8;"orderDate";"2006-04-05";"shippedDate";"2006-04-05";"shipperId";2;"shipName";"Elizabeth Andersen";"shipAddress";"123 8th Street";"shipCity";"Portland";"shipState";"OR";"shipZip";"99999";"shipCountry";"USA";"shippingFee";50.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";50;"employeeId";9;"customerId";25;"orderDate";"2006-04-05";"shippedDate";"2006-04-05";"shipperId";1;"shipName";"John Rodman";"shipAddress";"789 25th Street";"shipCity";"Chicago";"shipState";"IL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Cash";"paidDate";"2006-04-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";51;"employeeId";9;"customerId";26;"orderDate";"2006-04-05";"shippedDate";"2006-04-05";"shipperId";3;"shipName";"Run Liu";"shipAddress";"789 26th Street";"shipCity";"Miami";"shipState";"FL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";60.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-04-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";55;"employeeId";1;"customerId";29;"orderDate";"2006-04-05";"shippedDate";"2006-04-05";"shipperId";2;"shipName";"Soo Jung Lee";"shipAddress";"789 29th Street";"shipCity";"Denver";"shipState";"CO";"shipZip";"99999";"shipCountry";"USA";"shippingFee";200.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";56;"employeeId";2;"customerId";6;"orderDate";"2006-04-03";"shippedDate";"2006-04-03";"shipperId";3;"shipName";"Francisco Pérez-Olaeta";"shipAddress";"123 6th Street";"shipCity";"Milwaukee";"shipState";"WI";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-03";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";57;"employeeId";9;"customerId";27;"orderDate";"2006-04-22";"shippedDate";"2006-04-22";"shipperId";2;"shipName";"Karen Toh";"shipAddress";"789 27th Street";"shipCity";"Las Vegas";"shipState";"NV";"shipZip";"99999";"shipCountry";"USA";"shippingFee";200.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-22";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";58;"employeeId";3;"customerId";4;"orderDate";"2006-04-22";"shippedDate";"2006-04-22";"shipperId";1;"shipName";"Christina Lee";"shipAddress";"123 4th Street";"shipCity";"New York";"shipState";"NY";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-04-22";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";59;"employeeId";4;"customerId";12;"orderDate";"2006-04-22";"shippedDate";"2006-04-22";"shipperId";2;"shipName";"John Edwards";"shipAddress";"123 12th Street";"shipCity";"Las Vegas";"shipState";"NV";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-04-22";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";60;"employeeId";6;"customerId";8;"orderDate";"2006-04-30";"shippedDate";"2006-04-30";"shipperId";3;"shipName";"Elizabeth Andersen";"shipAddress";"123 8th Street";"shipCity";"Portland";"shipState";"OR";"shipZip";"99999";"shipCountry";"USA";"shippingFee";50.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-04-30";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";61;"employeeId";9;"customerId";4;"orderDate";"2006-04-07";"shippedDate";"2006-04-07";"shipperId";3;"shipName";"Christina Lee";"shipAddress";"123 4th Street";"shipCity";"New York";"shipState";"NY";"shipZip";"99999";"shipCountry";"USA";"shippingFee";4.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-07";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";62;"employeeId";3;"customerId";29;"orderDate";"2006-04-12";"shippedDate";"2006-04-12";"shipperId";2;"shipName";"Soo Jung Lee";"shipAddress";"789 29th Street";"shipCity";"Denver";"shipState";"CO";"shipZip";"99999";"shipCountry";"USA";"shippingFee";7.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-04-12";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";63;"employeeId";4;"customerId";3;"orderDate";"2006-04-25";"shippedDate";"2006-04-25";"shipperId";2;"shipName";"Thomas Axen";"shipAddress";"123 3rd Street";"shipCity";"Los Angelas";"shipState";"CA";"shipZip";"99999";"shipCountry";"USA";"shippingFee";7.0000;"taxes";0.0000;"paymentType";"Cash";"paidDate";"2006-04-25";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";64;"employeeId";8;"customerId";6;"orderDate";"2006-05-09";"shippedDate";"2006-05-09";"shipperId";2;"shipName";"Francisco Pérez-Olaeta";"shipAddress";"123 6th Street";"shipCity";"Milwaukee";"shipState";"WI";"shipZip";"99999";"shipCountry";"USA";"shippingFee";12.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-05-09";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";65;"employeeId";9;"customerId";28;"orderDate";"2006-05-11";"shippedDate";"2006-05-11";"shipperId";3;"shipName";"Amritansh Raghav";"shipAddress";"789 28th Street";"shipCity";"Memphis";"shipState";"TN";"shipZip";"99999";"shipCountry";"USA";"shippingFee";10.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-05-11";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";66;"employeeId";3;"customerId";8;"orderDate";"2006-05-24";"shippedDate";"2006-05-24";"shipperId";3;"shipName";"Elizabeth Andersen";"shipAddress";"123 8th Street";"shipCity";"Portland";"shipState";"OR";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-05-24";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";67;"employeeId";4;"customerId";10;"orderDate";"2006-05-24";"shippedDate";"2006-05-24";"shipperId";2;"shipName";"Roland Wacker";"shipAddress";"123 10th Street";"shipCity";"Chicago";"shipState";"IL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";9.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-05-24";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";68;"employeeId";1;"customerId";7;"orderDate";"2006-05-24";"shippedDate";Null;"shipperId";Null;"shipName";"Ming-Yang Xie";"shipAddress";"123 7th Street";"shipCity";"Boise";"shipState";"ID";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";69;"employeeId";1;"customerId";10;"orderDate";"2006-05-24";"shippedDate";Null;"shipperId";1;"shipName";"Roland Wacker";"shipAddress";"123 10th Street";"shipCity";"Chicago";"shipState";"IL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";70;"employeeId";1;"customerId";11;"orderDate";"2006-05-24";"shippedDate";Null;"shipperId";3;"shipName";"Peter Krschne";"shipAddress";"123 11th Street";"shipCity";"Miami";"shipState";"FL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";71;"employeeId";1;"customerId";1;"orderDate";"2006-05-24";"shippedDate";Null;"shipperId";3;"shipName";"Anna Bedecs";"shipAddress";"123 1st Street";"shipCity";"Seattle";"shipState";"WA";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";72;"employeeId";1;"customerId";28;"orderDate";"2006-06-07";"shippedDate";"2006-06-07";"shipperId";3;"shipName";"Amritansh Raghav";"shipAddress";"789 28th Street";"shipCity";"Memphis";"shipState";"TN";"shipZip";"99999";"shipCountry";"USA";"shippingFee";40.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-06-07";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";73;"employeeId";7;"customerId";9;"orderDate";"2006-06-05";"shippedDate";"2006-06-05";"shipperId";1;"shipName";"Sven Mortensen";"shipAddress";"123 9th Street";"shipCity";"Salt Lake City";"shipState";"UT";"shipZip";"99999";"shipCountry";"USA";"shippingFee";100.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-06-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";74;"employeeId";6;"customerId";6;"orderDate";"2006-06-08";"shippedDate";"2006-06-08";"shipperId";2;"shipName";"Francisco Pérez-Olaeta";"shipAddress";"123 6th Street";"shipCity";"Milwaukee";"shipState";"WI";"shipZip";"99999";"shipCountry";"USA";"shippingFee";300.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-06-08";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";75;"employeeId";4;"customerId";8;"orderDate";"2006-06-05";"shippedDate";"2006-06-05";"shipperId";2;"shipName";"Elizabeth Andersen";"shipAddress";"123 8th Street";"shipCity";"Portland";"shipState";"OR";"shipZip";"99999";"shipCountry";"USA";"shippingFee";50.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-06-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";76;"employeeId";9;"customerId";25;"orderDate";"2006-06-05";"shippedDate";"2006-06-05";"shipperId";1;"shipName";"John Rodman";"shipAddress";"789 25th Street";"shipCity";"Chicago";"shipState";"IL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";5.0000;"taxes";0.0000;"paymentType";"Cash";"paidDate";"2006-06-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";77;"employeeId";9;"customerId";26;"orderDate";"2006-06-05";"shippedDate";"2006-06-05";"shipperId";3;"shipName";"Run Liu";"shipAddress";"789 26th Street";"shipCity";"Miami";"shipState";"FL";"shipZip";"99999";"shipCountry";"USA";"shippingFee";60.0000;"taxes";0.0000;"paymentType";"Credit Card";"paidDate";"2006-06-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";78;"employeeId";1;"customerId";29;"orderDate";"2006-06-05";"shippedDate";"2006-06-05";"shipperId";2;"shipName";"Soo Jung Lee";"shipAddress";"789 29th Street";"shipCity";"Denver";"shipState";"CO";"shipZip";"99999";"shipCountry";"USA";"shippingFee";200.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-06-05";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";79;"employeeId";2;"customerId";6;"orderDate";"2006-06-23";"shippedDate";"2006-06-23";"shipperId";3;"shipName";"Francisco Pérez-Olaeta";"shipAddress";"123 6th Street";"shipCity";"Milwaukee";"shipState";"WI";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";"Check";"paidDate";"2006-06-23";"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";3))
	$rows.push(New object("orderId";80;"employeeId";2;"customerId";4;"orderDate";"2006-04-25 17:03:55";"shippedDate";Null;"shipperId";Null;"shipName";"Christina Lee";"shipAddress";"123 4th Street";"shipCity";"New York";"shipState";"NY";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
	$rows.push(New object("orderId";81;"employeeId";2;"customerId";3;"orderDate";"2006-04-25 17:26:53";"shippedDate";Null;"shipperId";Null;"shipName";"Thomas Axen";"shipAddress";"123 3rd Street";"shipCity";"Los Angelas";"shipState";"CA";"shipZip";"99999";"shipCountry";"USA";"shippingFee";0.0000;"taxes";0.0000;"paymentType";Null;"paidDate";Null;"notes";Null;"taxRate";0;"taxStatusId";Null;"statusId";0))
For each ($row; $rows)
	$e:=ds.Orders.new()
	$e.orderId:=$row.orderId
	If ($row.employeeId=Null)
		$e.employee:=Null
	Else
		$e.employee:=ds.Employees.get($row.employeeId)
	End if
	If ($row.customerId=Null)
		$e.customer:=Null
	Else
		$e.customer:=ds.Customers.get($row.customerId)
	End if
	$e.orderDate:=NWDate($row.orderDate)
	$e.shippedDate:=NWDate($row.shippedDate)
	If ($row.shipperId=Null)
		$e.shipper:=Null
	Else
		$e.shipper:=ds.Shippers.get($row.shipperId)
	End if
	$e.shipName:=$row.shipName
	$e.shipAddress:=$row.shipAddress
	$e.shipCity:=$row.shipCity
	$e.shipState:=$row.shipState
	$e.shipZip:=$row.shipZip
	$e.shipCountry:=$row.shipCountry
	$e.shippingFee:=$row.shippingFee
	$e.taxes:=$row.taxes
	$e.paymentType:=$row.paymentType
	$e.paidDate:=NWDate($row.paidDate)
	$e.notes:=$row.notes
	$e.taxRate:=$row.taxRate
	If ($row.taxStatusId=Null)
		$e.taxStatus:=Null
	Else
		$e.taxStatus:=ds.OrdersTaxStatus.get($row.taxStatusId)
	End if
	If ($row.statusId=Null)
		$e.status:=Null
	Else
		$e.status:=ds.OrdersStatus.get($row.statusId)
	End if
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- OrderDetails (58 rows) ---
$rows:=New collection()
	$rows.push(New object("id";27;"orderId";30;"productId";34;"quantity";100.0000;"unitPrice";14.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";96;"inventoryId";83))
	$rows.push(New object("id";28;"orderId";30;"productId";80;"quantity";30.0000;"unitPrice";3.5000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";63))
	$rows.push(New object("id";29;"orderId";31;"productId";7;"quantity";10.0000;"unitPrice";30.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";64))
	$rows.push(New object("id";30;"orderId";31;"productId";51;"quantity";10.0000;"unitPrice";53.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";65))
	$rows.push(New object("id";31;"orderId";31;"productId";80;"quantity";10.0000;"unitPrice";3.5000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";66))
	$rows.push(New object("id";32;"orderId";32;"productId";1;"quantity";15.0000;"unitPrice";18.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";67))
	$rows.push(New object("id";33;"orderId";32;"productId";43;"quantity";20.0000;"unitPrice";46.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";68))
	$rows.push(New object("id";34;"orderId";33;"productId";19;"quantity";30.0000;"unitPrice";9.2000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";97;"inventoryId";81))
	$rows.push(New object("id";35;"orderId";34;"productId";19;"quantity";20.0000;"unitPrice";9.2000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";69))
	$rows.push(New object("id";36;"orderId";35;"productId";48;"quantity";10.0000;"unitPrice";12.7500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";70))
	$rows.push(New object("id";37;"orderId";36;"productId";41;"quantity";200.0000;"unitPrice";9.6500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";98;"inventoryId";79))
	$rows.push(New object("id";38;"orderId";37;"productId";8;"quantity";17.0000;"unitPrice";40.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";71))
	$rows.push(New object("id";39;"orderId";38;"productId";43;"quantity";300.0000;"unitPrice";46.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";99;"inventoryId";77))
	$rows.push(New object("id";40;"orderId";39;"productId";48;"quantity";100.0000;"unitPrice";12.7500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";100;"inventoryId";75))
	$rows.push(New object("id";41;"orderId";40;"productId";81;"quantity";200.0000;"unitPrice";2.9900;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";101;"inventoryId";73))
	$rows.push(New object("id";42;"orderId";41;"productId";43;"quantity";300.0000;"unitPrice";46.0000;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";102;"inventoryId";104))
	$rows.push(New object("id";43;"orderId";42;"productId";6;"quantity";10.0000;"unitPrice";25.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";84))
	$rows.push(New object("id";44;"orderId";42;"productId";4;"quantity";10.0000;"unitPrice";22.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";85))
	$rows.push(New object("id";45;"orderId";42;"productId";19;"quantity";10.0000;"unitPrice";9.2000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";103;"inventoryId";110))
	$rows.push(New object("id";46;"orderId";43;"productId";80;"quantity";20.0000;"unitPrice";3.5000;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";86))
	$rows.push(New object("id";47;"orderId";43;"productId";81;"quantity";50.0000;"unitPrice";2.9900;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";87))
	$rows.push(New object("id";48;"orderId";44;"productId";1;"quantity";25.0000;"unitPrice";18.0000;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";88))
	$rows.push(New object("id";49;"orderId";44;"productId";43;"quantity";25.0000;"unitPrice";46.0000;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";89))
	$rows.push(New object("id";50;"orderId";44;"productId";81;"quantity";25.0000;"unitPrice";2.9900;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";90))
	$rows.push(New object("id";51;"orderId";45;"productId";41;"quantity";50.0000;"unitPrice";9.6500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";104;"inventoryId";116))
	$rows.push(New object("id";52;"orderId";45;"productId";40;"quantity";50.0000;"unitPrice";18.4000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";91))
	$rows.push(New object("id";53;"orderId";46;"productId";57;"quantity";100.0000;"unitPrice";19.5000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";105;"inventoryId";101))
	$rows.push(New object("id";54;"orderId";46;"productId";72;"quantity";50.0000;"unitPrice";34.8000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";106;"inventoryId";114))
	$rows.push(New object("id";55;"orderId";47;"productId";34;"quantity";300.0000;"unitPrice";14.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";107;"inventoryId";108))
	$rows.push(New object("id";56;"orderId";48;"productId";8;"quantity";25.0000;"unitPrice";40.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";108;"inventoryId";106))
	$rows.push(New object("id";57;"orderId";48;"productId";19;"quantity";25.0000;"unitPrice";9.2000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";109;"inventoryId";112))
	$rows.push(New object("id";59;"orderId";50;"productId";21;"quantity";20.0000;"unitPrice";10.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";92))
	$rows.push(New object("id";60;"orderId";51;"productId";5;"quantity";25.0000;"unitPrice";21.3500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";93))
	$rows.push(New object("id";61;"orderId";51;"productId";41;"quantity";30.0000;"unitPrice";9.6500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";94))
	$rows.push(New object("id";62;"orderId";51;"productId";40;"quantity";30.0000;"unitPrice";18.4000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";95))
	$rows.push(New object("id";66;"orderId";56;"productId";48;"quantity";10.0000;"unitPrice";12.7500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";111;"inventoryId";99))
	$rows.push(New object("id";67;"orderId";55;"productId";34;"quantity";87.0000;"unitPrice";14.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";117))
	$rows.push(New object("id";68;"orderId";79;"productId";7;"quantity";30.0000;"unitPrice";30.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";119))
	$rows.push(New object("id";69;"orderId";79;"productId";51;"quantity";30.0000;"unitPrice";53.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";118))
	$rows.push(New object("id";70;"orderId";78;"productId";17;"quantity";40.0000;"unitPrice";39.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";120))
	$rows.push(New object("id";71;"orderId";77;"productId";6;"quantity";90.0000;"unitPrice";25.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";121))
	$rows.push(New object("id";72;"orderId";76;"productId";4;"quantity";30.0000;"unitPrice";22.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";122))
	$rows.push(New object("id";73;"orderId";75;"productId";48;"quantity";40.0000;"unitPrice";12.7500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";123))
	$rows.push(New object("id";74;"orderId";74;"productId";48;"quantity";40.0000;"unitPrice";12.7500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";124))
	$rows.push(New object("id";75;"orderId";73;"productId";41;"quantity";10.0000;"unitPrice";9.6500;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";125))
	$rows.push(New object("id";76;"orderId";72;"productId";43;"quantity";5.0000;"unitPrice";46.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";126))
	$rows.push(New object("id";77;"orderId";71;"productId";40;"quantity";40.0000;"unitPrice";18.4000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";127))
	$rows.push(New object("id";78;"orderId";70;"productId";8;"quantity";20.0000;"unitPrice";40.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";128))
	$rows.push(New object("id";79;"orderId";69;"productId";80;"quantity";15.0000;"unitPrice";3.5000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";129))
	$rows.push(New object("id";80;"orderId";67;"productId";74;"quantity";20.0000;"unitPrice";10.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";130))
	$rows.push(New object("id";81;"orderId";60;"productId";72;"quantity";40.0000;"unitPrice";34.8000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";131))
	$rows.push(New object("id";82;"orderId";63;"productId";3;"quantity";50.0000;"unitPrice";10.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";132))
	$rows.push(New object("id";83;"orderId";63;"productId";8;"quantity";3.0000;"unitPrice";40.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";133))
	$rows.push(New object("id";84;"orderId";58;"productId";20;"quantity";40.0000;"unitPrice";81.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";134))
	$rows.push(New object("id";85;"orderId";58;"productId";52;"quantity";40.0000;"unitPrice";7.0000;"discount";0;"statusId";2;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";135))
	$rows.push(New object("id";86;"orderId";80;"productId";56;"quantity";10.0000;"unitPrice";38.0000;"discount";0;"statusId";1;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";136))
	$rows.push(New object("id";90;"orderId";81;"productId";81;"quantity";0.0000;"unitPrice";2.9900;"discount";0;"statusId";5;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";Null))
	$rows.push(New object("id";91;"orderId";81;"productId";56;"quantity";0.0000;"unitPrice";38.0000;"discount";0;"statusId";0;"dateAllocated";Null;"purchaseOrderId";Null;"inventoryId";Null))
For each ($row; $rows)
	$e:=ds.OrderDetails.new()
	$e.id:=$row.id
	If ($row.orderId=Null)
		$e.order:=Null
	Else
		$e.order:=ds.Orders.get($row.orderId)
	End if
	If ($row.productId=Null)
		$e.product:=Null
	Else
		$e.product:=ds.Products.get($row.productId)
	End if
	$e.quantity:=$row.quantity
	$e.unitPrice:=$row.unitPrice
	$e.discount:=$row.discount
	If ($row.statusId=Null)
		$e.status:=Null
	Else
		$e.status:=ds.OrderDetailsStatus.get($row.statusId)
	End if
	$e.dateAllocated:=NWDate($row.dateAllocated)
	If ($row.purchaseOrderId=Null)
		$e.purchaseOrder:=Null
	Else
		$e.purchaseOrder:=ds.PurchaseOrders.get($row.purchaseOrderId)
	End if
	If ($row.inventoryId=Null)
		$e.inventoryTransaction:=Null
	Else
		$e.inventoryTransaction:=ds.InventoryTransactions.get($row.inventoryId)
	End if
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Invoices (35 rows) ---
$rows:=New collection()
	$rows.push(New object("invoiceId";5;"orderId";31;"invoiceDate";"2006-03-22 16:08:59";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";6;"orderId";32;"invoiceDate";"2006-03-22 16:10:27";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";7;"orderId";40;"invoiceDate";"2006-03-24 10:41:41";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";8;"orderId";39;"invoiceDate";"2006-03-24 10:55:46";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";9;"orderId";38;"invoiceDate";"2006-03-24 10:56:57";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";10;"orderId";37;"invoiceDate";"2006-03-24 10:57:38";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";11;"orderId";36;"invoiceDate";"2006-03-24 10:58:40";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";12;"orderId";35;"invoiceDate";"2006-03-24 10:59:41";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";13;"orderId";34;"invoiceDate";"2006-03-24 11:00:55";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";14;"orderId";33;"invoiceDate";"2006-03-24 11:02:02";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";15;"orderId";30;"invoiceDate";"2006-03-24 11:03:00";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";16;"orderId";56;"invoiceDate";"2006-04-03 13:50:15";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";17;"orderId";55;"invoiceDate";"2006-04-04 11:05:04";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";18;"orderId";51;"invoiceDate";"2006-04-04 11:06:13";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";19;"orderId";50;"invoiceDate";"2006-04-04 11:06:56";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";20;"orderId";48;"invoiceDate";"2006-04-04 11:07:37";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";21;"orderId";47;"invoiceDate";"2006-04-04 11:08:14";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";22;"orderId";46;"invoiceDate";"2006-04-04 11:08:49";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";23;"orderId";45;"invoiceDate";"2006-04-04 11:09:24";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";24;"orderId";79;"invoiceDate";"2006-04-04 11:35:54";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";25;"orderId";78;"invoiceDate";"2006-04-04 11:36:21";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";26;"orderId";77;"invoiceDate";"2006-04-04 11:36:47";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";27;"orderId";76;"invoiceDate";"2006-04-04 11:37:09";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";28;"orderId";75;"invoiceDate";"2006-04-04 11:37:49";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";29;"orderId";74;"invoiceDate";"2006-04-04 11:38:11";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";30;"orderId";73;"invoiceDate";"2006-04-04 11:38:32";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";31;"orderId";72;"invoiceDate";"2006-04-04 11:38:53";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";32;"orderId";71;"invoiceDate";"2006-04-04 11:39:29";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";33;"orderId";70;"invoiceDate";"2006-04-04 11:39:53";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";34;"orderId";69;"invoiceDate";"2006-04-04 11:40:16";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";35;"orderId";67;"invoiceDate";"2006-04-04 11:40:38";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";36;"orderId";42;"invoiceDate";"2006-04-04 11:41:14";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";37;"orderId";60;"invoiceDate";"2006-04-04 11:41:45";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";38;"orderId";63;"invoiceDate";"2006-04-04 11:42:26";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
	$rows.push(New object("invoiceId";39;"orderId";58;"invoiceDate";"2006-04-04 11:43:08";"dueDate";Null;"tax";0.0000;"shipping";0.0000;"amountDue";0.0000))
For each ($row; $rows)
	$e:=ds.Invoices.new()
	$e.invoiceId:=$row.invoiceId
	If ($row.orderId=Null)
		$e.order:=Null
	Else
		$e.order:=ds.Orders.get($row.orderId)
	End if
	$e.invoiceDate:=NWDate($row.invoiceDate)
	$e.dueDate:=NWDate($row.dueDate)
	$e.tax:=$row.tax
	$e.shipping:=$row.shipping
	$e.amountDue:=$row.amountDue
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- PurchaseOrderStatus (4 rows) ---
$rows:=New collection()
	$rows.push(New object("statusId";0;"status";"New"))
	$rows.push(New object("statusId";1;"status";"Submitted"))
	$rows.push(New object("statusId";2;"status";"Approved"))
	$rows.push(New object("statusId";3;"status";"Closed"))
For each ($row; $rows)
	$e:=ds.PurchaseOrderStatus.new()
	$e.statusId:=$row.statusId
	$e.status:=$row.status
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- PurchaseOrders (28 rows) ---
$rows:=New collection()
	$rows.push(New object("purchaseOrderId";90;"supplierId";1;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";91;"supplierId";3;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";92;"supplierId";2;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";93;"supplierId";5;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";94;"supplierId";6;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";95;"supplierId";4;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";96;"supplierId";1;"createdById";5;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #30";"approvedById";2;"approvedDate";"2006-01-22";"submittedById";5))
	$rows.push(New object("purchaseOrderId";97;"supplierId";2;"createdById";7;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #33";"approvedById";2;"approvedDate";"2006-01-22";"submittedById";7))
	$rows.push(New object("purchaseOrderId";98;"supplierId";2;"createdById";4;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #36";"approvedById";2;"approvedDate";"2006-01-22";"submittedById";4))
	$rows.push(New object("purchaseOrderId";99;"supplierId";1;"createdById";3;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #38";"approvedById";2;"approvedDate";"2006-01-22";"submittedById";3))
	$rows.push(New object("purchaseOrderId";100;"supplierId";2;"createdById";9;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #39";"approvedById";2;"approvedDate";"2006-01-22";"submittedById";9))
	$rows.push(New object("purchaseOrderId";101;"supplierId";1;"createdById";2;"submittedDate";"2006-01-14";"creationDate";"2006-01-22";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #40";"approvedById";2;"approvedDate";"2006-01-22";"submittedById";2))
	$rows.push(New object("purchaseOrderId";102;"supplierId";1;"createdById";1;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #41";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";1))
	$rows.push(New object("purchaseOrderId";103;"supplierId";2;"createdById";1;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #42";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";1))
	$rows.push(New object("purchaseOrderId";104;"supplierId";2;"createdById";1;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #45";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";1))
	$rows.push(New object("purchaseOrderId";105;"supplierId";5;"createdById";7;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";"Check";"notes";"Purchase generated based on Order #46";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";7))
	$rows.push(New object("purchaseOrderId";106;"supplierId";6;"createdById";7;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #46";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";7))
	$rows.push(New object("purchaseOrderId";107;"supplierId";1;"createdById";6;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #47";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";6))
	$rows.push(New object("purchaseOrderId";108;"supplierId";2;"createdById";4;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #48";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";4))
	$rows.push(New object("purchaseOrderId";109;"supplierId";2;"createdById";4;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #48";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";4))
	$rows.push(New object("purchaseOrderId";110;"supplierId";1;"createdById";3;"submittedDate";"2006-03-24";"creationDate";"2006-03-24";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #49";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";3))
	$rows.push(New object("purchaseOrderId";111;"supplierId";1;"createdById";2;"submittedDate";"2006-03-31";"creationDate";"2006-03-31";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";"Purchase generated based on Order #56";"approvedById";2;"approvedDate";"2006-04-04";"submittedById";2))
	$rows.push(New object("purchaseOrderId";140;"supplierId";6;"createdById";Null;"submittedDate";"2006-04-25";"creationDate";"2006-04-25 16:40:51";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-04-25 16:41:33";"submittedById";2))
	$rows.push(New object("purchaseOrderId";141;"supplierId";8;"createdById";Null;"submittedDate";"2006-04-25";"creationDate";"2006-04-25 17:10:35";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";2;"approvedDate";"2006-04-25 17:10:55";"submittedById";2))
	$rows.push(New object("purchaseOrderId";142;"supplierId";8;"createdById";Null;"submittedDate";"2006-04-25";"creationDate";"2006-04-25 17:18:29";"statusId";2;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";"Check";"notes";Null;"approvedById";2;"approvedDate";"2006-04-25 17:18:51";"submittedById";2))
	$rows.push(New object("purchaseOrderId";146;"supplierId";2;"createdById";2;"submittedDate";"2006-04-26 18:26:37";"creationDate";"2006-04-26 18:26:37";"statusId";1;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";Null;"approvedDate";Null;"submittedById";2))
	$rows.push(New object("purchaseOrderId";147;"supplierId";7;"createdById";2;"submittedDate";"2006-04-26 18:33:28";"creationDate";"2006-04-26 18:33:28";"statusId";1;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";Null;"approvedDate";Null;"submittedById";2))
	$rows.push(New object("purchaseOrderId";148;"supplierId";5;"createdById";2;"submittedDate";"2006-04-26 18:33:52";"creationDate";"2006-04-26 18:33:52";"statusId";1;"expectedDate";Null;"shippingFee";0.0000;"taxes";0.0000;"paymentDate";Null;"paymentAmount";0.0000;"paymentMethod";Null;"notes";Null;"approvedById";Null;"approvedDate";Null;"submittedById";2))
For each ($row; $rows)
	$e:=ds.PurchaseOrders.new()
	$e.purchaseOrderId:=$row.purchaseOrderId
	If ($row.supplierId=Null)
		$e.supplier:=Null
	Else
		$e.supplier:=ds.Suppliers.get($row.supplierId)
	End if
	If ($row.createdById=Null)
		$e.createdBy:=Null
	Else
		$e.createdBy:=ds.Employees.get($row.createdById)
	End if
	$e.submittedDate:=NWDate($row.submittedDate)
	$e.creationDate:=NWDate($row.creationDate)
	If ($row.statusId=Null)
		$e.status:=Null
	Else
		$e.status:=ds.PurchaseOrderStatus.get($row.statusId)
	End if
	$e.expectedDate:=NWDate($row.expectedDate)
	$e.shippingFee:=$row.shippingFee
	$e.taxes:=$row.taxes
	$e.paymentDate:=NWDate($row.paymentDate)
	$e.paymentAmount:=$row.paymentAmount
	$e.paymentMethod:=$row.paymentMethod
	$e.notes:=$row.notes
	If ($row.approvedById=Null)
		$e.approvedBy:=Null
	Else
		$e.approvedBy:=ds.Employees.get($row.approvedById)
	End if
	$e.approvedDate:=NWDate($row.approvedDate)
	If ($row.submittedById=Null)
		$e.submittedBy:=Null
	Else
		$e.submittedBy:=ds.Employees.get($row.submittedById)
	End if
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- PurchaseOrderDetails (55 rows) ---
$rows:=New collection()
	$rows.push(New object("id";238;"purchaseOrderId";90;"productId";1;"quantity";40.0000;"unitCost";14.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";59))
	$rows.push(New object("id";239;"purchaseOrderId";91;"productId";3;"quantity";100.0000;"unitCost";8.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";54))
	$rows.push(New object("id";240;"purchaseOrderId";91;"productId";4;"quantity";40.0000;"unitCost";16.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";55))
	$rows.push(New object("id";241;"purchaseOrderId";91;"productId";5;"quantity";40.0000;"unitCost";16.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";56))
	$rows.push(New object("id";242;"purchaseOrderId";92;"productId";6;"quantity";100.0000;"unitCost";19.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";40))
	$rows.push(New object("id";243;"purchaseOrderId";92;"productId";7;"quantity";40.0000;"unitCost";22.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";41))
	$rows.push(New object("id";244;"purchaseOrderId";92;"productId";8;"quantity";40.0000;"unitCost";30.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";42))
	$rows.push(New object("id";245;"purchaseOrderId";92;"productId";14;"quantity";40.0000;"unitCost";17.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";43))
	$rows.push(New object("id";246;"purchaseOrderId";92;"productId";17;"quantity";40.0000;"unitCost";29.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";44))
	$rows.push(New object("id";247;"purchaseOrderId";92;"productId";19;"quantity";20.0000;"unitCost";7.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";45))
	$rows.push(New object("id";248;"purchaseOrderId";92;"productId";20;"quantity";40.0000;"unitCost";61.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";46))
	$rows.push(New object("id";249;"purchaseOrderId";92;"productId";21;"quantity";20.0000;"unitCost";8.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";47))
	$rows.push(New object("id";250;"purchaseOrderId";90;"productId";34;"quantity";60.0000;"unitCost";10.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";60))
	$rows.push(New object("id";251;"purchaseOrderId";92;"productId";40;"quantity";120.0000;"unitCost";14.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";48))
	$rows.push(New object("id";252;"purchaseOrderId";92;"productId";41;"quantity";40.0000;"unitCost";7.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";49))
	$rows.push(New object("id";253;"purchaseOrderId";90;"productId";43;"quantity";100.0000;"unitCost";34.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";61))
	$rows.push(New object("id";254;"purchaseOrderId";92;"productId";48;"quantity";100.0000;"unitCost";10.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";50))
	$rows.push(New object("id";255;"purchaseOrderId";92;"productId";51;"quantity";40.0000;"unitCost";40.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";51))
	$rows.push(New object("id";256;"purchaseOrderId";93;"productId";52;"quantity";100.0000;"unitCost";5.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";37))
	$rows.push(New object("id";257;"purchaseOrderId";93;"productId";56;"quantity";120.0000;"unitCost";28.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";38))
	$rows.push(New object("id";258;"purchaseOrderId";93;"productId";57;"quantity";80.0000;"unitCost";15.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";39))
	$rows.push(New object("id";259;"purchaseOrderId";91;"productId";65;"quantity";40.0000;"unitCost";16.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";57))
	$rows.push(New object("id";260;"purchaseOrderId";91;"productId";66;"quantity";80.0000;"unitCost";13.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";58))
	$rows.push(New object("id";261;"purchaseOrderId";94;"productId";72;"quantity";40.0000;"unitCost";26.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";36))
	$rows.push(New object("id";262;"purchaseOrderId";92;"productId";74;"quantity";20.0000;"unitCost";8.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";52))
	$rows.push(New object("id";263;"purchaseOrderId";92;"productId";77;"quantity";60.0000;"unitCost";10.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";53))
	$rows.push(New object("id";264;"purchaseOrderId";95;"productId";80;"quantity";75.0000;"unitCost";3.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";35))
	$rows.push(New object("id";265;"purchaseOrderId";90;"productId";81;"quantity";125.0000;"unitCost";2.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";62))
	$rows.push(New object("id";266;"purchaseOrderId";96;"productId";34;"quantity";100.0000;"unitCost";10.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";82))
	$rows.push(New object("id";267;"purchaseOrderId";97;"productId";19;"quantity";30.0000;"unitCost";7.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";80))
	$rows.push(New object("id";268;"purchaseOrderId";98;"productId";41;"quantity";200.0000;"unitCost";7.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";78))
	$rows.push(New object("id";269;"purchaseOrderId";99;"productId";43;"quantity";300.0000;"unitCost";34.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";76))
	$rows.push(New object("id";270;"purchaseOrderId";100;"productId";48;"quantity";100.0000;"unitCost";10.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";74))
	$rows.push(New object("id";271;"purchaseOrderId";101;"productId";81;"quantity";200.0000;"unitCost";2.0000;"dateReceived";"2006-01-22";"postedToInventory";True;"inventoryId";72))
	$rows.push(New object("id";272;"purchaseOrderId";102;"productId";43;"quantity";300.0000;"unitCost";34.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";273;"purchaseOrderId";103;"productId";19;"quantity";10.0000;"unitCost";7.0000;"dateReceived";"2006-04-17";"postedToInventory";True;"inventoryId";111))
	$rows.push(New object("id";274;"purchaseOrderId";104;"productId";41;"quantity";50.0000;"unitCost";7.0000;"dateReceived";"2006-04-06";"postedToInventory";True;"inventoryId";115))
	$rows.push(New object("id";275;"purchaseOrderId";105;"productId";57;"quantity";100.0000;"unitCost";15.0000;"dateReceived";"2006-04-05";"postedToInventory";True;"inventoryId";100))
	$rows.push(New object("id";276;"purchaseOrderId";106;"productId";72;"quantity";50.0000;"unitCost";26.0000;"dateReceived";"2006-04-05";"postedToInventory";True;"inventoryId";113))
	$rows.push(New object("id";277;"purchaseOrderId";107;"productId";34;"quantity";300.0000;"unitCost";10.0000;"dateReceived";"2006-04-05";"postedToInventory";True;"inventoryId";107))
	$rows.push(New object("id";278;"purchaseOrderId";108;"productId";8;"quantity";25.0000;"unitCost";30.0000;"dateReceived";"2006-04-05";"postedToInventory";True;"inventoryId";105))
	$rows.push(New object("id";279;"purchaseOrderId";109;"productId";19;"quantity";25.0000;"unitCost";7.0000;"dateReceived";"2006-04-05";"postedToInventory";True;"inventoryId";109))
	$rows.push(New object("id";280;"purchaseOrderId";110;"productId";43;"quantity";250.0000;"unitCost";34.0000;"dateReceived";"2006-04-10";"postedToInventory";True;"inventoryId";103))
	$rows.push(New object("id";281;"purchaseOrderId";90;"productId";1;"quantity";40.0000;"unitCost";14.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";282;"purchaseOrderId";92;"productId";19;"quantity";20.0000;"unitCost";7.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";283;"purchaseOrderId";111;"productId";34;"quantity";50.0000;"unitCost";10.0000;"dateReceived";"2006-04-04";"postedToInventory";True;"inventoryId";102))
	$rows.push(New object("id";285;"purchaseOrderId";91;"productId";3;"quantity";50.0000;"unitCost";8.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";286;"purchaseOrderId";91;"productId";4;"quantity";40.0000;"unitCost";16.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";288;"purchaseOrderId";140;"productId";85;"quantity";10.0000;"unitCost";9.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";289;"purchaseOrderId";141;"productId";6;"quantity";10.0000;"unitCost";18.7500;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";290;"purchaseOrderId";142;"productId";1;"quantity";1.0000;"unitCost";13.5000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";292;"purchaseOrderId";146;"productId";20;"quantity";40.0000;"unitCost";60.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";293;"purchaseOrderId";146;"productId";51;"quantity";40.0000;"unitCost";39.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";294;"purchaseOrderId";147;"productId";40;"quantity";120.0000;"unitCost";13.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
	$rows.push(New object("id";295;"purchaseOrderId";148;"productId";72;"quantity";40.0000;"unitCost";26.0000;"dateReceived";Null;"postedToInventory";False;"inventoryId";Null))
For each ($row; $rows)
	$e:=ds.PurchaseOrderDetails.new()
	$e.id:=$row.id
	If ($row.purchaseOrderId=Null)
		$e.purchaseOrder:=Null
	Else
		$e.purchaseOrder:=ds.PurchaseOrders.get($row.purchaseOrderId)
	End if
	If ($row.productId=Null)
		$e.product:=Null
	Else
		$e.product:=ds.Products.get($row.productId)
	End if
	$e.quantity:=$row.quantity
	$e.unitCost:=$row.unitCost
	$e.dateReceived:=NWDate($row.dateReceived)
	$e.postedToInventory:=$row.postedToInventory
	If ($row.inventoryId=Null)
		$e.inventoryTransaction:=Null
	Else
		$e.inventoryTransaction:=ds.InventoryTransactions.get($row.inventoryId)
	End if
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- SalesReports (5 rows) ---
$rows:=New collection()
	$rows.push(New object("groupBy";"Category";"display";"Category";"title";"Sales By Category";"filterRowSource";"SELECT DISTINCT [Category] FROM [Products] ORDER BY [Category];";"isDefault";False))
	$rows.push(New object("groupBy";"Country/Region";"display";"Country/Region";"title";"Sales By Country";"filterRowSource";"SELECT DISTINCT [Country/Region] FROM [Customers Extended] ORDER BY [Country/Region];";"isDefault";False))
	$rows.push(New object("groupBy";"Customer ID";"display";"Customer";"title";"Sales By Customer";"filterRowSource";"SELECT DISTINCT [Company] FROM [Customers Extended] ORDER BY [Company];";"isDefault";False))
	$rows.push(New object("groupBy";"Employee ID";"display";"Employee";"title";"Sales By Employee";"filterRowSource";"SELECT DISTINCT [Employee Name] FROM [Employees Extended] ORDER BY [Employee Name];";"isDefault";False))
	$rows.push(New object("groupBy";"Product ID";"display";"Product";"title";"Sales by Product";"filterRowSource";"SELECT DISTINCT [Product Name] FROM [Products] ORDER BY [Product Name];";"isDefault";True))
For each ($row; $rows)
	$e:=ds.SalesReports.new()
	$e.groupBy:=$row.groupBy
	$e.display:=$row.display
	$e.title:=$row.title
	$e.filterRowSource:=$row.filterRowSource
	$e.isDefault:=$row.isDefault
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

// --- Strings (62 rows) ---
$rows:=New collection()
	$rows.push(New object("stringId";2;"stringData";"Northwind Traders"))
	$rows.push(New object("stringId";3;"stringData";"Cannot remove posted inventory!"))
	$rows.push(New object("stringId";4;"stringData";"Back ordered product filled for Order #|"))
	$rows.push(New object("stringId";5;"stringData";"Discounted price below cost!"))
	$rows.push(New object("stringId";6;"stringData";"Insufficient inventory."))
	$rows.push(New object("stringId";7;"stringData";"Insufficient inventory. Do you want to create a purchase order?"))
	$rows.push(New object("stringId";8;"stringData";"Purchase orders were successfully created for | products"))
	$rows.push(New object("stringId";9;"stringData";"There are no products below their respective reorder levels"))
	$rows.push(New object("stringId";10;"stringData";"Must specify customer name!"))
	$rows.push(New object("stringId";11;"stringData";"Restocking will generate purchase orders for all products below desired inventory levels.  Do you want to continue?"))
	$rows.push(New object("stringId";12;"stringData";"Cannot create purchase order.  No suppliers listed for specified product"))
	$rows.push(New object("stringId";13;"stringData";"Discounted price is below cost!"))
	$rows.push(New object("stringId";14;"stringData";"Do you want to continue?"))
	$rows.push(New object("stringId";15;"stringData";"Order is already invoiced. Do you want to print the invoice?"))
	$rows.push(New object("stringId";16;"stringData";"Order does not contain any line items"))
	$rows.push(New object("stringId";17;"stringData";"Cannot create invoice!  Inventory has not been allocated for each specified product."))
	$rows.push(New object("stringId";18;"stringData";"Sorry, there are no sales in the specified time period"))
	$rows.push(New object("stringId";19;"stringData";"Product successfully restocked."))
	$rows.push(New object("stringId";21;"stringData";"Product does not need restocking! Product is already at desired inventory level."))
	$rows.push(New object("stringId";22;"stringData";"Product restocking failed!"))
	$rows.push(New object("stringId";23;"stringData";"Invalid login specified!"))
	$rows.push(New object("stringId";24;"stringData";"Must first select reported!"))
	$rows.push(New object("stringId";25;"stringData";"Changing supplier will remove purchase line items, continue?"))
	$rows.push(New object("stringId";26;"stringData";"Purchase orders were successfully submitted for | products.  Do you want to view the restocking report?"))
	$rows.push(New object("stringId";27;"stringData";"There was an error attempting to restock inventory levels."))
	$rows.push(New object("stringId";28;"stringData";"| product(s) were successfully restocked.  Do you want to view the restocking report?"))
	$rows.push(New object("stringId";29;"stringData";"You cannot remove purchase line items already posted to inventory!"))
	$rows.push(New object("stringId";30;"stringData";"There was an error removing one or more purchase line items."))
	$rows.push(New object("stringId";31;"stringData";"You cannot modify quantity for purchased product already received or posted to inventory."))
	$rows.push(New object("stringId";32;"stringData";"You cannot modify price for purchased product already received or posted to inventory."))
	$rows.push(New object("stringId";33;"stringData";"Product has been successfully posted to inventory."))
	$rows.push(New object("stringId";34;"stringData";"Sorry, product cannot be successfully posted to inventory."))
	$rows.push(New object("stringId";35;"stringData";"There are orders with this product on back order.  Would you like to fill them now?"))
	$rows.push(New object("stringId";36;"stringData";"Cannot post product to inventory without specifying received date!"))
	$rows.push(New object("stringId";37;"stringData";"Do you want to post received product to inventory?"))
	$rows.push(New object("stringId";38;"stringData";"Initialize purchase, orders, and inventory data?"))
	$rows.push(New object("stringId";39;"stringData";"Must first specify employee name!"))
	$rows.push(New object("stringId";40;"stringData";"Specified user must be logged in to approve purchase!"))
	$rows.push(New object("stringId";41;"stringData";"Purchase order must contain completed line items before it can be approved"))
	$rows.push(New object("stringId";42;"stringData";"Sorry, you do not have permission to approve purchases."))
	$rows.push(New object("stringId";43;"stringData";"Purchase successfully approved"))
	$rows.push(New object("stringId";44;"stringData";"Purchase cannot be approved"))
	$rows.push(New object("stringId";45;"stringData";"Purchase successfully submitted for approval"))
	$rows.push(New object("stringId";46;"stringData";"Purchase cannot be submitted for approval"))
	$rows.push(New object("stringId";47;"stringData";"Sorry, purchase order does not contain line items"))
	$rows.push(New object("stringId";48;"stringData";"Do you want to cancel this order?"))
	$rows.push(New object("stringId";49;"stringData";"Canceling an order will permanently delete the order.  Are you sure you want to cancel?"))
	$rows.push(New object("stringId";100;"stringData";"Your order was successfully canceled."))
	$rows.push(New object("stringId";101;"stringData";"Cannot cancel an order that has items received and posted to inventory."))
	$rows.push(New object("stringId";102;"stringData";"There was an error trying to cancel this order."))
	$rows.push(New object("stringId";103;"stringData";"The invoice for this order has not yet been created."))
	$rows.push(New object("stringId";104;"stringData";"Shipping information is not complete.  Please specify all shipping information and try again."))
	$rows.push(New object("stringId";105;"stringData";"Cannot mark as shipped.  Order must first be invoiced!"))
	$rows.push(New object("stringId";106;"stringData";"Cannot cancel an order that has already shipped!"))
	$rows.push(New object("stringId";107;"stringData";"Must first specify salesperson!"))
	$rows.push(New object("stringId";108;"stringData";"Order is now marked closed."))
	$rows.push(New object("stringId";109;"stringData";"Order must first be marked shipped before closing."))
	$rows.push(New object("stringId";110;"stringData";"Must first specify payment information!"))
	$rows.push(New object("stringId";111;"stringData";"There was an error attempting to restock inventory levels.  | product(s) were successfully restocked."))
	$rows.push(New object("stringId";112;"stringData";"You must supply a Unit Cost."))
	$rows.push(New object("stringId";113;"stringData";"Fill back ordered product, Order #|"))
	$rows.push(New object("stringId";114;"stringData";"Purchase generated based on Order #|"))
For each ($row; $rows)
	$e:=ds.Strings.new()
	$e.stringId:=$row.stringId
	$e.stringData:=$row.stringData
	$status:=$e.save()
	If ($status.success=False)
		$failures:=$failures+1
	End if
End for each

If ($failures>0)
	ALERT("SeedData: "+String($failures)+" record(s) failed to save")
End if
