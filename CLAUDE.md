# Agent instructions

@AGENTS.md

## Specifics
- Follow every rule in `AGENTS.md` above; it is the single source of truth for this repo.
- Each checkpoint lives in its own subfolder. When a new checkpoint is given: create the folder,
  solve it, verify it, add its row (with its exact folder link) to the root `README.md`, then commit and push.
- Run the checkpoint's test script before reporting completion (DQL: `python -I DQL/tests/test_queries.py`).
- Author of every commit and file: **Mohamed Reda** only. No co-author trailers, no tool or AI names in commits, files or metadata.
- Never commit Office lock files (`~$*`) or secrets; the repo is public.
- After each checkpoint, give the user its **exact folder link**: `https://github.com/mrdahdah/gmc-checkpoints/tree/main/<CHECKPOINT>`.
