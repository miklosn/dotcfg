## Git worktrees

Work that gets its own branch happens in a git worktree, never in the main
checkout. Use the `wt` command (on PATH on every machine); it works in any repo
without repo-side config:

```sh
{{- if eq .agent "claude" }}
wt claude <branch> [base] [-- <claude args>]
                         # wt new + herdr workspace for it + a claude agent started there
{{- end }}
wt new <branch> [base]   # create or check out <branch> in a sibling worktree, prints its path
wt path <branch>         # where an existing worktree lives
wt ls                    # list worktrees
wt rm <branch>           # remove the checkout when the PR is merged (branch is kept)
```

Rules:
{{- if eq .agent "claude" }}
- If your cwd is already the task's worktree, just work there.
- Otherwise, for a task that will become a PR, hand it off instead of editing
  the worktree from here: run
  `wt claude <branch> -- "<self-contained task prompt>"` and stop working on
  the task. The prompt must carry everything the new agent needs (goal,
  findings so far, decisions, constraints), since it starts with no context.
  Tell the user the branch and that a new agent took over. Why: Moshi's diff
  and files views follow the pane's cwd, so work done in a worktree from a
  pane sitting in the main checkout is invisible there.
- Only if herdr isn't running (`wt claude` fails with "herdr is not running")
  fall back to `wt new <branch>` and do all work inside the printed path
  (`cd` there or use absolute paths).
{{- else }}
- Before editing files for a task that will become a PR, run `wt new <branch>`
  and do all work inside the printed path (`cd` there or use absolute paths).
{{- end }}
- Branch names: `<TICKET>-<short-slug>` when a ticket exists, otherwise
  `<type>/<short-slug>` (feat, fix, chore, docs).
- Leave the main checkout's branch and working tree untouched.
- `wt new` and `wt claude` link the gitignored agent context (AGENTS.md,
  CLAUDE.md, .claude) into the worktree. Only `wt claude` and
  `wt open <branch>` create the herdr workspace (nested under the repo's).
- Never `rm -rf` a worktree directory; use `wt rm`.
- Small, throwaway edits that will not be committed (inspecting, scratch
  scripts) may stay in the current directory.
