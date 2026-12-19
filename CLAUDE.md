# CLAUDE.md

The shared agent rules in `AGENTS.md` are imported here, so Claude Code loads them with this file:

@AGENTS.md

## What this is

The `FlyGACA/.github` repository: the organization profile (`profile/README.md`), the default community health files
every FlyGACA repository inherits (issue and pull request templates, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`,
`SECURITY.md`, `SUPPORT.md`), starter workflows (`workflow-templates/`), the new-repository starter kit
(`starter-kit/`) and a draft branch ruleset (`rulesets/`). It also holds the public ecosystem
directory in `directory/` (formerly the `FlyGACA-Family` repository): its README and `REPOSITORIES.md` are the
single repository register, and the content gate checks them for the disclaimer, register columns and bilingual parity.

## This repository is public

Everything here can be read by anyone. Never put in a secret, a key, a hostname or address of internal infrastructure,
a private repository's details, or anything about how a private service is configured. Write rules and templates so
they work for any FlyGACA repository, not one project.

## Commands

```bash
starter-kit/selftest.sh     # installer, hook, workflow and templates; needs bash, jq, node and python3 with PyYAML
node --test test/           # the gate's unit tests and the workflow-policy tests; run after changing scripts/, a workflow or a template
```

## Rules

- Work on a branch. Never push to or merge into `main`, and do not open a pull request unless the owner asks.
- A change to a default community file changes every repository that inherits it. Say so in the commit message.
- The Arabic spellings of FlyGACA's names in the profile were chosen by the owner. Do not "correct" them.
- Regulatory statements cite the exact GACAR part and section, and nothing is invented (see `CONTRIBUTING.md`).
- Do not change organization or repository settings (rulesets, branch protection, Actions, secrets). Draft the config
  as a file and let the owner apply it.
- When you change `starter-kit/files/`, `starter-kit/install.sh` or `workflow-templates/`, run `starter-kit/selftest.sh`.
  Keep `starter-kit/files/.claude/hooks/guard-git.sh` in step with the copy in any repository that has customised it.

## Git & GitHub workflow (all Wakers and agents)

Enforced by branch protection on main; a brief never overrides these rules.

1. **Branching:** never commit/push to `main`, never force-push. Every task: `git fetch origin` then branch from `origin/main` (not a local branch). Name: `<type>/<topic>-<YYYYMMDD>`, type in `fix|feat|docs|ci|eval|chore`. One task = one branch = one PR. Use `git worktree`; remove worktree and local branch after the PR is opened.

2. **Pull requests:** always Draft; only Adel marks ready and merges; agents never merge/approve/dismiss. Title `"<type>: <what changed>"`. Body sections in order: **What changed**; **Verified** (exact commands + results, no unverified claims); **Not verified / residual risk**; **Reviewer requested** (مدقق الأنظمة for any GACAR/SANS/AIP/regulatory wording, مختبر الجودة for UI/flow). Keep PRs small; split unrelated changes.

3. **Gates before PR:** `node scripts/gate.mjs` and `node --test test/*.test.mjs`; run `starter-kit/selftest.sh` when `starter-kit/`, `workflow-templates/` or `rulesets/` change; YAML parse for `.github/workflows` changes. *(Script names reflect this repo's tooling: there is no `package.json`, so Node built-ins and the repo's own gate are the checks.)*

4. **Red lines:** no secrets/tokens/keys anywhere (code, briefs, PR text, logs, memory, knowledge); never add repo secrets — report missing and stop. No production changes (deploys, Vercel/Cloudflare/HF settings, DNS, billing); if a fix is config-only, write exact steps and stop. No external communication from a repo task. Regulatory text: no new numbers without a cited GACAR/AIP source; uncertain items marked «يحتاج تحقق» and routed to مدقق الأنظمة.

5. **Ownership:** one primary writer per repo — **مهندس البرمجيات (Software Engineer)** writes the code; **مهندس العمليات (Operations Engineer)** owns `.github/`, infrastructure and deploy configuration; **مطوّر الواجهات (Frontend Developer)** owns the UI layer of the flygaca websites; **دعم شرّفونا (Sharrafona support)** delivers drafts only, in the Sharrafona repository, and does not write to other repositories. Writers/advisors/analysts deliver drafts under `docs/audits/` or `docs/drafts/` on their own branch and do not edit `src/`, `evals/` or `landing/` unless a brief explicitly assigns the file set. Reviewers comment on PRs, never push to the author's branch. Scheduled automations are report-only: no branches, commits or PRs.

6. **Reporting:** only verified facts with command, commit SHA and PR URL. If a finding contradicts an earlier report (e.g. already fixed on main), say so and name the commit. Max 3–5 agent sessions per repo at once; if the daemon/runner is saturated, wait, don't loop.
