# Branch Sales Batch Processing (COBOL + JCL)

A batch job that combines daily sales files from two branches (North and South) into one validated, de-duplicated file and a per-product sales report. Written as my mainframe capstone.

## What it does

1. Validates every sale record and writes bad ones to a rejects file with a reason code.
2. Sorts each branch by product code, sale date and order number.
3. Merges the two branches and drops duplicate orders.
4. Loads a product master table and prints totals per product and per branch.
5. Checks record counts (control totals) and sets a return code.

With the sample data: 55 records read, 8 rejected in validation, 2 duplicates dropped, 45 reported.

COBOL features used: `SORT` with input procedures, `MERGE` with an output procedure, copybooks with `REPLACING`, `OCCURS` tables with `SEARCH`, and 88-level condition names.

## Layout

| Folder | Contents |
|---|---|
| `cobol/` | The program |
| `copybooks/` | Sale, product and report record layouts |
| `jcl/` | Cleanup, allocation, compile, link and run steps |
| `data/` | Sample input |
| `expected-output/` | Merged file, rejects and report for that input |
| `run/` | Script to run it locally |

## Run it locally

With GnuCOBOL installed (tested with 3.1.2):

    sh run/run.sh

Output goes to `build/`. The sample data ends with return code 4.

## Return codes

| Code | Meaning |
|---|---|
| 0 | Clean run |
| 4 | Records rejected or duplicates dropped |
| 8 | Control check failed |
| 16 | Product table full |

## Reject codes

| Code | Reason |
|---|---|
| R01 | Quantity not numeric |
| R02 | Quantity is zero |
| R03 | Invalid date |
| R04 | Blank product code |
| R05 | Price not numeric |
| R06 | Record in the wrong branch file |
| D01 | Duplicate order |

## About the JCL

I developed this on a mainframe emulator that uses GnuCOBOL, so some program names differ from IBM z/OS:

| Emulator | z/OS equivalent |
|---|---|
| `IMFBR14` | `IEFBR14` |
| `IMCOBOL` | `IGYCRCTL` |
| `IMLINK` | `IEWL` |

The JCL has not been run on real z/OS, and would need site-specific changes there.

## Limitations

- Date validation checks month 1–12 and day 1–31, not the length of each month.
- The product table holds up to 100 products.

Originally written and tested on an emulator. Later reviewed with Claude, which flagged portability bugs and wrote the current README; these are fixed in the second commit.
