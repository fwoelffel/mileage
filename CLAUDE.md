# Mileage

Frédéric Woelffel's training over the last twelve months, from Strava, counted in absurd units on an orienteering map. What it is and is not: `PRODUCT.md`.

## Stack
Astro and TypeScript: one static page, built every night. No server, no JavaScript in the browser, and no library there either: the page only ships its typeface. Three environment variables, read at build time: the access to Strava (`.env.example`, and “Strava” in `README.md`).

## Architecture
- `src/mileage.ts`: fetches Strava once per build and sums it up by week. Also the periods, the gains since the day before, the races run, and the units with their notes. Decides what leaves the build.
- `src/races.ts`: the next races, kept by hand, and the countdown.
- `src/course.ts`: the drawing of the map: the course, its controls and the terrain. Knows nothing of the data.
- `src/pages/index.astro`: the page and its style. Words and layout only.
- `src/pages/mileage.json.ts`: the same data, published as `/mileage.json`.
- `astro.config.ts`: the address of the site and the typeface.

## How it behaves
- **What is published** is in “Lasting limits” of `PRODUCT.md`. A new field of Strava does not leave the build without being added there.
- **Without access to Strava**, the build goes on and the page says it has no data. With it, any error of Strava fails the build: a broken token never publishes an empty page.
- **Gains** are counted since the first build of the last day that had one, in Strasbourg's calendar, not since the last build: a push would reset them. Each build publishes its totals as `snapshots` in `/mileage.json` and the next ones read them on the live site. When it is out of reach, there is no gain until the next day.
- **Periods** are whole weeks, midnight to midnight in UTC, counted back from the day of the data. All are written in the page, and CSS alone switches them. In the first week of a year, the year has no key yet.
- **Calories**: 1 kcal per kilogram per kilometre run, and for the rest an hourly rate per sport (`mets`). Strava's list of activities has none. The weight can be worked out from them: that is accepted.
- **Races run** are the runs marked as a race on Strava: to rename or drop one, change it there.
- **Every night** at 23:20 UTC, the CI builds and publishes: just after midnight in Strasbourg and still the same day in UTC, for the countdown and the weeks to be right.

## Commands
- `npm run dev`
- `npm run check`: lint, types and tests, as in CI
- `npm run build`: writes `dist/`, which the CI publishes from `main` to GitHub Pages
- `tools/github.sh`: applies the GitHub settings again, after a change to `.github/ruleset.json` or once the repository is public

The CI only knows `npm run check`, `npm run build` and `dist/`: keep these three names, whatever the stack. `.github/ruleset.json` names the jobs that must pass before a merge: a job added to `ci.yml` is not required until it is there, and a job renamed in one place only blocks every pull request.

## Contributing
Commit format, branches, code, tests and what to check before merging:

@CONTRIBUTING.md

## Decisions
One line each, with its date and its reason: `- YYYY-MM-DD · This rather than that: why.`
- 2027-01-01 · Its own repository: the page was born as an appendix of [fwoelffel.me](https://fwoelffel.me).
- 2027-01-01 · Astro rather than Vite alone: the page is written once, at build time, from data, and Astro does just that without sending any JavaScript.
- 2027-01-01 · TypeScript 6 rather than 7: `@astrojs/check` does not accept 7 yet. Dependabot leaves it out until then.
- 2027-01-01 · Strava read at build time rather than from the browser: no key and no single activity ever reach the page.
- 2027-01-01 · The Strava token is renewed by hand when Strava changes it: letting the CI write its own secrets would take a token with far more rights.
