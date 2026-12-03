![version](https://img.shields.io/badge/version-21.2%20LTS-3B69E9)

# JETDB_Northwind

A 4D 21.2 LTS port of the Microsoft Access **Northwind** sample application
(`northwind.accdb`, ACE14). The schema, the sample data and the order
workflow are carried over from the Access file; the UI is rebuilt in
project mode with ORDA entity classes and form classes.

- Original: Microsoft Access Northwind sample (`.accdb`)
- Target: 4D 21.2 LTS (build 100695), project mode, ORDA + form classes
- Verified headlessly with tool4d (`Project/Sources/Methods/CIAll.4dm`)
  and in the 4D GUI (`ui_shot` startup method + `FORM SCREENSHOT`)

## Requirements

- 4D 21.2 LTS or later (verified with build 100695 on macOS)
- No network access, no components, no API keys — everything runs locally
- The sample data file `Data/northwind.4DD` is committed to the repository

## What's inside

- **20 tables / 25 relations / 47 indexes** — generated from the Access
  schema (`tools/generate_port.py` reads a jetdb dump of the `.accdb`)
- **ORDA entity classes** (`Project/Sources/Classes/`) with the computed
  attributes the Access queries used: product inventory levels
  (`qtyOnHand`, `qtyAvailable`, `qtyOnOrder`, `qtyOnBackOrder`,
  `qtyToReorder`, …), order totals, labels for combo boxes — plus
  relation-showcase getters (`orderCount`, `lifetimeSales`,
  `customerCountry`, …) that traverse the 1-to-N / N-to-1 attributes
- **15 forms** — a Home switchboard, browser forms for Customers,
  Employees, Shippers, Suppliers, Products, Orders, Order Details,
  Purchase Orders, Purchase Order Details, Inventory Transactions,
  Invoices, and the Inventory / Sales reports — and a **Relations**
  showcase form
- **Relations in the UI** — browser forms with a 1-to-N relation show a
  related-records pane under the list (Orders → Order Lines + Invoices,
  Customers → Orders, Products → Order Lines + Inventory Transactions,
  Suppliers → Purchase Orders, …), bound to the entity selection the
  relation attribute returns
- **Relation-path queries** — `NWQueryOrdersByCountry` (query path
  `customer.country`), `NWQueryChainedOrders` (entity-selection chaining
  `products → order lines → orders`), `NWQueryCustomersWithOrders`
  (selection projection `.customer`), `NWQueryOrderLinesByYear` (multi-level
  path `order.orderDate`) — all exercised by `CIAll` and demoed on the
  Relations form
- **Project methods** — `NWOrderAction` ports the Access order workflow
  (invoice → ship → close / cancel), `NWOpen`/`NWSetDropdown`/
  `NWGetDropdown`/`NWDate`/`NWNum` are shared helpers, `SeedData` loads
  the sample rows
- **`tools/generate_port.py`** — regenerates the whole `Project/` tree
  from a jetdb dump (`jetdb dump northwind.accdb /tmp/nw-dump`)
- **Stylesheets** — `styleSheets.css` (light/dark via
  `prefers-color-scheme`), `styleSheets_mac.css` (Liquid Glass 27px /
  mac-classic 23px button heights), `styleSheets_windows.css`
  (Fluent UI heights — unverified on Windows, kept at the previous 28px)

## Getting started

Open `Project/JETDB_Northwind.4DProject` in 4D 21.2 LTS, or from the
command line:

```sh
"/Applications/4D 21.2 LTS (100695)/4D.app/Contents/MacOS/4D" \
  --project /path/to/JETDB_Northwind/Project/JETDB_Northwind.4DProject \
  --data    /path/to/JETDB_Northwind/Data/northwind.4DD
```

The Home form is a switchboard; pick a table to open its browser form.

## Headless verification

```sh
# whole-project compile check -> compile.json
"/Applications/4D 21.2 LTS (100695)/tool4d.app/Contents/MacOS/tool4d" \
  --project Project/JETDB_Northwind.4DProject \
  --startup-method compileTest --dataless --skip-onstartup

# seed + entity getters + order workflow -> CI PASS on stderr
"/Applications/4D 21.2 LTS (100695)/tool4d.app/Contents/MacOS/tool4d" \
  --project Project/JETDB_Northwind.4DProject \
  --data /tmp/nw.4dd --create-data --skip-onstartup \
  --startup-method CIAll
```

GUI smoke test (real 4D, not tool4d — `DIALOG` is required):

```sh
"/Applications/4D 21.2 LTS (100695)/4D.app/Contents/MacOS/4D" \
  Project/JETDB_Northwind.4DProject \
  --data Data/northwind.4DD --skip-onstartup \
  --startup-method ui_shot \
  --user-param "Orders:/tmp/orders.png"
```

## Regenerating

```sh
jetdb dump northwind.accdb /tmp/nw-dump
python3 tools/generate_port.py /tmp/nw-dump
```
