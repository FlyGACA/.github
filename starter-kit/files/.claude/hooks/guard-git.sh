#!/usr/bin/env bash
# PreToolUse hook for the Bash tool: refuses the git commands CLAUDE.md forbids.
#   - git push to main or master (named as the destination, or implied: no branch named, or HEAD, while on it)
#   - git push --force / -f, a + refspec, --mirror (--force-with-lease on your own branch is fine)
#   - deleting a remote branch (git push --delete, --prune, git push origin :branch)
#   - git push --all, which pushes every local branch, the default one included
# Every git push in the line is judged on its own arguments (a && b, a; b, a | b, $(a)).
# A guard rail against slips, not a security boundary: Claude Code only sees the text of the command, and
# `sh -c '...'`, an alias, a variable or a script can get around it. The real protection is the branch ruleset on
# the remote (rulesets/README.md in the FlyGACA/.github repository). Needs jq; without it the hook does nothing.
# Exit 2 blocks the command and sends stderr to Claude; exit 0 lets it through.
set -u
command -v jq >/dev/null 2>&1 || exit 0
cmd=$(jq -r '.tool_input.command // empty' 2>/dev/null) || exit 0
[ -n "$cmd" ] || exit 0

block() { echo "Blocked by .claude/hooks/guard-git.sh: $1" >&2; exit 2; }

# "git", any global options (-C dir, -c key=value, --no-pager), then "push"; group 5 is what follows.
push_re='(^|[[:space:]])git([[:space:]]+-[A-Za-z-]+([ =][^[:space:]]+)?)*[[:space:]]+push([[:space:]]+(.*))?$'

check_push() { # check_push <the arguments of one git push>
  local t dest positional=0 head=0 branch
  set -f # a refspec may hold a *; do not let the shell expand it
  for t in $1; do
    case "$t" in
      --force|-f) block "force-push. Use --force-with-lease, and only on a branch you created." ;;
      --mirror) block "--mirror overwrites and deletes remote branches." ;;
      --all|--branches) block "--all pushes every local branch, main included. Name the one branch you mean." ;;
      --delete|-d|--prune) block "deleting a remote branch needs the owner's approval." ;;
      --*) ;;
      -*f*) block "force-push ($t). Use --force-with-lease, and only on a branch you created." ;;
      -*d*) block "deleting a remote branch ($t) needs the owner's approval." ;;
      -*) ;;
      +*) block "a + refspec ($t) is a force-push. Use --force-with-lease, and only on a branch you created." ;;
      :?*) block "deleting a remote branch needs the owner's approval." ;;
      *)
        positional=$((positional + 1))
        case "$t" in HEAD|@) head=1 ;; esac
        dest=${t##*:}; dest=${dest#refs/heads/}
        case "$dest" in
          main|master) block "never push to main or master. Push your own branch and open a draft pull request." ;;
        esac ;;
    esac
  done
  set +f
  # No branch named (git push, git push origin, git push -u origin), or HEAD: git pushes the current branch.
  if [ "$positional" -le 1 ] || [ "$head" = 1 ]; then
    branch=$(git -C "${CLAUDE_PROJECT_DIR:-.}" branch --show-current 2>/dev/null || true)
    case "$branch" in
      main|master) block "you are on $branch, so this would push it. Create a branch first." ;;
    esac
  fi
  return 0
}

# One simple command per line: drop redirections with their targets (2>&1, > file), then split on ; & | ( ) { }
# and backticks. Quotes are dropped so that "main" is read as main.
while IFS= read -r part; do
  part=${part//\"/}; part=${part//\'/}
  [[ $part =~ $push_re ]] || continue
  check_push "${BASH_REMATCH[5]}"
done < <(printf '%s\n' "$cmd" | sed -E 's/[0-9]*[<>]+&?[[:space:]]*[^[:space:];&|(){}]*/ /g' | tr ';&|(){}`' '\n\n\n\n\n\n\n\n')
exit 0
