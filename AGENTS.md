# AGENTS.md

Guidance for any coding agent (Codex, Cursor, etc.) working in this repository.

## Purpose
This repo holds the deliverables for the GMC (GoMyCode) checkpoints. Each checkpoint is a
self-contained subfolder that a reviewer or an automated evaluator can open on its own.

## Layout
```
GMC-checkpoints/
├── AGENTS.md            # this file (agent rules, shared by every checkpoint)
├── CLAUDE.md            # agent entry point, imports AGENTS.md
├── README.md            # index of checkpoints
└── <CHECKPOINT>/        # one folder per checkpoint, e.g. DQL/
    ├── README.md        # statement, approach, how to run/verify
    ├── ...solution files
    └── tests/           # runnable checks, when the checkpoint is testable
```

## Rules for every checkpoint
1. Read the checkpoint's instruction file (`<CHECKPOINT>/*instructions*.docx` or `.md`) first and
   answer **every** numbered requirement, in the order given. Number each answer to match.
2. Keep one subfolder per checkpoint. Never mix checkpoints or edit another checkpoint's files.
3. Each checkpoint ships a `README.md` with: the requirements, the files, how to run them, and any
   assumption made where the statement is ambiguous.
4. Solutions must be runnable or verifiable. Add a test or check script when the language allows it,
   run it, and only report success when it passes.
5. Keep solution files plain and readable: comments reference the requirement number; no secrets,
   no personal data, no generated junk or Office lock files (`~$*`).
6. Commit one checkpoint at a time with a clear message (`checkpoint <name>: <what>`).
7. Update the checkpoint table in the root `README.md` when adding a checkpoint.
8. The repo is **public**: never commit credentials, tokens or private data.
9. Authorship: **Mohamed Reda** is the only author. Never add co-author trailers, and never write
   tool or AI names in commits, files, document metadata or the GitHub repo.
10. The evaluator needs the **exact link of each checkpoint folder**, not just the repo:
    `https://github.com/mrdahdah/gmc-checkpoints/tree/main/<CHECKPOINT>` (e.g. `.../tree/main/DQL`). Put it in the root `README.md`
    table and in the checkpoint's own `README.md`, and hand it to the user when the checkpoint is done.

## Adding a new checkpoint
1. Create `<NAME>/` and put the instruction file in it.
2. Implement the solution files and a `README.md`; add `tests/` if applicable.
3. Add a row (with the exact folder link) to the root `README.md`; commit and push to `main`.

## Checkpoint-specific notes
### DQL (checkpoint 1)
- SQL dialect: MySQL 8. Tables: `Customer`, `Product`, `Orders` (composite key
  `Customer_id, Product_id, OrderDate`), taken from the relational model in the instructions.
- Exact link: https://github.com/mrdahdah/gmc-checkpoints/tree/main/DQL
- `DQL/schema.sql` creates tables + sample data; `DQL/queries.sql` answers requirements 1-9
  (requirement 4 is split into 4a/4b); `python -I DQL/tests/test_queries.py` verifies them on SQLite.
