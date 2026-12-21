# MVS BINTREE — Reentrant PL/I Balanced Binary Tree Library

**MVS BINTREE** is a 1,540+ line, fully reentrant **PL/I** balanced binary tree (AVL / Rank-Tree) subroutine library for IBM MVS / OS/390 / z/OS, written by **Christian Kulovits** in Vienna, Austria (1994).

Based on Donald Knuth's balanced tree algorithms (*TAOCP Vol. 3*), `BINTREE` combines **keyed lookup** and **positional (rank-indexed) access** in a single dynamic data structure, complete with composite ascending/descending sort keys, variable-length item storage, and an internal in-memory ring-buffer trace facility.

## Key Capabilities

* **Dual Access Modes (Keyed & Positional):** Supports both key-ordered trees (`BTPUTK` / `BTGETK`) and rank-indexed positional lists (`BTPUTP` / `BTGETP`) with \(O(\log n)\) insertion, lookup, and deletion via single and double tree rotations.
* **Composite Multi-Field Sort Keys:** Defines up to **10 sort fields** (up to 256 bytes total key length) with independent **Ascending (`A`)** or **Descending (`D`)** ordering—implemented via bitwise complement (`^bChar`) for single-pass key comparison.
* **Generic Key Search:** Supports partial/prefix key lookups via `BTGETK`, distinguishing exact matches (`RC=0`) from generic matches (`RC=4`).
* **Sequential & Tree Traversal:** Maintains doubly-linked node pointers (`pPrev` / `pNext`) alongside tree pointers (`pUp`, `pLlink`, `pRlink`) and automatically tracks the current ordinal cursor position (`lPosition`) across both positional and keyed searches.
* **Built-in Diagnostics & Ring-Buffer Trace:** Validates control blocks via eyecatchers (`BTHD`, `BTRC`), dumps full tree structures or individual nodes (`BTLIST`), and records up to 1,000 internal trace events (`BTRACE`).
* **Fully Reentrant & Dynamic Storage:** Compiled with `PROCEDURE OPTIONS(REENTRANT) REORDER`, allocating variable-length records dynamically via `BASED` structures and the `REFER` option.

## Public Entry Points

| Entry Point | Parameters | Description | Return Codes (`PLIRETC`) |
| :--- | :--- | :--- | :--- |
| **`BTINIT`** | `(pSortFields, pFlags)` | Initializes a new keyed or positional tree and optional trace table; returns `pHeader`. | `0` OK, `8` Key definition error |
| **`BTPUTK`** | `(pHeader, pData, lLen)` | Allocates and inserts a variable-length item by composite sort key; returns `pItem`. | `0` OK, `4` Duplicate key, `8` Positional tree, `12` Item shorter than key, `20` Not initialized |
| **`BTGETK`** | `(pHeader, pKey, lKeyLen)` | Searches for an exact or generic (prefix) key and updates `lPosition`; returns `pItem`. | `0` Exact match, `4` Generic match, `8` Not found, `20` Not initialized |
| **`BTPUTP`** | `(pHeader, pData, lLen, lPos)` | Inserts a variable-length item at ordinal position `lPos` (`0` = append at end); returns `pItem`. | `0` OK, `8` Keyed tree, `20` Not initialized |
| **`BTGETP`** | `(pHeader, lPos)` | Retrieves the item at ordinal position `lPos` (`0` = next sequential item); returns `pItem`. | `0` OK, `4` Not found, `20` Not initialized |
| **`BTDLET`** | `(pHeader, pItem)` | Removes node `pItem`, rebalances the tree, updates ranks, and frees storage. | `0` OK, `4` Not deleted, `20` Not initialized |
| **`BTLIST`** | `(pHeader, pItem, fileOut)` | Formats and writes the entire tree (`pItem = NULL()`) or a single node to `fileOut`. | `0` OK, `20` Not initialized |
| **`BTRACE`** | `(pHeader, fileOut)` | Formats and prints the internal 1,000-entry ring-buffer trace table to `fileOut`. | `0` OK, `20` Not initialized |
| **`BTDROP`** | `(pHeader)` | Frees all allocated nodes and the `BinTreeHeader` control block. | `0` OK, `20` Not initialized |

## Repository Structure

```text
mvs-bintree/
├── README.md          # API reference, return codes & architecture overview
├── pli/
│   └── bintree.pli    # Reentrant PL/I source code (1,542 lines)
└── jcl/
    └── bintree.jcl    # Compile & link JCL
```

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
