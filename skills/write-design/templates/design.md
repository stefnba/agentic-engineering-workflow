<!-- Delete these comments as you fill. The design holds how the code is structured: where it lives, names, the shape of an API, a screen pattern that several screens share. What a user or a caller observes in a given case is a criterion in spec.md and is not repeated here.

One block per choice, the ones others depend on first. Keep a number with its choice, because "Depends on" lines and review findings cite it.

The running example is invented: bookkeepers export a month's invoices as a CSV file, and the export of customers is planned. -->

# Design: {{TITLE}}

<!-- The title of the work item, as in spec.md. -->

## How it fits together

<!-- Leave this slot until no choice is open, and update it whenever a choice changes. Show the folder tree of the whole result, each part with its choice. Then follow one user action or call through the parts.

Example:

```text
src/
  exports/define-export.ts   turns rows into a CSV response (D3)
  invoices/
    list.ts                  the query behind the list
    export.ts                the export of that list (D1), with the list's query (D2)
```

A bookkeeper clicks Export for May. The browser requests `/invoices.csv?month=2026-05`, `export.ts` gets the rows from `list.ts`, and `define-export.ts` sends them as a file. -->

{{FOLDER_TREE_WITH_THE_CHOICES}}

{{ONE_ACTION_OR_CALL_FOLLOWED_THROUGH_THE_PARTS}}

## D{{N}}: {{QUESTION}}

<!-- Status is "open", "settled", or "settled (not confirmed by the user)" for a choice you made because the user left it to you.
Depends on names the choices whose answer this one rests on.
Common form names the option that the official docs, a published convention or widely used repositories use, with links, or reads "none, only this product has this choice".
Leave out a line or a heading with nothing to say.

An open choice has one heading per option, so that the user can compare them and answer with a letter. Keep a letter with its option, and give a new option the next one. Under each, show how it looks in use, with whatever shows it best: code, a call, a folder tree, an API response, a table or a screen sketch. Then say what it gains and what it costs.

Example of an open choice:

## D2: Who fetches the rows of an export?

Status: open
Depends on: D1
Common form: option A, in the [example-orm guide on exports](https://example.com/guide/exports)

An export has to hold the same invoices the user sees in the list.

### Option A: the query behind the list (recommended)

```ts
export const invoiceExport = defineExport({
  url: "/invoices.csv",
  rows: listInvoices, // the query the screen uses
});
```

The file and the screen never differ. The query needs a way to skip paging.

### Option B: a query of its own

```ts
rows: (filter) => db.invoices.findMany({ where: toWhere(filter) }),
```

It needs no paging, but each filter is written twice.

### Trials

- **Tried:** `listInvoices` without a page size returns all 5,000 seeded rows, run with `npx tsx try.ts` on example-orm 4.1.
- **Untested:** the host streams a file of 50 MB. The build downloads one from a preview.

Once a choice is settled, the choice with its reason and example replaces the options, because the build needs the result and not the comparison. Each option that lost becomes a line under Refused. The trials stay.

Example of a settled choice:

## D1: Where does the code of an export go?

Status: settled

Each list has one export file beside its query, because the planned export of customers (UC-5) then adds a file and changes none.

```text
src/invoices/
  list.ts      the query behind the list
  export.ts    the export of that list
```

### Refused

- **One export service that knows every list:** each new list would have to change it. -->

Status: {{open | settled | settled (not confirmed by the user)}}
Depends on: {{D<N>}}
Common form: {{OPTION_AND_LINKS}}

{{WHAT THE CHOICE HAS TO ACHIEVE, while open | THE CHOICE, ITS REASON AND AN EXAMPLE, once settled}}

### Option {{LETTER}}: {{OPTION}} (recommended)

{{EXAMPLE}}

{{WHAT IT GAINS AND WHAT IT COSTS}}

### Option {{LETTER}}: {{OPTION}}

{{EXAMPLE}}

{{WHAT IT GAINS AND WHAT IT COSTS}}

### Refused

- **{{OPTION}}:** {{WHY_IT_LOST}}

### Trials

- **Tried:** {{CLAIM, WHAT WAS RUN, VERSION AND RESULT}}
- **Untested:** {{CLAIM, AND WHAT IN THE BUILD WILL SHOW IT}}
