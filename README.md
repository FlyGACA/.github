# .github

[![Starter kit](https://github.com/FlyGACA/.github/actions/workflows/starter-kit.yml/badge.svg)](https://github.com/FlyGACA/.github/actions/workflows/starter-kit.yml)
[![Content gate](https://github.com/FlyGACA/.github/actions/workflows/qoder-gate.yml/badge.svg)](https://github.com/FlyGACA/.github/actions/workflows/qoder-gate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Dependabot](https://img.shields.io/badge/Dependabot-enabled-brightgreen?logo=dependabot)](https://github.com/FlyGACA/.github/network/updates)

<div dir="rtl">

هذا المستودع يحمل الملف التعريفي العام لمنظمة FlyGACA على GitHub والملفات الافتراضية التي ترثها كل المستودعات التي لا تملك نسختها الخاصة: دليل المساهمة، قواعد السلوك، سياسة الأمان، قوالب القضايا وطلبات السحب، إضافة إلى قوالب سير العمل وحزمة البداية للمستودعات الجديدة ومسودة قواعد حماية الفرع الرئيسي.

</div>

FlyGACA organization profile and default community health files. Every repository in the organization that has no file of its own inherits the community health files from here, so a change in this repository changes the defaults everywhere.

## Quick start

- To change what visitors see on [github.com/FlyGACA](https://github.com/FlyGACA), edit `profile/README.md`.
- To start a new repository the FlyGACA way, copy `starter-kit/` as [its README](starter-kit/README.md) describes.
- To protect a repository's default branch, import `rulesets/default-branch.json` under that repository's Settings → Rules → Rulesets ([details](rulesets/README.md)).
- Pull requests here run the starter-kit self-test and the content gate; see `.github/workflows/`.

## What is here

| Path | What it is |
| --- | --- |
| `profile/README.md` | The organization profile shown on github.com/FlyGACA. |
| `directory/` | The public ecosystem directory, formerly the `FlyGACA-Family` repository: the [directory guide](directory/README.md), the [repository register](directory/REPOSITORIES.md), the GACAR and AIP crosswalk, the app falcon marks and the individuals funnel copy. |
| `ISSUE_TEMPLATE/`, `pull_request_template.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `SUPPORT.md` | Default community health files, inherited by every repository that has no file of its own. |
| `workflow-templates/` | Starter GitHub Actions workflows (Node, Python) offered when a repository adds a workflow. |
| `starter-kit/` | What a new repository starts from: `CLAUDE.md`, Claude Code settings, a git guard hook, content rules and a review workflow. [Details](starter-kit/README.md). |
| `rulesets/` | A draft branch ruleset for the default branch, not applied. [Details](rulesets/README.md). |
| `AGENTS.md`, `.qoder/` | The content policies for people and agents editing Markdown here, with the Qoder rules, prompts and scheduled-task definitions that go with them. |
| `scripts/` | The content gate (`gate.mjs`) and its configuration for this repository (`gate.config.json`), the README link check (`check-readmes.mjs`) and the repository hygiene gate (`repo-gate.mjs`, configured in `.qoder/gate.json`). |
| `test/` | Unit tests for the gate and for the workflow policy (pinned actions, least privilege). Run them with `node --test test/*.test.mjs`. |
| `.github/workflows/` | `starter-kit.yml` runs the kit's self-test; `qoder-gate.yml` runs the content gate. |
| `.github/dependabot.yml` | Keeps the workflow and template SHA pins fresh, weekly, grouped. |
| `CLAUDE.md` | The rules for working in this repository. |

## Contributing and security

One change per pull request, branched from `main` and named after the change; `main` is protected and every change arrives through a pull request. The [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) and [SUPPORT.md](SUPPORT.md) in this repository are the organization's defaults and apply here too.

Never open a public issue for a vulnerability: use this repository's **Security** tab or email i@flygaca.com, as described in [SECURITY.md](SECURITY.md).

## Licence

Released under the [MIT License](LICENSE).

FlyGACA is an independent educational project, not affiliated with, endorsed by, or operated by the General Authority of Civil Aviation (GACA) or the Government of Saudi Arabia. GACA ([gaca.gov.sa](https://gaca.gov.sa)) is always the authoritative source.

---

🇸🇦 صنع في المملكة العربية السعودية

Open documentation and community standards from a Saudi team, doing our small part for the knowledge-based economy that Vision 2030 describes.
