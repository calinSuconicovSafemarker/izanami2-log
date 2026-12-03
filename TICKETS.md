# Izanami 2 Log — tickets

Search the audit-log test results (`master_results.csv`) by tool + operation, in the Izanami design.

## T1 — Load the results
- Public `index.html` has no data. `build.ps1` makes a private `izanami2-log.local.html` with the CSV inside (gitignored).
- "Load CSV" button / drag a CSV onto the page swaps in a newer file without rebuilding.
- **Done when:** all 96 rows show; quoted fields with commas parse right.

## T2 — Tool filter
- Chips: `All` · `Outlook Web` · `Graph` · `Exchange` · `Other`, each with a count. Pick one or several; `All` resets.
- Graph includes "Graph app-permission"; Exchange includes "(admin)" and "/ OWA" variants.
- **Done when:** picking Web + Graph shows only those rows.

## T3 — Operation search
- Type `delete` → every delete row for the picked tools: Delete button, Shift+Del, Graph delete, rule delete, and rows whose audit ops contain a delete (SoftDelete, MoveToDeletedItems).
- Several words = all must match. Matches are highlighted. `/` focuses, `Esc` clears.
- **Done when:** `Web` + `delete` returns SM-W, W01, W02, W12 and S03 (sweep, pending).

## T4 — Logged filter + result view
- Chips: `All` · `Logged` · `Not logged` · `Pending` · `Not done`.
- Each row: ID, action, tool, method, logged badge, audit ops (Send greyed as noise).
- Click a row → details: round, status, record types, short client (OWA / REST…), rule-creation logged, notes.
- Stat cards on top count what is currently shown.
- **Done when:** `delete` + `Not logged` shows only the deletes that left no trace.
