# Mileage

My training over the last twelve months, in units that make more sense: bananas laid end to end, Strasbourg Cathedrals climbed, pints of Météor Pils burnt, Lord of the Rings marathons and seconds of a Mexican wave.

The numbers are real and come from Strava. The page is an orienteering map, drawn by code, with the countdown to my next races and the card of those I have run.

Only weekly totals and race results are published: no route, no start time, no other single activity.

## Develop
You need the version of Node given in `.nvmrc`.

```bash
npm ci
npm run dev
```

Open the address it prints. Without access to Strava, the page says it has no data.

```bash
npm run check
```

checks the code. How it is built is in [CLAUDE.md](CLAUDE.md), what it is and is not in [PRODUCT.md](PRODUCT.md), and the rules for commits, code and tests in [CONTRIBUTING.md](CONTRIBUTING.md).

## Strava
1. Create an API application at <https://www.strava.com/settings/api>, with `localhost` as its authorization callback domain. Your Strava profile needs a weight: calories are estimated from it.
2. Open this address with your client id, approve, and copy the `code` from the address you land on. That page does not load, as expected.
   `https://www.strava.com/oauth/authorize?client_id=YOUR_ID&response_type=code&redirect_uri=http://localhost&approval_prompt=force&scope=activity:read_all,profile:read_all`
3. Exchange it for a refresh token, the `refresh_token` of the answer:

   ```bash
   curl -X POST https://www.strava.com/oauth/token -d client_id=YOUR_ID -d client_secret=YOUR_SECRET -d code=THE_CODE -d grant_type=authorization_code
   ```

4. Copy `.env.example` to `.env` and fill it in, then give the same three values to the CI:

   ```bash
   gh secret set -f .env
   ```

### Renewing the refresh token
When a build says `Strava issued a new refresh token`, or fails on `/oauth/token`, do steps 2 to 4 again, then run the `ci` workflow. The site keeps its last version in the meantime.

## Updating the races
The next races are in [`src/races.ts`](src/races.ts), in any order, copied by hand from [Garmin Connect](https://connect.garmin.com/app/event-dashboard):

```ts
{ name: 'Les Foulées du Schiebenberg', date: '2027-04-24', distance: 20_000 },
```

- `distance` is in metres. `trail: true` marks a trail race.
- `main: true` marks the main race of the season, which leads the countdown. Keep one at a time.
- Nothing else: never the goal time, the start time or the start point.

A past race drops out by itself. It moves to the card of the races run if its activity is marked as a race on Strava, which also gives its name and its time.

## License
[MIT](LICENSE)
