# Contributing

For people and coding agents alike. `CLAUDE.md` imports this file; it also holds the architecture, the commands and the decisions.

## Before you start
- **A feature**: read `PRODUCT.md` first; "Lasting limits" lists what the project will not do. From outside, open an issue before writing code.
- **Anything visible**: read `DESIGN.md` first, once there is one, and use the vocabulary of `PRODUCT.md` in the interface and in the code.

## Branches
- Trunk-based: short branches from `main`, named `<type>/<topic>` with the types below, such as `feat/dark-mode`.
- Every change goes through a pull request, squashed into `main` once it is up to date and the CI has passed. Nobody pushes to `main`.
- To bring a branch up to date, merge `main` into it: the squash keeps the history linear, and nothing has to be forced.

## Commits
The title of the pull request becomes the commit on `main` and follows these rules. Its description stays on GitHub: when the commit needs a body or a trailer, write it when merging.

[Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/): `<type>(<scope>): <subject>`

| Type | For |
| --- | --- |
| `feat` | something new for the person using it |
| `fix` | a bug they could meet |
| `perf` | same behaviour, faster or lighter |
| `refactor` | same behaviour, other code |
| `test` | tests only |
| `docs` | documentation only |
| `build` | dependencies, build tools |
| `ci` | GitHub workflows |
| `chore` | the rest |

- **Scope**: none for now, the project is a single page.
- **Subject**: in English, imperative, lower case, no full stop, 72 characters at most for the whole line. It says what changes for the user or the reader, not which files moved.
- **Body**: optional, a line or two on why. Leave out what the diff or the README already says.
- **Trailers**: only `BREAKING CHANGE:` and issue references. Tools and agents do not sign, neither commits nor pull requests.
- **Breaking** (`!` after the type or scope, and a `BREAKING CHANGE:` line saying what to do): an address that changes, or a field of `/mileage.json` renamed or removed: the next build reads there what the last one published.
- **One pull request, one change**, which passes `npm run check` on its own. A refactoring that prepares a feature is its own pull request, before it.

## Pull requests
The description alone gives a good idea of the change and of its impact to somebody who has not followed the work, before they open the diff:

- **What changes, and why**: first for the person using it, then in the code. The choices worth discussing are pointed out.
- **Its impact**: what else it touches, such as other screens, saved data, addresses, speed or dependencies, and what stops working.
- **What is seen is shown**: a change to the look comes with screenshots, before and after, in each size and colour scheme it affects. What moves or reacts comes with a short video. Attach them on the page of the pull request, where GitHub hosts them; do not commit them.
- **What was checked, and what was not.**

Its length follows the change: one sentence is enough for a typo. Keep it true as the branch moves on, pictures included.

## Code
- **Everything is in English**: code, documents, commit messages.
- **Accessibility is part of the change**: keyboard, visible focus, a name for screen readers, "Reduce motion", and nothing told by colour alone.
- **Dependencies**: the latest versions of Node (`.nvmrc`, `engines`) and of every package. An exception goes in "Decisions" of `CLAUDE.md` with its reason and in `ignore` of `.github/dependabot.yml`, and is lifted as soon as possible. Dependabot proposes the updates, and the CI merges the minor ones once it has passed. Major versions and GitHub Actions wait for a review. `.nvmrc` and `engines` are not covered: change them by hand. Adding a dependency is a decision to note there too.
- **A known limit** is marked in the code with `shortcut:`, and when to lift it.
- **No secrets** in the code or the tests.

## Tests
- A fix starts with a test that fails without it.
- Unit tests sit next to the file (`name.test.ts`) and cover the logic.

## Before you merge
1. `npm run check` exits with 0.
2. A change to what is seen has been looked at: with the keyboard and by touch, in light and in dark, with "Reduce motion", on a computer and on a phone, Safari included.
3. Every document the change makes wrong is updated in the same pull request: `README.md`, `PRODUCT.md`, `DESIGN.md`, `CLAUDE.md`.
4. The description holds everything "Pull requests" asks for, as the change now stands.
