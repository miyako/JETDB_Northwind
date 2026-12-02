#!/usr/bin/env python3
"""Generate the JETDB_Northwind 4D project from a jetdb dump directory.

Usage: python3 tools/generate_port.py /tmp/nw-dump
Emits Project/ tree (catalog, methods, forms, boilerplate). Idempotent.
"""
import csv, json, os, sys

DUMP = sys.argv[1] if len(sys.argv) > 1 else "/tmp/nw-dump"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PROJ = os.path.join(ROOT, "Project")
SRC = os.path.join(PROJ, "Sources")

def rows(t):
    name = t["csv"] if isinstance(t, dict) else t
    with open(os.path.join(DUMP, "csv", name + ".csv"), newline='', encoding='utf-8') as f:
        return list(csv.reader(f))

def header(t):
    return rows(t)[0]

def data(t):
    return rows(t)[1:]

# ---------------------------------------------------------------- spec
# kind: alpha|text|date|real|long|bool|fk
CONTACT = [
    ("company", "Company", "alpha"), ("lastName", "Last Name", "alpha"),
    ("firstName", "First Name", "alpha"), ("email", "E-mail Address", "alpha"),
    ("jobTitle", "Job Title", "alpha"), ("businessPhone", "Business Phone", "alpha"),
    ("homePhone", "Home Phone", "alpha"), ("mobilePhone", "Mobile Phone", "alpha"),
    ("faxNumber", "Fax Number", "alpha"), ("address", "Address", "alpha"),
    ("city", "City", "alpha"), ("state", "State/Province", "alpha"),
    ("zip", "ZIP/Postal Code", "alpha"), ("country", "Country/Region", "alpha"),
    ("webPage", "Web Page", "text"), ("notes", "Notes", "text"),
]

def contact_fields():
    return [(n, a, k) for n, a, k in CONTACT]

TABLES = []  # dicts: name, csv, pk, pkAuto, fields[(4d,access,kind)], fk{field:(reftable,refpk,nton,nton1)}

def T(name, csvname, pk, fields, fks=None, pkAuto=False, surrogate=False):
    TABLES.append(dict(name=name, csv=csvname, pk=pk, pkAuto=pkAuto,
                       fields=fields, fk=fks or {}, surrogate=surrogate))

# contact tables
for nm, disp in [("Customers","customer"),("Employees","employee"),
                 ("Shippers","shipper"),("Suppliers","supplier")]:
    T(nm, nm, "id", [("id","ID","long")] + contact_fields())

T("Privileges", "Privileges", "privilegeId",
  [("privilegeId","Privilege ID","long"),("privilegeName","Privilege Name","alpha")])

T("EmployeePrivileges", "Employee Privileges", "id",
  [("id",None,"long"),("employeeId","Employee ID","fk"),("privilegeId","Privilege ID","fk")],
  {"employeeId":("Employees","id","employee"),
   "privilegeId":("Privileges","privilegeId","privilege")}, pkAuto=True, surrogate=True)

T("InventoryTransactionTypes", "Inventory Transaction Types", "id",
  [("id","ID","long"),("typeName","Type Name","alpha")])

T("InventoryTransactions", "Inventory Transactions", "transactionId",
  [("transactionId","Transaction ID","long"),
   ("transactionType","Transaction Type","fk"),
   ("createdDate","Transaction Created Date","date"),
   ("modifiedDate","Transaction Modified Date","date"),
   ("productId","Product ID","fk"),("quantity","Quantity","real"),
   ("purchaseOrderId","Purchase Order ID","fk"),
   ("customerOrderId","Customer Order ID","fk"),("comments","Comments","text")],
  {"transactionType":("InventoryTransactionTypes","id","transactionType"),
   "productId":("Products","id","product"),
   "purchaseOrderId":("PurchaseOrders","purchaseOrderId","purchaseOrder"),
   "customerOrderId":("Orders","orderId","customerOrder")})

T("Invoices", "Invoices", "invoiceId",
  [("invoiceId","Invoice ID","long"),("orderId","Order ID","fk"),
   ("invoiceDate","Invoice Date","date"),("dueDate","Due Date","date"),
   ("tax","Tax","real"),("shipping","Shipping","real"),("amountDue","Amount Due","real")],
  {"orderId":("Orders","orderId","order")})

T("OrderDetailsStatus", "Order Details Status", "statusId",
  [("statusId","Status ID","long"),("statusName","Status Name","alpha")])

T("OrdersStatus", "Orders Status", "statusId",
  [("statusId","Status ID","long"),("statusName","Status Name","alpha")])

T("OrdersTaxStatus", "Orders Tax Status", "id",
  [("id","ID","long"),("taxStatusName","Tax Status Name","alpha")])

T("Orders", "Orders", "orderId",
  [("orderId","Order ID","long"),("employeeId","Employee ID","fk"),
   ("customerId","Customer ID","fk"),("orderDate","Order Date","date"),
   ("shippedDate","Shipped Date","date"),("shipperId","Shipper ID","fk"),
   ("shipName","Ship Name","alpha"),("shipAddress","Ship Address","alpha"),
   ("shipCity","Ship City","alpha"),("shipState","Ship State/Province","alpha"),
   ("shipZip","Ship ZIP/Postal Code","alpha"),("shipCountry","Ship Country/Region","alpha"),
   ("shippingFee","Shipping Fee","real"),("taxes","Taxes","real"),
   ("paymentType","Payment Type","alpha"),("paidDate","Paid Date","date"),
   ("notes","Notes","text"),("taxRate","Tax Rate","real"),
   ("taxStatusId","Tax Status","fk"),("statusId","Status ID","fk")],
  {"employeeId":("Employees","id","employee"),
   "customerId":("Customers","id","customer"),
   "shipperId":("Shippers","id","shipper"),
   "taxStatusId":("OrdersTaxStatus","id","taxStatus"),
   "statusId":("OrdersStatus","statusId","status")})

T("OrderDetails", "Order Details", "id",
  [("id","ID","long"),("orderId","Order ID","fk"),("productId","Product ID","fk"),
   ("quantity","Quantity","real"),("unitPrice","Unit Price","real"),
   ("discount","Discount","real"),("statusId","Status ID","fk"),
   ("dateAllocated","Date Allocated","date"),
   ("purchaseOrderId","Purchase Order ID","fk"),("inventoryId","Inventory ID","fk")],
  {"orderId":("Orders","orderId","order"),"productId":("Products","id","product"),
   "statusId":("OrderDetailsStatus","statusId","status"),
   "purchaseOrderId":("PurchaseOrders","purchaseOrderId","purchaseOrder"),
   "inventoryId":("InventoryTransactions","transactionId","inventoryTransaction")})

T("Products", "Products", "id",
  [("id","ID","long"),("productCode","Product Code","alpha"),
   ("productName","Product Name","alpha"),("description","Description","text"),
   ("standardCost","Standard Cost","real"),("listPrice","List Price","real"),
   ("reorderLevel","Reorder Level","long"),("targetLevel","Target Level","long"),
   ("quantityPerUnit","Quantity Per Unit","alpha"),("discontinued","Discontinued","bool"),
   ("minReorderQuantity","Minimum Reorder Quantity","long"),("category","Category","alpha")])

T("PurchaseOrderDetails", "Purchase Order Details", "id",
  [("id","ID","long"),("purchaseOrderId","Purchase Order ID","fk"),
   ("productId","Product ID","fk"),("quantity","Quantity","real"),
   ("unitCost","Unit Cost","real"),("dateReceived","Date Received","date"),
   ("postedToInventory","Posted To Inventory","bool"),("inventoryId","Inventory ID","fk")],
  {"purchaseOrderId":("PurchaseOrders","purchaseOrderId","purchaseOrder"),
   "productId":("Products","id","product"),
   "inventoryId":("InventoryTransactions","transactionId","inventoryTransaction")})

T("PurchaseOrderStatus", "Purchase Order Status", "statusId",
  [("statusId","Status ID","long"),("status","Status","alpha")])

T("PurchaseOrders", "Purchase Orders", "purchaseOrderId",
  [("purchaseOrderId","Purchase Order ID","long"),("supplierId","Supplier ID","fk"),
   ("createdById","Created By","fk"),("submittedDate","Submitted Date","date"),
   ("creationDate","Creation Date","date"),("statusId","Status ID","fk"),
   ("expectedDate","Expected Date","date"),("shippingFee","Shipping Fee","real"),
   ("taxes","Taxes","real"),("paymentDate","Payment Date","date"),
   ("paymentAmount","Payment Amount","real"),("paymentMethod","Payment Method","alpha"),
   ("notes","Notes","text"),("approvedById","Approved By","fk"),
   ("approvedDate","Approved Date","date"),("submittedById","Submitted By","fk")],
  {"supplierId":("Suppliers","id","supplier"),
   "createdById":("Employees","id","createdBy"),
   "statusId":("PurchaseOrderStatus","statusId","status"),
   "approvedById":("Employees","id","approvedBy"),
   "submittedById":("Employees","id","submittedBy")})

T("SalesReports", "Sales Reports", "id",
  [("id",None,"long"),("groupBy","Group By","alpha"),("display","Display","alpha"),
   ("title","Title","alpha"),("filterRowSource","Filter Row Source","text"),
   ("isDefault","Default","bool")], pkAuto=True, surrogate=True)

T("Strings", "Strings", "stringId",
  [("stringId","String ID","long"),("stringData","String Data","text")])

# reorder so FK targets precede sources where possible (not required)
ORDER = ["Customers","Employees","Shippers","Suppliers","Privileges",
         "EmployeePrivileges","InventoryTransactionTypes","Products",
         "InventoryTransactions","OrdersStatus","OrdersTaxStatus",
         "OrderDetailsStatus","Orders","OrderDetails","Invoices",
         "PurchaseOrderStatus","PurchaseOrders","PurchaseOrderDetails",
         "SalesReports","Strings"]
BYNAME = {t["name"]: t for t in TABLES}
TABLES = [BYNAME[n] for n in ORDER]

# ---------------------------------------------------------------- helpers
def esc(s):
    return s.replace('"', '""')

def csv_index(t):
    h = header(t["csv"])
    return {name: i for i, name in enumerate(h)}

def cell(row, idx):
    v = row[idx] if idx < len(row) else ""
    return v

def fkind(t, fname):
    for n, a, k in t["fields"]:
        if n == fname:
            return k
    return "alpha"

def type_code(kind):
    return {"bool":1,"long":4,"real":6,"date":8,"alpha":10,"text":14}[kind]

def uuid(prefix, tid, fid=0):
    return "%s%03d%04d%s" % (prefix, tid, fid, "0"*22)

# ---------------------------------------------------------------- catalog
def gen_catalog():
    out = []
    out.append('<?xml version="1.0" encoding="UTF-8"?>')
    out.append('<!DOCTYPE base SYSTEM "http://www.4d.com/dtd/2007/base.dtd" >')
    out.append('<base name="JETDB_Northwind" uuid="%s" collation_locale="en-us">' % uuid("B",0))
    out.append('  <schema name="DEFAULT_SCHEMA"/>')
    tid_of = {}
    for i, t in enumerate(TABLES, 1):
        tid_of[t["name"]] = i
        t["_tid"] = i
    # relations first compute names
    rels = []
    for t in TABLES:
        for f, (rt, rpk, nton) in t["fk"].items():
            src_plural = t["name"]  # already plural-ish
            nton1 = nton + src_plural[0].upper() + src_plural[1:]
            # ensure uniqueness vs other relations targeting same table
            rels.append((t, f, rt, rpk, nton, nton1))
    # check nton1 collisions per target table
    seen = {}
    for t, f, rt, rpk, nton, nton1 in rels:
        key = (rt, nton1)
        if key in seen:
            nton1 = nton1 + "X"
        seen[key] = True
        # patch
        for r in rels:
            if r[0] is t and r[1] == f:
                pass
    # simpler: rebuild with counter
    rels = []
    cnt = {}
    for t in TABLES:
        for f, (rt, rpk, nton) in t["fk"].items():
            base = nton + t["name"][0].upper() + t["name"][1:]
            cnt[base] = cnt.get(base, 0) + 1
            nton1 = base if cnt[base] == 1 else base + str(cnt[base])
            rels.append(dict(src=t, fld=f, dst=rt, dstpk=rpk, nton=nton, nton1=nton1))
    for i, t in enumerate(TABLES, 1):
        pkf = t["pk"]
        out.append('  <table name="%s" uuid="%s" id="%d">' % (t["name"], uuid("A",i), i))
        for j, (fn, ac, k) in enumerate(t["fields"], 1):
            kind = "fk" if fn in t["fk"] else k
            code = type_code("long" if kind == "fk" else kind)
            attrs = 'name="%s" uuid="%s" type="%d" id="%d"' % (fn, uuid("F",i,j), code, j)
            if code == 10:
                attrs += ' limiting_length="255"'
            if fn == pkf:
                attrs += ' unique="true" not_null="true"'
                if t["pkAuto"]:
                    attrs += ' autosequence="true"'
            out.append('    <field %s/>' % attrs)
        pk_uuid = uuid("F", i, [n for n,a,k in t["fields"]].index(pkf)+1)
        out.append('    <primary_key field_name="%s" field_uuid="%s"/>' % (pkf, pk_uuid))
        out.append('  </table>')
    # relations
    for r in rels:
        st, dt = r["src"], BYNAME[r["dst"]]
        sf_uuid = uuid("F", st["_tid"], [n for n,a,k in st["fields"]].index(r["fld"])+1)
        df_uuid = uuid("F", dt["_tid"], [n for n,a,k in dt["fields"]].index(r["dstpk"])+1)
        out.append('  <relation name_Nto1="%s" name_1toN="%s" uuid="%s"' %
                   (r["nton"], r["nton1"], uuid("D", r["src"]["_tid"], [n for n,a,k in st["fields"]].index(r["fld"])+1)))
        out.append('    auto_load_Nto1="false" auto_load_1toN="false" integrity="reject" state="1">')
        out.append('    <related_field kind="source"><field_ref uuid="%s" name="%s"><table_ref uuid="%s" name="%s"/></field_ref></related_field>' %
                   (sf_uuid, r["fld"], uuid("A",st["_tid"]), st["name"]))
        out.append('    <related_field kind="destination"><field_ref uuid="%s" name="%s"><table_ref uuid="%s" name="%s"/></field_ref></related_field>' %
                   (df_uuid, r["dstpk"], uuid("A",dt["_tid"]), dt["name"]))
        out.append('  </relation>')
    # indexes: PK index type7 unique; FK index type3
    c = 0
    for t in TABLES:
        c += 1
        pk_uuid = uuid("F", t["_tid"], [n for n,a,k in t["fields"]].index(t["pk"])+1)
        out.append('  <index kind="regular" unique_keys="true" uuid="%s" type="7">' % uuid("C", t["_tid"], 9000+c))
        out.append('    <field_ref uuid="%s" name="%s"><table_ref uuid="%s" name="%s"/></field_ref>' %
                   (pk_uuid, t["pk"], uuid("A",t["_tid"]), t["name"]))
        out.append('  </index>')
        for f in t["fk"]:
            c += 1
            fu = uuid("F", t["_tid"], [n for n,a,k in t["fields"]].index(f)+1)
            out.append('  <index kind="regular" unique_keys="false" uuid="%s" type="3">' % uuid("C", t["_tid"], 9100+c))
            out.append('    <field_ref uuid="%s" name="%s"><table_ref uuid="%s" name="%s"/></field_ref>' %
                       (fu, f, uuid("A",t["_tid"]), t["name"]))
            out.append('  </index>')
    # composite unique index on EmployeePrivileges
    ep = BYNAME["EmployeePrivileges"]
    i1 = [n for n,a,k in ep["fields"]].index("employeeId")+1
    i2 = [n for n,a,k in ep["fields"]].index("privilegeId")+1
    out.append('  <index kind="regular" unique_keys="true" uuid="%s" type="1">' % uuid("C", ep["_tid"], 9999))
    for fi in (i1,i2):
        fn = ep["fields"][fi-1][0]
        out.append('    <field_ref uuid="%s" name="%s"><table_ref uuid="%s" name="EmployeePrivileges"/></field_ref>' %
                   (uuid("F",ep["_tid"],fi), fn, uuid("A",ep["_tid"])))
    out.append('  </index>')
    # keyword index on Products.productName
    pr = BYNAME["Products"]
    pj = [n for n,a,k in pr["fields"]].index("productName")+1
    out.append('  <index kind="keywords" unique_keys="false" uuid="%s" type="7">' % uuid("C", pr["_tid"], 9500))
    out.append('    <field_ref uuid="%s" name="productName"><table_ref uuid="%s" name="Products"/></field_ref>' %
               (uuid("F",pr["_tid"],pj), uuid("A",pr["_tid"])))
    out.append('  </index>')
    out.append('  <base_extra><journal_file journal_file_enabled="false"/></base_extra>')
    out.append('</base>')
    return "\n".join(out) + "\n"

# ---------------------------------------------------------------- seed
def newobj_literal(t, r):
    """Emit New object(...) literal for one CSV row."""
    idx = csv_index(t)
    parts = []
    for fn, ac, k in t["fields"]:
        kind = "fk" if fn in t["fk"] else k
        if fn == t["pk"] and t["pkAuto"]:
            continue  # autosequence
        if ac is None:
            val = "NULLV"  # filled below for surrogate
            if fn == "id" and t["surrogate"]:
                continue
            continue
        ci = idx.get(ac)
        raw = cell(r, ci) if ci is not None else ""
        if kind == "date":
            v = '"%s"' % raw if raw else "Null"
        elif kind == "bool":
            v = "True" if raw == "1" else ("False" if raw == "0" else "Null")
        elif kind in ("real", "long", "fk"):
            v = raw if raw else "Null"
        else:
            v = '"%s"' % esc(raw.replace("\r", " ").replace("\n", " ")) if raw else "Null"
        parts.append('"%s";%s' % (fn, v))
    return "New object(%s)" % ";".join(parts)

def gen_seed():
    out = []
    out.append('// SeedData — ports the Microsoft Access sample data verbatim.')
    out.append('// Source: northwind.accdb (ACE14) extracted with jetdb; see README.')
    out.append('// Idempotent: runs only when the database is empty.')
    out.append('')
    out.append('var $e')
    out.append('var $status : Object')
    out.append('var $failures : Integer')
    out.append('var $row : Object')
    out.append('var $rows : Collection')
    out.append('')
    # emptiness check on a core table
    out.append('If (ds.Orders.all().length>0)')
    out.append('\treturn')
    out.append('End if')
    out.append('')
    for t in TABLES:
        rs = data(t)
        if not rs:
            continue
        out.append('// --- %s (%d rows) ---' % (t["name"], len(rs)))
        out.append('$rows:=New collection()')
        for r in rs:
            out.append('\t$rows.push(%s)' % newobj_literal(t, r))
        out.append('For each ($row; $rows)')
        out.append('\t$e:=ds.%s.new()' % t["name"])
        for fn, ac, k in t["fields"]:
            kind = "fk" if fn in t["fk"] else k
            if fn == t["pk"] and t["pkAuto"]:
                continue
            if ac is None:
                continue
            if kind == "fk":
                rt, rpk, nton = t["fk"][fn]
                out.append('\tIf ($row.%s=Null)' % fn)
                out.append('\t\t$e.%s:=Null' % nton)
                out.append('\tElse')
                out.append('\t\t$e.%s:=ds.%s.get($row.%s)' % (nton, rt, fn))
                out.append('\tEnd if')
            elif kind == "date":
                out.append('\t$e.%s:=NWDate($row.%s)' % (fn, fn))
            else:
                out.append('\t$e.%s:=$row.%s' % (fn, fn))
        out.append('\t$status:=$e.save()')
        out.append('\tIf ($status.success=False)')
        out.append('\t\t$failures:=$failures+1')
        out.append('\tEnd if')
        out.append('End for each')
        out.append('')
    out.append('If ($failures>0)')
    out.append('\tALERT("SeedData: "+String($failures)+" record(s) failed to save")')
    out.append('End if')
    return "\n".join(out) + "\n"

# ---------------------------------------------------------------- boilerplate
def w(path, content):
    full = os.path.join(ROOT, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w", encoding="utf-8") as f:
        f.write(content)

GITIGNORE = """# 4D data, logs and derived files
[dD][aA][tT][aA]/
Logs/
DerivedData/
Libraries/
userPreferences.*/

# System files
.DS_Store
ehthumbs.db
Thumbs.db

# Tools provisioned by the 4D skills
/tools/4dcatalog/
/tools/4dform/
/tools/4dlsp/
/tools/4dlang/
/tools/4dcli/
/tools/4dfmp12/
/tools/4djetdb/

# Staged components
/Components/

# Source Access database and raw dumps (do not redistribute)
*.accdb
*.mdb
/nw-dump/

# Local reference checkout and derived 4D indexes
/.ref/
*.4DIndx
!/Data/
"""

FOLDERS = """{
  "Default Classes": {},
  "Default Folder": {
    "groups": [
      "Default Classes",
      "Default Forms",
      "Default Project Methods",
      "Default Tables"
    ]
  },
  "Default Forms": {},
  "Default Project Methods": {},
  "Default Tables": {},
  "trash": {}
}
"""

MENUS = """{
  "bars": [
    {
      "id": 1,
      "name": "Menu Bar #1",
      "items": [
        { "link": 32001 },
        { "link": 32002 },
        { "link": 32003 }
      ]
    }
  ],
  "menus": [
    {
      "link": 32001,
      "title": ":xliff:CommonMenuFile",
      "items": [
        { "title": ":xliff:CommonMenuItemQuit", "shortcutAccel": true, "shortcutKey": "Q", "action": "quit" }
      ]
    },
    {
      "link": 32002,
      "title": ":xliff:CommonMenuEdit",
      "items": [
        { "title": ":xliff:CommonMenuItemUndo", "shortcutAccel": true, "shortcutKey": "Z", "action": "undo" },
        { "title": "(-", "isSeparator": true },
        { "title": ":xliff:CommonMenuItemCut", "shortcutAccel": true, "shortcutKey": "X", "action": "cut" },
        { "title": ":xliff:CommonMenuItemCopy", "shortcutAccel": true, "shortcutKey": "C", "action": "copy" },
        { "title": ":xliff:CommonMenuItemPaste", "shortcutAccel": true, "shortcutKey": "V", "action": "paste" },
        { "title": ":xliff:CommonMenuItemClear", "action": "clear" },
        { "title": ":xliff:CommonMenuItemSelectAll", "shortcutAccel": true, "shortcutKey": "A", "action": "selectAll" },
        { "title": "(-", "isSeparator": true },
        { "title": ":xliff:CommonMenuItemShowClipboard", "action": "showClipboard" }
      ]
    },
    {
      "link": 32003,
      "title": ":xliff:CommonMenuMode",
      "items": [
        { "title": ":xliff:CommonMenuItemDesign", "action": "design" }
      ]
    }
  ]
}
"""

ROLES = """{
  "forceLogin": false,
  "restrictedByDefault": false,
  "privileges": [],
  "roles": [],
  "permissions": {
    "allowed": [
      {
        "applyTo": "ds",
        "type": "datastore",
        "read": [],
        "create": [],
        "update": [],
        "drop": [],
        "execute": [],
        "promote": []
      }
    ]
  }
}
"""

DEPS = '{\n  "version": 2100,\n  "dependencies": {}\n}\n'
CATALOG_EDITOR = '{\n\t"tables": {}\n}\n'

START = """// Start — opens the Home window (non-blocking startup pattern; see 4dstartup).
#DECLARE($params : Object)

var $title : Text
var $window; $left; $top; $right; $bottom : Integer

If (Count parameters=0)
	CALL WORKER(1; Current method name; {})
	return
End if

$title:="Northwind"
ARRAY LONGINT($windows; 0)
WINDOW LIST($windows)
var $i : Integer
For ($i; 1; Size of array($windows))
	$window:=$windows{$i}
	If (Window process($window)=Current process) && (Get window title($window)=$title)
		GET WINDOW RECT($left; $top; $right; $bottom; $window)
		SET WINDOW RECT($left; $top; $right; $bottom; $window)
		return
	End if
End for

SET MENU BAR(1)
$window:=Open form window("Home"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $window)
DIALOG("Home"; $params; *)
"""

NWDATE = """#DECLARE($s) -> $d : Variant
// NWDate — parse an Access-exported ISO date/datetime string
// ("YYYY-MM-DD" or "YYYY-MM-DD HH:MM:SS") into a 4D Date; empty -> Null.
// 4D Date(text) accepts "YYYY/MM/DD"; the time part is dropped
// (4D Date+Time does not combine; times are cosmetic in this dataset).

If (($s=Null) || ($s=""))
	return Null
End if
return Date(Substring($s; 1; 4)+"/"+Substring($s; 6; 2)+"/"+Substring($s; 9; 2))
"""

NWOPEN = """#DECLARE($p : Object)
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
"""

NWSETDD = """#DECLARE($dd : Object; $id)
// NWSetDropdown — select the item whose id matches $id in an object-based
// dropdown descriptor {values; ids; index; currentValue}.

var $i : Integer
For ($i; 0; $dd.ids.length-1)
	If ($dd.ids[$i]=$id)
		$dd.index:=$i
		return
	End if
End for
$dd.index:=-1
"""

NWGETDD = """#DECLARE($dd : Object) -> $id : Variant
// NWGetDropdown — id behind the current selection of a dropdown descriptor,
// or Null when nothing is selected.

If ($dd.index>=0)
	return $dd.ids[$dd.index]
End if
return Null
"""

NWCONTACT = """// NWContactLabel — display label for the contact-style tables
// (Customers, Employees, Shippers, Suppliers): company when present,
// else "Last, First".
#DECLARE($e : Object)

var $last : Text
var $first : Text

If (($e.company#Null) && ($e.company#""))
	return $e.company
End if
$last:=""
If ($e.lastName#Null)
	$last:=$e.lastName
End if
$first:=""
If ($e.firstName#Null)
	$first:=$e.firstName
End if
If (($last#"") && ($first#""))
	return $last+", "+$first
End if
If ($last#"")
	return $last
End if
If ($first#"")
	return $first
End if
return ""
"""

NWORDERACT = """#DECLARE($orderId : Integer; $action : Text) -> $result : Object
// NWOrderAction — port of the Access order workflow (CustomerOrders.bas /
// Form_Order Details). $action: "invoice" | "ship" | "close" | "cancel".
// Returns an object {success; message}.

var $o
var $status : Object
var $det
var $total : Real
var $inv
var $invStatus : Object
var $name : Text

$o:=ds.Orders.get($orderId)
If ($o=Null)
	return New object("success"; False; "message"; "Order not found")
End if

// resolve status ids by name (Orders Status lookup table)
var $stNew; $stInvoiced; $stShipped; $stClosed : Integer
$stNew:=ds.OrdersStatus.query("statusName = :1"; "New").first().statusId
$stInvoiced:=ds.OrdersStatus.query("statusName = :1"; "Invoiced").first().statusId
$stShipped:=ds.OrdersStatus.query("statusName = :1"; "Shipped").first().statusId
$stClosed:=ds.OrdersStatus.query("statusName = :1"; "Closed").first().statusId

Case of
	: ($action="invoice")
		If (ds.Invoices.query("order.orderId = :1"; $orderId).length>0)
			return New object("success"; False; "message"; "Order already invoiced")
		End if
		// subtotal = SUM(quantity*unitPrice*(1-discount)) + shipping + taxes
		$total:=0
		For each ($det; ds.OrderDetails.query("order.orderId = :1"; $orderId))
			$dc:=$det.discount
			If ($dc=Null)
				$dc:=0
			End if
			If (($det.quantity#Null) && ($det.unitPrice#Null))
				$total:=$total+$det.quantity*$det.unitPrice*(1-$dc)
			End if
		End for each
		If ($total=0)
			return New object("success"; False; "message"; "Order does not contain line items")
		End if
		If ($o.shippingFee#Null)
			$total:=$total+$o.shippingFee
		End if
		If ($o.taxes#Null)
			$total:=$total+$o.taxes
		End if
		$inv:=ds.Invoices.new()
		$m:=ds.Invoices.all().max("invoiceId")
		If ($m=Null)
			$m:=0
		End if
		$inv.invoiceId:=$m+1
		$inv.order:=$o
		$inv.invoiceDate:=Current date
		$inv.amountDue:=$total
		$invStatus:=$inv.save()
		If ($invStatus.success=False)
			return New object("success"; False; "message"; "Invoice save failed")
		End if
		$o.status:=ds.OrdersStatus.get($stInvoiced)
		$status:=$o.save()
		return New object("success"; $status.success; "message"; "Invoiced order "+String($orderId)+" for "+String($total))
		
	: ($action="ship")
		If (ds.Invoices.query("order.orderId = :1"; $orderId).length=0)
			return New object("success"; False; "message"; "Order is not invoiced")
		End if
		$o.status:=ds.OrdersStatus.get($stShipped)
		$o.shippedDate:=Current date
		$status:=$o.save()
		return New object("success"; $status.success; "message"; "Order "+String($orderId)+" shipped")
		
	: ($action="close")
		If ($o.status=Null)
			return New object("success"; False; "message"; "Order must be shipped to close")
		Else
			If ($o.status.statusId#$stShipped)
				return New object("success"; False; "message"; "Order must be shipped to close")
			End if
		End if
		$o.status:=ds.OrdersStatus.get($stClosed)
		$status:=$o.save()
		return New object("success"; $status.success; "message"; "Order "+String($orderId)+" closed")
		
	: ($action="cancel")
		If (ds.Invoices.query("order.orderId = :1"; $orderId).length>0)
			return New object("success"; False; "message"; "Cannot cancel an invoiced order")
		End if
		If ($o.status=Null)
		Else
			If ($o.status.statusId>=$stShipped)
				return New object("success"; False; "message"; "Cannot cancel a shipped order")
			End if
		End if
		// delete details then order
		For each ($det; ds.OrderDetails.query("order.orderId = :1"; $orderId))
			$det.drop()
		End for each
		$o.drop()
		return New object("success"; True; "message"; "Order "+String($orderId)+" cancelled")
End case

return New object("success"; False; "message"; "Unknown action")
"""

# placeholder for var $m/$det declared mid-method — fix: declare at top
NWORDERACT = NWORDERACT.replace(
    'var $name : Text\n',
    'var $name : Text\nvar $m\nvar $dc\n')

UI_OPEN = """//%attributes = {"invisible":true}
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
"""

COMPILETEST = """MESSAGES OFF
var $r : Object:=Compile project({targets: ["arm64_macOS_lib"; "x86_64_generic"]})
File("/PACKAGE/compile.json").setText(JSON Stringify($r; *))
QUIT 4D
"""

NWNUM = """#DECLARE($v) -> $r : Real
// NWNum — Num() that tolerates Null (Num(Null) raises error 59).
If ($v=Null)
	return 0
End if
return Num($v)
"""

UI_SHOT = """//%attributes = {"invisible":true}
// GUI smoke-test endpoint: opens a form with DIALOG, screenshots it, quits.
// Usage: 4D Project.4DProject --data=<file> --startup-method=ui_shot \
//        --user-param "FormName:/path/to/out.png"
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
"""

UI_SHOT_CAPTURE = """//%attributes = {"invisible":true}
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
"""

# ---------------------------------------------------------------- forms
def label_expr(t):
    """4D expression producing a display label for an entity of table t (var $r)."""
    if t["name"] in ("Customers","Employees","Shippers","Suppliers"):
        return "NWContactLabel($r)"
    m = {
        "Products": "$r.productName",
        "Orders": '"Order "+String($r.orderId)',
        "OrderDetails": '"Line "+String($r.id)',
        "PurchaseOrders": '"PO "+String($r.purchaseOrderId)',
        "PurchaseOrderDetails": '"POLine "+String($r.id)',
        "Invoices": '"Invoice "+String($r.invoiceId)',
        "InventoryTransactions": '"Txn "+String($r.transactionId)',
        "InventoryTransactionTypes": "$r.typeName",
        "OrdersStatus": "$r.statusName",
        "OrderDetailsStatus": "$r.statusName",
        "OrdersTaxStatus": "$r.taxStatusName",
        "PurchaseOrderStatus": "$r.status",
        "Privileges": "$r.privilegeName",
        "Strings": "$r.stringData",
    }
    return m.get(t["name"], '"#"+String($r.' + t["pk"] + ')')

def label_expr_this(t):
    return label_expr(t).replace("$r", "This")

def field_label(fn):
    return fn[0].upper() + fn[1:]

# FORMS — every entry becomes Sources/Forms/<name>/.
# cols: (dataSource expression on This, header, width)
FORMS = [
 dict(name="Customers", table="Customers", title="Customers", accessForm="Customers",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.city","City",120),("This.country","Country",120)]),
 dict(name="Employees", table="Employees", title="Employees", accessForm="Employees",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.jobTitle","Job Title",140),("This.city","City",110)]),
 dict(name="Shippers", table="Shippers", title="Shippers", accessForm="Shippers",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.city","City",120),("This.country","Country",120)]),
 dict(name="Suppliers", table="Suppliers", title="Suppliers", accessForm="Suppliers",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.city","City",120),("This.country","Country",120)]),
 dict(name="Products", table="Products", title="Products", accessForm="Products",
      cols=[("This.id","ID",56),("This.productCode","Code",90),("This.productName","Product",190),
            ("This.category","Category",110),("This.qtyOnHand","On Hand",70),("This.qtyToReorder","To Reorder",80),
            ("This.listPrice","List Price",90)]),
 dict(name="Orders", table="Orders", title="Orders", accessForm="Orders",
      cols=[("This.orderId","Order",60),("This.customerLabel","Customer",170),("This.orderDate","Date",90),
            ("This.orderYear","Year",56),("This.orderQuarter","Qtr",44),("This.statusLabel","Status",90),
            ("This.orderTotal","Total",90)],
      extra=[("btnDetails","Details"),("btnAction_invoice","Invoice"),("btnAction_ship","Ship"),
             ("btnAction_close","Close Order"),("btnAction_cancel","Cancel Order")]),
 dict(name="OrderDetails", table="OrderDetails", title="Order Details", accessForm="Order Details",
      filterField="orderId",
      cols=[("This.id","Line",56),("This.orderLabel","Order",80),("This.productLabel","Product",190),
            ("This.quantity","Qty",60),("This.unitPrice","Price",80),("This.discount","Disc",56),
            ("This.extendedPrice","Ext. Price",90),("This.statusLabel","Status",90)]),
 dict(name="PurchaseOrders", table="PurchaseOrders", title="Purchase Orders", accessForm="Purchase Orders",
      cols=[("This.purchaseOrderId","PO",56),("This.supplierLabel","Supplier",190),("This.creationDate","Created",100),
            ("This.statusLabel","Status",90),("This.shippingFee","Ship Fee",80),("This.paymentAmount","Paid",90)]),
 dict(name="PurchaseOrderDetails", table="PurchaseOrderDetails", title="Purchase Order Details",
      accessForm="Purchase Order Details", filterField="purchaseOrderId",
      cols=[("This.id","Line",56),("This.purchaseOrderLabel","PO",80),("This.productLabel","Product",190),
            ("This.quantity","Qty",60),("This.unitCost","Cost",80),("This.dateReceived","Received",100)]),
 dict(name="InventoryTransactions", table="InventoryTransactions", title="Inventory Transactions",
      accessForm="Inventory Transactions",
      cols=[("This.transactionId","Txn",56),("This.productLabel","Product",190),("This.transactionTypeLabel","Type",100),
            ("This.quantity","Qty",60),("This.createdDate","Date",100),("This.customerOrderLabel","Order",80)]),
 dict(name="Invoices", table="Invoices", title="Invoices", accessForm="Invoices",
      cols=[("This.invoiceId","Invoice",64),("This.orderLabel","Order",80),("This.invoiceDate","Date",100),
            ("This.dueDate","Due",100),("This.amountDue","Amount Due",100)]),
 # report-style forms over the same tables (port of the Access crosstab/report queries)
 dict(name="InventoryReport", table="Products", title="Inventory", accessForm="Inventory query",
      cols=[("This.productCode","Code",80),("This.productName","Product",190),("This.category","Category",110),
            ("This.qtyPurchased","Purchased",80),("This.qtySold","Sold",60),("This.qtyOnHold","On Hold",70),
            ("This.qtyOnHand","On Hand",70),("This.qtyAvailable","Available",80),("This.qtyOnOrder","On Order",70),
            ("This.qtyOnBackOrder","Back Order",80),("This.qtyBelowTarget","Below Target",90),
            ("This.qtyToReorder","To Reorder",80)]),
 dict(name="SalesReport", table="Orders", title="Sales Analysis", accessForm="Sales Analysis",
      cols=[("This.orderId","Order",56),("This.customerLabel","Customer",180),("This.orderDate","Date",100),
            ("This.orderYear","Year",60),("This.orderQuarter","Qtr",44),("This.orderTotal","Total",90),
            ("This.statusLabel","Status",90)]),
]

HOME_BUTTONS = [
    ("btnCustomers","Customers","Customers","Customers"),
    ("btnEmployees","Employees","Employees","Employees"),
    ("btnOrders","Orders","Orders","Orders"),
    ("btnOrderDetails","Order Details","OrderDetails","Order Details"),
    ("btnProducts","Products","Products","Products"),
    ("btnInventory","Inventory","InventoryReport","Inventory"),
    ("btnInvoices","Invoices","Invoices","Invoices"),
    ("btnPurchaseOrders","Purchase Orders","PurchaseOrders","Purchase Orders"),
    ("btnPurchaseOrderDetails","Purchase Order Details","PurchaseOrderDetails","Purchase Order Details"),
    ("btnInventoryTransactions","Inventory Transactions","InventoryTransactions","Inventory Transactions"),
    ("btnSales","Sales Analysis","SalesReport","Sales Analysis"),
    ("btnShippers","Shippers","Shippers","Shippers"),
    ("btnSuppliers","Suppliers","Suppliers","Suppliers"),
    ("btnSelfTest","Self Test",None,None),
]

def es_expr(t, spec):
    if spec.get("filterField"):
        rel = {"orderId": ("order", "orderId"), "purchaseOrderId": ("purchaseOrder", "purchaseOrderId")}[spec["filterField"]]
        return 'ds.%s.query("%s.%s = :1"; Form.filterValue).orderBy("%s")' % (t["name"], rel[0], rel[1], t["pk"])
    return 'ds.%s.all().orderBy("%s")' % (t["name"], t["pk"])

def rows_assign(indent, t, spec):
    """Lines assigning Form.rows (entity selection), honoring Form.filterValue."""
    if spec.get("filterField"):
        return [indent + 'If (Value type(Form.filterValue)=Is longint)',
                indent + '\tForm.rows:=' + es_expr(t, spec),
                indent + 'Else',
                indent + '\tForm.rows:=ds.%s.all().orderBy("%s")' % (t["name"], t["pk"]),
                indent + 'End if']
    return [indent + 'Form.rows:=' + es_expr(t, spec)]

def reselect_lines(t, indent):
    """After Form.rows rebuild: re-resolve Form.selected to the fresh entity."""
    return [indent + 'If (Form.isNew=False)',
            indent + '\t$keep:=Form.selected.%s' % t["pk"],
            indent + '\tForm.selected:=ds.%s.get($keep)' % t["name"],
            indent + '\tIf (Form.selected=Null)',
            indent + '\t\tForm.selected:=ds.%s.new()' % t["name"],
            indent + '\t\tForm.isNew:=True',
            indent + '\tEnd if',
            indent + 'End if']


def fk_sync_lines(t, indent, selected="Form.selected"):
    """Sync FK dropdown indexes from Form.selected's related entities."""
    L = []
    for fn,(rt,rpk,nton) in t["fk"].items():
        L.append(indent + 'If (%s.%s=Null)' % (selected, nton))
        L.append(indent + '\tNWSetDropdown(Form.dd_%s; Null)' % fn)
        L.append(indent + 'Else')
        L.append(indent + '\tNWSetDropdown(Form.dd_%s; %s.%s.%s)' % (fn, selected, nton, rpk))
        L.append(indent + 'End if')
    return L

def detail_fields(t):
    return [f for f in t["fields"] if f[0] != t["pk"]]

def form_json_browser(spec):
    t = BYNAME[spec["table"]]
    W, H = 1100, 700
    objs = {}
    bg = {"type":"rectangle","left":0,"top":0,"width":W,"height":H,
          "fill":"#FEFEFE","stroke":"transparent","strokeWidth":0}
    objs["bg"] = bg
    objs["hdrTitle"] = {"type":"text","text":spec["title"],"left":16,"top":12,
                        "width":400,"height":26,"fontSize":18,"fontWeight":"bold","stroke":"#1F2937"}
    lbcols = []
    for i,(ds_expr,head,wid) in enumerate(spec["cols"]):
        lbcols.append({"name":"c%d"%i,"dataSource":ds_expr,"width":wid,
                       "minWidth":40,"truncateMode":"none","enterable":False,
                       "header":{"name":"h%d"%i,"text":head}})
    objs["lbRecords"] = {"type":"listbox","listboxType":"collection",
        "dataSource":"Form.rows","currentItemSource":"Form.selected",
        "left":16,"top":52,"width":560,"height":H-140,"resizingMode":"legacy",
        "rowHeight":"24px","verticalAlign":"middle","columns":lbcols,
        "events":["onSelectionChange"]}
    fields = detail_fields(t)
    px = 600
    colw = 240
    per_col = (len(fields)+1)//2
    list_bottom = 52 + (H-140)
    maxrows = per_col
    panel_h = maxrows*30 + 20
    if 52 + panel_h > H - 60:
        panel_h = H - 60 - 52
    for i,(fn,ac,k) in enumerate(fields):
        col = i//per_col
        rowi = i%per_col
        x = px + col*colw
        y = 52 + rowi*30
        kind = "fk" if fn in t["fk"] else k
        objs["lbl_"+fn] = {"type":"text","text":field_label(fn),"left":x,"top":y+2,
                           "width":95,"height":20,"fontSize":11,"stroke":"#4B5563"}
        if kind == "bool":
            objs["in_"+fn] = {"type":"checkbox","dataSource":"Form.selected."+fn,
                "left":x+100,"top":y,"width":130,"height":20,"events":[]}
        elif kind == "fk":
            objs["dd_"+fn] = {"type":"dropdown","dataSource":"Form.dd_"+fn,
                "dataSourceTypeHint":"object","left":x+100,"top":y,"width":135,"height":20}
        else:
            o = {"type":"input","dataSource":"Form.selected."+fn,
                 "left":x+100,"top":y,"width":135,"height":20,"multiline":"no"}
            if kind == "date":
                o["dataSourceTypeHint"]="date"; o["dateFormat"]="systemShort blankIfNull"
            elif kind == "real":
                o["dataSourceTypeHint"]="number"; o["numberFormat"]="#,##0.00"
            elif kind == "long":
                o["dataSourceTypeHint"]="number"; o["numberFormat"]="#,##0"
            else:
                o["dataSourceTypeHint"]="text"
            objs["in_"+fn] = o
    by = H-44
    btns = [("btnNew","New",16),("btnSave","Save",116),("btnDelete","Delete",216),("btnRefresh","Refresh",316)]
    bx = 430
    for nm,lb in spec.get("extra", []):
        btns.append((nm,lb,bx)); bx += 110
    btns.append(("btnClose","Close",W-110))
    for nm,lb,x in btns:
        o = {"type":"button","text":lb,"left":x,"top":by,"width":96,"height":28}
        if nm == "btnClose":
            o["action"] = "cancel"
        else:
            o["method"] = "ObjectMethods/%s.4dm" % nm
            o["events"] = ["onClick"]
        objs[nm] = o
    form = {
        "$4d":{"version":"1","kind":"form"},
        "windowSizingX":"fixed","windowSizingY":"fixed",
        "windowMinWidth":W,"windowMinHeight":H,
        "windowMaxWidth":W,"windowMaxHeight":H,
        "rightMargin":0,"bottomMargin":0,
        "events":["onLoad","onUnload","onSelectionChange"],
        "windowTitle":spec["title"],
        "destination":"detailScreen",
        "colorScheme":"light",
        "method":"method.4dm",
        "pages":[{"objects":{"bg":bg}},{"objects":objs}]
    }
    return form

def gen_form_method(spec):
    t = BYNAME[spec["table"]]
    L = []
    L.append('// %s — form method (Access "%s" port).' % (spec["title"], spec.get("accessForm", spec["title"])))
    L.append('// Listbox is bound to an ORDA entity selection (Form.rows); the detail')
    L.append('// panel edits Form.selected directly. Save persists via entity.save().')
    L.append('Case of')
    L.append('\t: (FORM Event.code=On Load)')
    L.append('\t\tvar $r')
    for fn,(rt,rpk,nton) in t["fk"].items():
        L.append('\t\tForm.dd_%s:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")' % fn)
        L.append('\t\tFor each ($r; ds.%s.all())' % rt)
        L.append('\t\t\tForm.dd_%s.values.push($r.label)' % fn)
        L.append('\t\t\tForm.dd_%s.ids.push($r.%s)' % (fn, rpk))
        L.append('\t\tEnd for each')
    for ln in rows_assign('\t\t', t, spec):
        L.append(ln)
    L.append('\t\tForm.isNew:=True')
    L.append('\t\tForm.selected:=ds.%s.new()' % t["name"])
    L.append('')
    L.append('\t: (FORM Event.code=On Selection Change)')
    L.append('\t\tIf (FORM Event.objectName="lbRecords")')
    L.append('\t\t\tIf (Form.selected=Null)')
    L.append('\t\t\t\tForm.isNew:=True')
    L.append('\t\t\t\tForm.selected:=ds.%s.new()' % t["name"])
    L.append('\t\t\tElse')
    L.append('\t\t\t\tForm.isNew:=False')
    L.append('\t\t\tEnd if')
    for ln in fk_sync_lines(t, '\t\t\t'):
        L.append(ln)
    L.append('\t\tEnd if')
    L.append('End case')
    return "\n".join(L) + "\n"

def gen_object_method(spec, btn):
    t = BYNAME[spec["table"]]
    pk = t["pk"]
    L = ['// %s — %s object method.' % (spec["title"], btn)]
    L.append('If (FORM Event.code=On Clicked)')
    if btn == "btnNew":
        L.append('\tLISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)')
        L.append('\tForm.isNew:=True')
        L.append('\tForm.selected:=ds.%s.new()' % t["name"])
        for fn in t["fk"]:
            L.append('\tNWSetDropdown(Form.dd_%s; Null)' % fn)
    elif btn == "btnSave":
        L.append('\tvar $e')
        L.append('\tvar $status : Object')
        L.append('\tvar $keep')
        L.append('\tvar $m')
        L.append('\t$e:=Form.selected')
        L.append('\tIf ($e=Null)')
        L.append('\t\tALERT("Nothing to save")')
        L.append('\t\treturn')
        L.append('\tEnd if')
        L.append('\tvar $fk')
        for fn,(rt,rpk,nton) in t["fk"].items():
            L.append('\t$fk:=NWGetDropdown(Form.dd_%s)' % fn)
            L.append('\tIf ($fk=Null)')
            L.append('\t\t$e.%s:=Null' % nton)
            L.append('\tElse')
            L.append('\t\t$e.%s:=ds.%s.get($fk)' % (nton, rt))
            L.append('\tEnd if')
        if not t["pkAuto"]:
            L.append('\tIf (Form.isNew=True)')
            L.append('\t\t$m:=ds.%s.all().max("%s")' % (t["name"], pk))
            L.append('\t\tIf ($m=Null)\n\t\t$m:=0\n\tEnd if')
            L.append('\t\t$e.%s:=$m+1' % pk)
            L.append('\tEnd if')
        L.append('\t$status:=$e.save()')
        L.append('\tIf ($status.success)')
        for ln in rows_assign('\t\t', t, spec):
            L.append(ln)
        L.append('\t\t$keep:=$e.%s' % pk)
        L.append('\t\tForm.selected:=ds.%s.get($keep)' % t["name"])
        L.append('\t\tIf (Form.selected=Null)')
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        L.append('\t\tElse')
        L.append('\t\t\tForm.isNew:=False')
        L.append('\t\tEnd if')
        for ln in fk_sync_lines(t, '\t\t'):
            L.append(ln)
        L.append('\tElse')
        L.append('\t\tALERT("Save failed")')
        L.append('\tEnd if')
    elif btn == "btnDelete":
        L.append('\tIf (Form.isNew=True)')
        L.append('\t\tALERT("Save the record before deleting it")')
        L.append('\tElse')
        L.append('\t\tCONFIRM("Delete this record?")')
        L.append('\t\tIf (OK#1)')
        L.append('\t\t\tForm.selected.drop()')
        L.append('\t\t\tLISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)')
        for ln in rows_assign('\t\t\t', t, spec):
            L.append(ln)
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        for fn in t["fk"]:
            L.append('\t\t\tNWSetDropdown(Form.dd_%s; Null)' % fn)
        L.append('\t\tEnd if')
        L.append('\tEnd if')
    elif btn == "btnRefresh":
        L.append('\tvar $keep')
        L.append('\tIf (Form.isNew=False)')
        L.append('\t\t$keep:=Form.selected.%s' % pk)
        L.append('\tElse')
        L.append('\t\t$keep:=Null')
        L.append('\tEnd if')
        for ln in rows_assign('\t', t, spec):
            L.append(ln)
        L.append('\tIf ($keep#Null)')
        L.append('\t\tForm.selected:=ds.%s.get($keep)' % t["name"])
        L.append('\t\tIf (Form.selected=Null)')
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        L.append('\t\tElse')
        L.append('\t\t\tForm.isNew:=False')
        L.append('\t\tEnd if')
        for ln in fk_sync_lines(t, '\t\t'):
            L.append(ln)
        L.append('\tEnd if')
    elif btn == "btnDetails":
        L.append('\tIf (Form.isNew=True)')
        L.append('\t\tALERT("Save the order before viewing its details")')
        L.append('\tElse')
        L.append('\t\tNWOpen(New object("name"; "OrderDetails"; "title"; "Order Details — Order "+String(Form.selected.orderId); "filterField"; "orderId"; "filterValue"; Form.selected.orderId))')
        L.append('\tEnd if')
    elif btn.startswith("btnAction_"):
        action = btn[len("btnAction_"):]
        L.append('\tvar $r : Object')
        L.append('\tvar $keep')
        L.append('\tIf (Form.isNew=True)')
        L.append('\t\tALERT("Select a saved order first")')
        L.append('\tElse')
        L.append('\t\t$keep:=Form.selected.%s' % pk)
        L.append('\t\t$r:=NWOrderAction($keep; "%s")' % action)
        L.append('\t\tALERT($r.message)')
        for ln in rows_assign('\t\t', t, spec):
            L.append(ln)
        L.append('\t\tForm.selected:=ds.%s.get($keep)' % t["name"])
        L.append('\t\tIf (Form.selected=Null)')
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        L.append('\t\tElse')
        L.append('\t\t\tForm.isNew:=False')
        L.append('\t\tEnd if')
        for ln in fk_sync_lines(t, '\t\t'):
            L.append(ln)
        L.append('\tEnd if')
    L.append('End if')
    return "\n".join(L) + "\n"

# ---------------------------------------------------------------- forms
def label_expr(t):
    """4D expression producing a display label for an entity of table t (var $r)."""
    if t["name"] in ("Customers","Employees","Shippers","Suppliers"):
        return "NWContactLabel($r)"
    m = {
        "Products": "$r.productName",
        "Orders": '"Order "+String($r.orderId)',
        "OrderDetails": '"Line "+String($r.id)',
        "PurchaseOrders": '"PO "+String($r.purchaseOrderId)',
        "PurchaseOrderDetails": '"POLine "+String($r.id)',
        "Invoices": '"Invoice "+String($r.invoiceId)',
        "InventoryTransactions": '"Txn "+String($r.transactionId)',
        "InventoryTransactionTypes": "$r.typeName",
        "OrdersStatus": "$r.statusName",
        "OrderDetailsStatus": "$r.statusName",
        "OrdersTaxStatus": "$r.taxStatusName",
        "PurchaseOrderStatus": "$r.status",
        "Privileges": "$r.privilegeName",
        "Strings": "$r.stringData",
    }
    return m.get(t["name"], '"#"+String($r.' + t["pk"] + ')')

def label_expr_this(t):
    return label_expr(t).replace("$r", "This")

def field_label(fn):
    return fn[0].upper() + fn[1:]

# FORMS — every entry becomes Sources/Forms/<name>/.
# cols: (dataSource expression on This, header, width)
FORMS = [
 dict(name="Customers", table="Customers", title="Customers", accessForm="Customers",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.city","City",120),("This.country","Country",120)]),
 dict(name="Employees", table="Employees", title="Employees", accessForm="Employees",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.jobTitle","Job Title",140),("This.city","City",110)]),
 dict(name="Shippers", table="Shippers", title="Shippers", accessForm="Shippers",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.city","City",120),("This.country","Country",120)]),
 dict(name="Suppliers", table="Suppliers", title="Suppliers", accessForm="Suppliers",
      cols=[("This.id","ID",64),("This.company","Company",200),("This.city","City",120),("This.country","Country",120)]),
 dict(name="Products", table="Products", title="Products", accessForm="Products",
      cols=[("This.id","ID",56),("This.productCode","Code",90),("This.productName","Product",190),
            ("This.category","Category",110),("This.qtyOnHand","On Hand",70),("This.qtyToReorder","To Reorder",80),
            ("This.listPrice","List Price",90)]),
 dict(name="Orders", table="Orders", title="Orders", accessForm="Orders",
      cols=[("This.orderId","Order",60),("This.customerLabel","Customer",170),("This.orderDate","Date",90),
            ("This.orderYear","Year",56),("This.orderQuarter","Qtr",44),("This.statusLabel","Status",90),
            ("This.orderTotal","Total",90)],
      extra=[("btnDetails","Details"),("btnAction_invoice","Invoice"),("btnAction_ship","Ship"),
             ("btnAction_close","Close Order"),("btnAction_cancel","Cancel Order")]),
 dict(name="OrderDetails", table="OrderDetails", title="Order Details", accessForm="Order Details",
      filterField="orderId",
      cols=[("This.id","Line",56),("This.orderLabel","Order",80),("This.productLabel","Product",190),
            ("This.quantity","Qty",60),("This.unitPrice","Price",80),("This.discount","Disc",56),
            ("This.extendedPrice","Ext. Price",90),("This.statusLabel","Status",90)]),
 dict(name="PurchaseOrders", table="PurchaseOrders", title="Purchase Orders", accessForm="Purchase Orders",
      cols=[("This.purchaseOrderId","PO",56),("This.supplierLabel","Supplier",190),("This.creationDate","Created",100),
            ("This.statusLabel","Status",90),("This.shippingFee","Ship Fee",80),("This.paymentAmount","Paid",90)]),
 dict(name="PurchaseOrderDetails", table="PurchaseOrderDetails", title="Purchase Order Details",
      accessForm="Purchase Order Details", filterField="purchaseOrderId",
      cols=[("This.id","Line",56),("This.purchaseOrderLabel","PO",80),("This.productLabel","Product",190),
            ("This.quantity","Qty",60),("This.unitCost","Cost",80),("This.dateReceived","Received",100)]),
 dict(name="InventoryTransactions", table="InventoryTransactions", title="Inventory Transactions",
      accessForm="Inventory Transactions",
      cols=[("This.transactionId","Txn",56),("This.productLabel","Product",190),("This.transactionTypeLabel","Type",100),
            ("This.quantity","Qty",60),("This.createdDate","Date",100),("This.customerOrderLabel","Order",80)]),
 dict(name="Invoices", table="Invoices", title="Invoices", accessForm="Invoices",
      cols=[("This.invoiceId","Invoice",64),("This.orderLabel","Order",80),("This.invoiceDate","Date",100),
            ("This.dueDate","Due",100),("This.amountDue","Amount Due",100)]),
 # report-style forms over the same tables (port of the Access crosstab/report queries)
 dict(name="InventoryReport", table="Products", title="Inventory", accessForm="Inventory query",
      cols=[("This.productCode","Code",80),("This.productName","Product",190),("This.category","Category",110),
            ("This.qtyPurchased","Purchased",80),("This.qtySold","Sold",60),("This.qtyOnHold","On Hold",70),
            ("This.qtyOnHand","On Hand",70),("This.qtyAvailable","Available",80),("This.qtyOnOrder","On Order",70),
            ("This.qtyOnBackOrder","Back Order",80),("This.qtyBelowTarget","Below Target",90),
            ("This.qtyToReorder","To Reorder",80)]),
 dict(name="SalesReport", table="Orders", title="Sales Analysis", accessForm="Sales Analysis",
      cols=[("This.orderId","Order",56),("This.customerLabel","Customer",180),("This.orderDate","Date",100),
            ("This.orderYear","Year",60),("This.orderQuarter","Qtr",44),("This.orderTotal","Total",90),
            ("This.statusLabel","Status",90)]),
]

HOME_BUTTONS = [
    ("btnCustomers","Customers","Customers","Customers"),
    ("btnEmployees","Employees","Employees","Employees"),
    ("btnOrders","Orders","Orders","Orders"),
    ("btnOrderDetails","Order Details","OrderDetails","Order Details"),
    ("btnProducts","Products","Products","Products"),
    ("btnInventory","Inventory","InventoryReport","Inventory"),
    ("btnInvoices","Invoices","Invoices","Invoices"),
    ("btnPurchaseOrders","Purchase Orders","PurchaseOrders","Purchase Orders"),
    ("btnPurchaseOrderDetails","Purchase Order Details","PurchaseOrderDetails","Purchase Order Details"),
    ("btnInventoryTransactions","Inventory Transactions","InventoryTransactions","Inventory Transactions"),
    ("btnSales","Sales Analysis","SalesReport","Sales Analysis"),
    ("btnShippers","Shippers","Shippers","Shippers"),
    ("btnSuppliers","Suppliers","Suppliers","Suppliers"),
    ("btnSelfTest","Self Test",None,None),
]

def es_expr(t, spec):
    if spec.get("filterField"):
        rel = {"orderId": ("order", "orderId"), "purchaseOrderId": ("purchaseOrder", "purchaseOrderId")}[spec["filterField"]]
        return 'ds.%s.query("%s.%s = :1"; Form.filterValue).orderBy("%s")' % (t["name"], rel[0], rel[1], t["pk"])
    return 'ds.%s.all().orderBy("%s")' % (t["name"], t["pk"])

def rows_assign(indent, t, spec):
    """Lines assigning Form.rows (entity selection), honoring Form.filterValue."""
    if spec.get("filterField"):
        return [indent + 'If (Value type(Form.filterValue)=Is longint)',
                indent + '\tForm.rows:=' + es_expr(t, spec),
                indent + 'Else',
                indent + '\tForm.rows:=ds.%s.all().orderBy("%s")' % (t["name"], t["pk"]),
                indent + 'End if']
    return [indent + 'Form.rows:=' + es_expr(t, spec)]

def reselect_lines(t, indent):
    """After Form.rows rebuild: re-resolve Form.selected to the fresh entity."""
    return [indent + 'If (Form.isNew=False)',
            indent + '\t$keep:=Form.selected.%s' % t["pk"],
            indent + '\tForm.selected:=ds.%s.get($keep)' % t["name"],
            indent + '\tIf (Form.selected=Null)',
            indent + '\t\tForm.selected:=ds.%s.new()' % t["name"],
            indent + '\t\tForm.isNew:=True',
            indent + '\tEnd if',
            indent + 'End if']


def fk_sync_lines(t, indent, selected="Form.selected"):
    """Sync FK dropdown indexes from Form.selected's related entities."""
    L = []
    for fn,(rt,rpk,nton) in t["fk"].items():
        L.append(indent + 'If (%s.%s=Null)' % (selected, nton))
        L.append(indent + '\tNWSetDropdown(Form.dd_%s; Null)' % fn)
        L.append(indent + 'Else')
        L.append(indent + '\tNWSetDropdown(Form.dd_%s; %s.%s.%s)' % (fn, selected, nton, rpk))
        L.append(indent + 'End if')
    return L

def detail_fields(t):
    return [f for f in t["fields"] if f[0] != t["pk"]]

def form_json_browser(spec):
    t = BYNAME[spec["table"]]
    W, H = 1100, 700
    objs = {}
    bg = {"type":"rectangle","left":0,"top":0,"width":W,"height":H,
          "fill":"#FEFEFE","stroke":"transparent","strokeWidth":0}
    objs["bg"] = bg
    objs["hdrTitle"] = {"type":"text","text":spec["title"],"left":16,"top":12,
                        "width":400,"height":26,"fontSize":18,"fontWeight":"bold","stroke":"#1F2937"}
    lbcols = []
    for i,(ds_expr,head,wid) in enumerate(spec["cols"]):
        lbcols.append({"name":"c%d"%i,"dataSource":ds_expr,"width":wid,
                       "minWidth":40,"truncateMode":"none","enterable":False,
                       "header":{"name":"h%d"%i,"text":head}})
    objs["lbRecords"] = {"type":"listbox","listboxType":"collection",
        "dataSource":"Form.rows","currentItemSource":"Form.selected",
        "left":16,"top":52,"width":560,"height":H-140,"resizingMode":"legacy",
        "rowHeight":"24px","verticalAlign":"middle","columns":lbcols,
        "events":["onSelectionChange"]}
    fields = detail_fields(t)
    px = 600
    colw = 240
    per_col = (len(fields)+1)//2
    list_bottom = 52 + (H-140)
    maxrows = per_col
    panel_h = maxrows*30 + 20
    if 52 + panel_h > H - 60:
        panel_h = H - 60 - 52
    for i,(fn,ac,k) in enumerate(fields):
        col = i//per_col
        rowi = i%per_col
        x = px + col*colw
        y = 52 + rowi*30
        kind = "fk" if fn in t["fk"] else k
        objs["lbl_"+fn] = {"type":"text","text":field_label(fn),"left":x,"top":y+2,
                           "width":95,"height":20,"fontSize":11,"stroke":"#4B5563"}
        if kind == "bool":
            objs["in_"+fn] = {"type":"checkbox","dataSource":"Form.selected."+fn,
                "left":x+100,"top":y,"width":130,"height":20,"events":[]}
        elif kind == "fk":
            objs["dd_"+fn] = {"type":"dropdown","dataSource":"Form.dd_"+fn,
                "dataSourceTypeHint":"object","left":x+100,"top":y,"width":135,"height":20}
        else:
            o = {"type":"input","dataSource":"Form.selected."+fn,
                 "left":x+100,"top":y,"width":135,"height":20,"multiline":"no"}
            if kind == "date":
                o["dataSourceTypeHint"]="date"; o["dateFormat"]="systemShort blankIfNull"
            elif kind == "real":
                o["dataSourceTypeHint"]="number"; o["numberFormat"]="#,##0.00"
            elif kind == "long":
                o["dataSourceTypeHint"]="number"; o["numberFormat"]="#,##0"
            else:
                o["dataSourceTypeHint"]="text"
            objs["in_"+fn] = o
    by = H-44
    btns = [("btnNew","New",16),("btnSave","Save",116),("btnDelete","Delete",216),("btnRefresh","Refresh",316)]
    bx = 430
    for nm,lb in spec.get("extra", []):
        btns.append((nm,lb,bx)); bx += 110
    btns.append(("btnClose","Close",W-110))
    for nm,lb,x in btns:
        o = {"type":"button","text":lb,"left":x,"top":by,"width":96,"height":28}
        if nm == "btnClose":
            o["action"] = "cancel"
        else:
            o["method"] = "ObjectMethods/%s.4dm" % nm
            o["events"] = ["onClick"]
        objs[nm] = o
    form = {
        "$4d":{"version":"1","kind":"form"},
        "windowSizingX":"fixed","windowSizingY":"fixed",
        "windowMinWidth":W,"windowMinHeight":H,
        "windowMaxWidth":W,"windowMaxHeight":H,
        "rightMargin":0,"bottomMargin":0,
        "events":["onLoad","onUnload","onSelectionChange"],
        "windowTitle":spec["title"],
        "destination":"detailScreen",
        "colorScheme":"light",
        "method":"method.4dm",
        "pages":[{"objects":{"bg":bg}},{"objects":objs}]
    }
    return form

def gen_form_method(spec):
    t = BYNAME[spec["table"]]
    L = []
    L.append('// %s — form method (Access "%s" port).' % (spec["title"], spec.get("accessForm", spec["title"])))
    L.append('// Listbox is bound to an ORDA entity selection (Form.rows); the detail')
    L.append('// panel edits Form.selected directly. Save persists via entity.save().')
    L.append('Case of')
    L.append('\t: (FORM Event.code=On Load)')
    L.append('\t\tvar $r')
    for fn,(rt,rpk,nton) in t["fk"].items():
        L.append('\t\tForm.dd_%s:=New object("values"; New collection(); "ids"; New collection(); "index"; -1; "currentValue"; "")' % fn)
        L.append('\t\tFor each ($r; ds.%s.all())' % rt)
        L.append('\t\t\tForm.dd_%s.values.push($r.label)' % fn)
        L.append('\t\t\tForm.dd_%s.ids.push($r.%s)' % (fn, rpk))
        L.append('\t\tEnd for each')
    for ln in rows_assign('\t\t', t, spec):
        L.append(ln)
    L.append('\t\tForm.isNew:=True')
    L.append('\t\tForm.selected:=ds.%s.new()' % t["name"])
    L.append('')
    L.append('\t: (FORM Event.code=On Selection Change)')
    L.append('\t\tIf (FORM Event.objectName="lbRecords")')
    L.append('\t\t\tIf (Form.selected=Null)')
    L.append('\t\t\t\tForm.isNew:=True')
    L.append('\t\t\t\tForm.selected:=ds.%s.new()' % t["name"])
    L.append('\t\t\tElse')
    L.append('\t\t\t\tForm.isNew:=False')
    L.append('\t\t\tEnd if')
    for ln in fk_sync_lines(t, '\t\t\t'):
        L.append(ln)
    L.append('\t\tEnd if')
    L.append('End case')
    return "\n".join(L) + "\n"

def gen_object_method(spec, btn):
    t = BYNAME[spec["table"]]
    pk = t["pk"]
    L = ['// %s — %s object method.' % (spec["title"], btn)]
    L.append('If (FORM Event.code=On Clicked)')
    if btn == "btnNew":
        L.append('\tLISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)')
        L.append('\tForm.isNew:=True')
        L.append('\tForm.selected:=ds.%s.new()' % t["name"])
        for fn in t["fk"]:
            L.append('\tNWSetDropdown(Form.dd_%s; Null)' % fn)
    elif btn == "btnSave":
        L.append('\tvar $e')
        L.append('\tvar $status : Object')
        L.append('\tvar $keep')
        L.append('\tvar $m')
        L.append('\t$e:=Form.selected')
        L.append('\tIf ($e=Null)')
        L.append('\t\tALERT("Nothing to save")')
        L.append('\t\treturn')
        L.append('\tEnd if')
        L.append('\tvar $fk')
        for fn,(rt,rpk,nton) in t["fk"].items():
            L.append('\t$fk:=NWGetDropdown(Form.dd_%s)' % fn)
            L.append('\tIf ($fk=Null)')
            L.append('\t\t$e.%s:=Null' % nton)
            L.append('\tElse')
            L.append('\t\t$e.%s:=ds.%s.get($fk)' % (nton, rt))
            L.append('\tEnd if')
        if not t["pkAuto"]:
            L.append('\tIf (Form.isNew=True)')
            L.append('\t\t$m:=ds.%s.all().max("%s")' % (t["name"], pk))
            L.append('\t\tIf ($m=Null)\n\t\t$m:=0\n\tEnd if')
            L.append('\t\t$e.%s:=$m+1' % pk)
            L.append('\tEnd if')
        L.append('\t$status:=$e.save()')
        L.append('\tIf ($status.success)')
        for ln in rows_assign('\t\t', t, spec):
            L.append(ln)
        L.append('\t\t$keep:=$e.%s' % pk)
        L.append('\t\tForm.selected:=ds.%s.get($keep)' % t["name"])
        L.append('\t\tIf (Form.selected=Null)')
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        L.append('\t\tElse')
        L.append('\t\t\tForm.isNew:=False')
        L.append('\t\tEnd if')
        for ln in fk_sync_lines(t, '\t\t'):
            L.append(ln)
        L.append('\tElse')
        L.append('\t\tALERT("Save failed")')
        L.append('\tEnd if')
    elif btn == "btnDelete":
        L.append('\tIf (Form.isNew=True)')
        L.append('\t\tALERT("Save the record before deleting it")')
        L.append('\tElse')
        L.append('\t\tCONFIRM("Delete this record?")')
        L.append('\t\tIf (OK#1)')
        L.append('\t\t\tForm.selected.drop()')
        L.append('\t\t\tLISTBOX SELECT ROW(*; "lbRecords"; 0; lk replace selection)')
        for ln in rows_assign('\t\t\t', t, spec):
            L.append(ln)
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        for fn in t["fk"]:
            L.append('\t\t\tNWSetDropdown(Form.dd_%s; Null)' % fn)
        L.append('\t\tEnd if')
        L.append('\tEnd if')
    elif btn == "btnRefresh":
        L.append('\tvar $keep')
        L.append('\tIf (Form.isNew=False)')
        L.append('\t\t$keep:=Form.selected.%s' % pk)
        L.append('\tElse')
        L.append('\t\t$keep:=Null')
        L.append('\tEnd if')
        for ln in rows_assign('\t', t, spec):
            L.append(ln)
        L.append('\tIf ($keep#Null)')
        L.append('\t\tForm.selected:=ds.%s.get($keep)' % t["name"])
        L.append('\t\tIf (Form.selected=Null)')
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        L.append('\t\tElse')
        L.append('\t\t\tForm.isNew:=False')
        L.append('\t\tEnd if')
        for ln in fk_sync_lines(t, '\t\t'):
            L.append(ln)
        L.append('\tEnd if')
    elif btn == "btnDetails":
        L.append('\tIf (Form.isNew=True)')
        L.append('\t\tALERT("Save the order before viewing its details")')
        L.append('\tElse')
        L.append('\t\tNWOpen(New object("name"; "OrderDetails"; "title"; "Order Details — Order "+String(Form.selected.orderId); "filterField"; "orderId"; "filterValue"; Form.selected.orderId))')
        L.append('\tEnd if')
    elif btn.startswith("btnAction_"):
        action = btn[len("btnAction_"):]
        L.append('\tvar $r : Object')
        L.append('\tvar $keep')
        L.append('\tIf (Form.isNew=True)')
        L.append('\t\tALERT("Select a saved order first")')
        L.append('\tElse')
        L.append('\t\t$keep:=Form.selected.%s' % pk)
        L.append('\t\t$r:=NWOrderAction($keep; "%s")' % action)
        L.append('\t\tALERT($r.message)')
        for ln in rows_assign('\t\t', t, spec):
            L.append(ln)
        L.append('\t\tForm.selected:=ds.%s.get($keep)' % t["name"])
        L.append('\t\tIf (Form.selected=Null)')
        L.append('\t\t\tForm.isNew:=True')
        L.append('\t\t\tForm.selected:=ds.%s.new()' % t["name"])
        L.append('\t\tElse')
        L.append('\t\t\tForm.isNew:=False')
        L.append('\t\tEnd if')
        for ln in fk_sync_lines(t, '\t\t'):
            L.append(ln)
        L.append('\tEnd if')
    L.append('End if')
    return "\n".join(L) + "\n"

def gen_entity_class(t):
    """Sources/Classes/<Table>Entity.4dm — ORDA entity class with computed
    attributes (label, FK labels, inventory math, order totals)."""
    L = []
    L.append('// cs.%sEntity — computed attributes ported from the Access' % t["name"])
    L.append('// Northwind sample (combo-column labels, Inventory query math,')
    L.append('// order extended/total price). Stored attributes come from the table.')
    L.append('Class extends Entity')
    L.append('')
    L.append('// label — display text used by foreign-key dropdowns and list columns')
    L.append('Function get label() : Text')
    if t["name"] in ("Customers","Employees","Shippers","Suppliers"):
        L += [
        '\tIf ((This.company#Null) && (This.company#""))',
        '\t\treturn This.company',
        '\tEnd if',
        '\tIf ((This.lastName#Null) && (This.firstName#Null))',
        '\t\tIf ((This.lastName#"") && (This.firstName#""))',
        '\t\t\treturn This.lastName+", "+This.firstName',
        '\t\tEnd if',
        '\tEnd if',
        '\tIf (This.lastName#Null)',
        '\t\tIf (This.lastName#"")',
        '\t\t\treturn This.lastName',
        '\t\tEnd if',
        '\tEnd if',
        '\tIf (This.firstName#Null)',
        '\t\tIf (This.firstName#"")',
        '\t\t\treturn This.firstName',
        '\t\tEnd if',
        '\tEnd if',
        '\treturn ""',
        ]
    else:
        L.append('\treturn %s' % label_expr_this(t))
    for fn, (rt, rpk, nton) in t["fk"].items():
        L.append('')
        L.append('// %sLabel — label of the related %s record ("" when Null)' % (nton, rt))
        L.append('Function get %sLabel() : Text' % nton)
        L.append('\tIf (This.%s=Null)' % nton)
        L.append('\t\treturn ""')
        L.append('\tEnd if')
        L.append('\treturn This.%s.label' % nton)
    if t["name"] == "OrderDetails":
        L += [
        '',
        '// extendedPrice — quantity * unitPrice * (1 - discount) (Access "Order Details Extended")',
        'Function get extendedPrice() : Real',
        '\treturn NWNum(This.quantity)*NWNum(This.unitPrice)*(1-NWNum(This.discount))',
        ]
    if t["name"] == "Orders":
        L += [
        '',
        '// orderSubtotal — SUM(quantity*unitPrice*(1-discount)) over order lines',
        'Function get orderSubtotal() : Real',
        '\tvar $s : Real',
        '\tvar $d',
        '\tFor each ($d; This.orderOrderDetails)',
        '\t\t$s:=$s+NWNum($d.quantity)*NWNum($d.unitPrice)*(1-NWNum($d.discount))',
        '\tEnd for each',
        '\treturn $s',
        '',
        '// orderTotal — subtotal + shipping + taxes (Access "Order Price Totals")',
        'Function get orderTotal() : Real',
        '\treturn This.orderSubtotal+NWNum(This.shippingFee)+NWNum(This.taxes)',
        '',
        '// orderYear / orderQuarter — Sales Analysis grouping (Access "Sales Analysis")',
        'Function get orderYear() : Integer',
        '\tIf (This.orderDate=Null)',
        '\t\treturn 0',
        '\tEnd if',
        '\treturn Year of(This.orderDate)',
        '',
        'Function get orderQuarter() : Integer',
        '\tIf (This.orderDate=Null)',
        '\t\treturn 0',
        '\tEnd if',
        '\treturn Int((Month of(This.orderDate)-1)/3)+1',
        ]
    if t["name"] == "Products":
        L += [
        '',
        '// Inventory query math (Access "Inventory" + "Inventory *" sub-queries):',
        '// type 1=Purchased adds, 2=Sold subtracts, 3=On Hold reduces availability.',
        'Function get qtyPurchased() : Real',
        '\tvar $s : Real',
        '\tvar $t',
        '\tvar $tt',
        '\tFor each ($t; This.productInventoryTransactions)',
        '\t\t$tt:=$t.transactionType',
        '\t\tIf ($tt.id=1)\n\t\t\t$s:=$s+NWNum($t.quantity)\n\t\tEnd if',
        '\tEnd for each',
        '\treturn $s',
        '',
        'Function get qtySold() : Real',
        '\tvar $s : Real',
        '\tvar $t',
        '\tvar $tt',
        '\tFor each ($t; This.productInventoryTransactions)',
        '\t\t$tt:=$t.transactionType',
        '\t\tIf ($tt.id=2)\n\t\t\t$s:=$s+NWNum($t.quantity)\n\t\tEnd if',
        '\tEnd for each',
        '\treturn $s',
        '',
        'Function get qtyOnHold() : Real',
        '\tvar $s : Real',
        '\tvar $t',
        '\tvar $tt',
        '\tFor each ($t; This.productInventoryTransactions)',
        '\t\t$tt:=$t.transactionType',
        '\t\tIf ($tt.id=3)\n\t\t\t$s:=$s+NWNum($t.quantity)\n\t\tEnd if',
        '\tEnd for each',
        '\treturn $s',
        '',
        '// qtyOnHand = purchased - sold; qtyAvailable = onHand - onHold',
        'Function get qtyOnHand() : Real',
        '\treturn This.qtyPurchased-This.qtySold',
        '',
        'Function get qtyAvailable() : Real',
        '\treturn This.qtyOnHand-This.qtyOnHold',
        '',
        '// qtyOnOrder — PO detail lines not yet posted to inventory',
        'Function get qtyOnOrder() : Real',
        '\tvar $s : Real',
        '\tvar $d',
        '\tFor each ($d; This.productPurchaseOrderDetails)',
        '\t\tIf ($d.postedToInventory=False)\n\t\t\t$s:=$s+NWNum($d.quantity)\n\t\tEnd if',
        '\tEnd for each',
        '\treturn $s',
        '',
        '// qtyOnBackOrder — order lines with statusId 4 ("On Order")',
        'Function get qtyOnBackOrder() : Real',
        '\tvar $s : Real',
        '\tvar $d',
        '\tvar $st',
        '\tFor each ($d; This.productOrderDetails)',
        '\t\t$st:=$d.status',
        '\t\tIf ($st.statusId=4)\n\t\t\t$s:=$s+NWNum($d.quantity)\n\t\tEnd if',
        '\tEnd for each',
        '\treturn $s',
        '',
        'Function get qtyCurrentLevel() : Real',
        '\treturn This.qtyAvailable+This.qtyOnOrder-This.qtyOnBackOrder',
        '',
        'Function get qtyBelowTarget() : Real',
        '\treturn NWNum(This.targetLevel)-This.qtyCurrentLevel',
        '',
        '// qtyToReorder — IIf chain from the Access Inventory query',
        'Function get qtyToReorder() : Real',
        '\tvar $below : Real',
        '\tvar $min : Real',
        '\t$below:=This.qtyBelowTarget',
        '\tIf ($below<=0)',
        '\t\treturn 0',
        '\tEnd if',
        '\t$min:=NWNum(This.minReorderQuantity)',
        '\tIf (($min>0) && ($below<$min))',
        '\t\treturn $min',
        '\tEnd if',
        '\treturn $below',
        ]
    return "\n".join(L) + "\n"

def gen_home_form():
    W, H = 560, 640
    bg = {"type":"rectangle","left":0,"top":0,"width":W,"height":H,
          "fill":"#1F2937","stroke":"transparent","strokeWidth":0}
    objs = {}
    objs["hdrTitle"] = {"type":"text","text":"Northwind","left":24,"top":20,
                        "width":300,"height":34,"fontSize":26,"fontWeight":"bold","stroke":"#FFFFFF"}
    objs["hdrSub"] = {"type":"text","text":"Microsoft Access sample ported to 4D (JETDB)","left":24,"top":58,
                      "width":480,"height":20,"fontSize":12,"stroke":"#D1D5DB"}
    cols = 2
    bw, bh, gx, gy = 250, 40, 16, 14
    x0, y0 = 24, 100
    for i,(nm,label,form,title) in enumerate(HOME_BUTTONS):
        r, c = divmod(i, cols)
        x = x0 + c*(bw+gx); y = y0 + r*(bh+gy)
        o = {"type":"button","text":label,"left":x,"top":y,"width":bw,"height":bh,
             "fontSize":13}
        o["method"] = "ObjectMethods/%s.4dm" % nm
        o["events"] = ["onClick"]
        objs[nm] = o
    form = {
        "$4d":{"version":"1","kind":"form"},
        "windowSizingX":"fixed","windowSizingY":"fixed",
        "windowMinWidth":W,"windowMinHeight":H,
        "windowMaxWidth":W,"windowMaxHeight":H,
        "rightMargin":0,"bottomMargin":0,
        "events":["onLoad"],
        "windowTitle":"Northwind",
        "destination":"detailScreen",
        "colorScheme":"light",
        "method":"method.4dm",
        "pages":[{"objects":{"bg":bg}},{"objects":objs}]
    }
    return form

def gen_home_object_method(nm, label, form, title):
    L = ['// Home — %s button.' % label]
    L.append('If (FORM Event.code=On Clicked)')
    if form is None:
        L.append('\tTestAll')
    else:
        L.append('\tNWOpen(New object("name"; "%s"; "title"; "%s"))' % (form, title))
    L.append('End if')
    return "\n".join(L) + "\n"

CIALl_ = """// CIAll — headless CI entry point (tool4d --startup-method=CIAll).
// Seeds the database, runs assertions on schema + computed attributes,
// reports via LOG EVENT (stdout) and quits. Dialog commands are forbidden
// under tool4d, so results go to stderr/stdout markers, not ALERT.
ON ERR CALL("CIDumpError"; ek local)

SeedData

var $fails : Integer
var $p
var $o
var $d

$fails:=0

$p:=ds.Products.query("productName = :1"; "Northwind Traders Chai").first()
If (($p=Null) || ($p.qtyOnHand<=0) || ($p.qtyToReorder<0))
	$fails:=$fails+1
End if

$o:=ds.Orders.all().first()
If ($o=Null)
	$fails:=$fails+1
Else
	If ($o.orderTotal<=0)
		$fails:=$fails+1
	End if
End if

$d:=ds.OrderDetails.query("order.orderId = :1"; 30)
If ($d.length<1)
	$fails:=$fails+1
End if

// end-to-end: create an order + line, then invoice it via NWOrderAction
var $no : Integer
var $ne
var $nd
var $st : Object
var $st2 : Object
var $r : Object

$no:=ds.Orders.all().max("orderId")+1
$ne:=ds.Orders.new()
$ne.orderId:=$no
$ne.customer:=ds.Customers.all().first()
$ne.orderDate:=Current date
$ne.status:=ds.OrdersStatus.query("statusName = :1"; "New").first()
$st:=$ne.save()
If ($st.success)
	$nd:=ds.OrderDetails.new()
	$nd.id:=ds.OrderDetails.all().max("id")+1
	$nd.order:=$ne
	$nd.product:=ds.Products.all().first()
	$nd.quantity:=2
	$nd.unitPrice:=10
	$st2:=$nd.save()
	If ($st2.success)
		$r:=NWOrderAction($no; "invoice")
		LOG EVENT(Into system standard outputs; "CI order action: "+$r.message)
		If ($r.success=False)
			$fails:=$fails+1
		End if
	Else
		$fails:=$fails+1
	End if
Else
	$fails:=$fails+1
End if

LOG EVENT(Into system standard outputs; "CI checks fails="+String($fails))
If ($fails=0)
	LOG EVENT(Into system standard outputs; "CI PASS")
Else
	LOG EVENT(Into system standard outputs; "CI FAIL")
End if
QUIT 4D
"""

CIDUMP = """// CIDumpError — ON ERR target for CIAll; reports the failure on stdout
// because tool4d discards the runtime error dialog.
var $first : Object
ON ERR CALL(""; ek local)
$first:=Last errors[0]
LOG EVENT(Into system standard outputs; "CI ERROR in "+Error method+":"+String(Error line)+" ("+String($first.errCode)+"): "+$first.message)
"""

TESTALL = """// TestAll — headless self-test: verifies schema, seed data and the ported
// computations, then reports a summary via ALERT (captured on stderr by tool4d).
var $counts : Object
var $msg : Text
var $p
var $o

$counts:=New object()
$counts.Customers:=ds.Customers.length
$counts.Employees:=ds.Employees.length
$counts.Products:=ds.Products.length
$counts.Orders:=ds.Orders.length
$counts.OrderDetails:=ds.OrderDetails.length
$counts.Invoices:=ds.Invoices.length
$counts.PurchaseOrders:=ds.PurchaseOrders.length
$counts.InventoryTransactions:=ds.InventoryTransactions.length

// spot-check computed attributes
$p:=ds.Products.query("productName = :1"; "Northwind Traders Chai").first()
If ($p#Null)
	$msg:="Chai qtyOnHand="+String($p.qtyOnHand)+" qtyToReorder="+String($p.qtyToReorder)
Else
	$msg:="Chai not found"
End if
$o:=ds.Orders.all().first()
If ($o#Null)
	$msg:=$msg+" | first order total="+String($o.orderTotal)
End if

ALERT("JETDB Northwind self-test | "+$msg+" | Customers="+String($counts.Customers)+" Orders="+String($counts.Orders)+" Details="+String($counts.OrderDetails))
"""

# ---------------------------------------------------------------- emit all
def main():
    w("Project/JETDB_Northwind.4DProject",
      '{\n  "$comment": "The project file serves as an anchor to locate other project files",\n  "compatibilityVersion": 2102,\n  "tokenizedText": false\n}\n')
    w(".gitignore", GITIGNORE)
    w("Project/Sources/catalog.4DCatalog", gen_catalog())
    w("Project/Sources/folders.json", FOLDERS)
    w("Project/Sources/menus.json", MENUS)
    w("Project/Sources/roles.json", ROLES)
    w("Project/Sources/dependencies.json", DEPS)
    w("Project/Sources/catalog_editor.json", CATALOG_EDITOR)
    w("Project/Sources/Methods/Start.4dm", START)
    w("Project/Sources/Methods/SeedData.4dm", gen_seed())
    w("Project/Sources/Methods/NWDate.4dm", NWDATE)
    w("Project/Sources/Methods/NWOpen.4dm", NWOPEN)
    w("Project/Sources/Methods/NWSetDropdown.4dm", NWSETDD)
    w("Project/Sources/Methods/NWGetDropdown.4dm", NWGETDD)
    w("Project/Sources/Methods/NWOrderAction.4dm", NWORDERACT)
    w("Project/Sources/DatabaseMethods/onStartup.4dm", "SeedData\nStart\n")

    # ORDA entity classes (computed attributes used by forms/list columns)
    for t in TABLES:
        w("Project/Sources/Classes/%sEntity.4dm" % t["name"], gen_entity_class(t))

    w("Project/Sources/Methods/TestAll.4dm", TESTALL)
    w("Project/Sources/Methods/CIAll.4dm", CIALl_)
    w("Project/Sources/Methods/CIDumpError.4dm", CIDUMP)
    w("Project/Sources/Methods/ui_shot.4dm", UI_SHOT)
    w("Project/Sources/Methods/ui_shot_capture.4dm", UI_SHOT_CAPTURE)
    w("Project/Sources/Methods/NWNum.4dm", NWNUM)
    w("Project/Sources/Methods/compileTest.4dm", COMPILETEST)
    w("Project/Sources/Methods/ui_open.4dm", UI_OPEN)

    # Home switchboard form
    w("Project/Sources/Forms/Home/form.4DForm", json.dumps(gen_home_form(), indent="\t", ensure_ascii=False) + "\n")
    w("Project/Sources/Forms/Home/method.4dm", "// Home — switchboard (Access Home form port).\n// Buttons live in ObjectMethods/.\n")
    for nm,label,form,title in HOME_BUTTONS:
        w("Project/Sources/Forms/Home/ObjectMethods/%s.4dm" % nm, gen_home_object_method(nm,label,form,title))

    for spec in FORMS:
        t = BYNAME[spec["table"]]
        base = "Project/Sources/Forms/%s" % spec["name"]
        w(base + "/form.4DForm", json.dumps(form_json_browser(spec), indent="\t", ensure_ascii=False) + "\n")
        w(base + "/method.4dm", gen_form_method(spec))
        btns = ["btnNew","btnSave","btnDelete","btnRefresh"] + [b[0] for b in spec.get("extra",[])]
        for b in btns:
            w(base + "/ObjectMethods/%s.4dm" % b, gen_object_method(spec, b))

    print("generated OK")

if __name__ == "__main__":
    main()
