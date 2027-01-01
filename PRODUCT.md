# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Friends, family and the curious, who come from fwoelffel.me, from Strava or from a link they were sent.

## Product Purpose

Show Frédéric's training over the last twelve months, counted in units that make more sense than kilometres: bananas, Strasbourg Cathedrals, pints of Météor Pils, Lord of the Rings marathons and seconds of a Mexican wave.

**Success:** they go on to Strava and follow him there.

## Positioning

The numbers are real, the units are absurd, and the page is an orienteering map: a hand-drawn course leads from one total to the next. The competition has not been studied: no comparison may be claimed.

## Operating Context

- A short visit, on a phone as much as on a computer.
- The data is a day old at most: the site is built again every night.

## Capabilities and Constraints

**What it does**
- Counts five totals in five units, over 30, 60 or 90 days, twelve months, or the year so far, and says what each one gained since the day before.
- Counts down to the next races, the main one first.
- Shows the races run on a control card, each with its time.
- Publishes the same data as `/mileage.json`.

**Lasting limits**
- Only weekly totals, what they gained in a day, and the races run are published: no route, no GPS point, no start time, no other single activity, and never who gave a kudos. The day's gain is often one activity's: it is the one exception.
- Of a race ahead, only its name, date, distance and kind: never the goal time, the start time or the start point.
- One athlete. It is a page about somebody, not a service.
- No account, no tracking, no request to anybody else from the browser.

**Current state, not final**
- The races ahead are kept by hand: Garmin Connect has no API that serves them.
- Calories are estimated from the weight on Strava, and the page says so.
- A link to the site shows no picture when it is shared.
- English only.

**Vocabulary**
- **Course**: the line across the map, drawn by hand, never a real trace. **Control**: a stop on it, which holds a total. **Finish**: where it ends, with the date of the data.
- **Period**: the weeks the totals cover. **Gain**: what a total received since the day before.
- **Unit**: what a total is counted in. **Measure**: the same total in kilometres, metres, kilocalories or hours.
- **Next races** and **races run**. **Main race**: the one that leads the countdown. **Control card**: where the races run are **punched**.

## Brand Commitments

- **Name:** "Mileage".
- **Voice:** first person, deadpan, in a few words. The joke is in the units, and the legend explains each of them seriously.
- "Powered by Strava" and the link to the Strava profile stay on the page.

## Evidence on Hand

No testimonial, usage figure or outside signal: do not make any up. The values of the units are sourced in the legend.

## Product Principles

1. **Discretion first.** What would tell where, when or with whom he trains stays out, even for a better joke.
2. **True numbers, absurd units.** An estimate says it is one.

## Accessibility & Inclusion

- Everything can be done with the keyboard, with a focus that is always visible.
- Nothing is told by colour alone.
- "Reduce motion" is respected, and zooming the page is never blocked.
- The page works without JavaScript.
