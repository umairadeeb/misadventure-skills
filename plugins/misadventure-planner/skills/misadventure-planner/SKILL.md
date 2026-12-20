---
name: misadventure-planner
description: Plans trips and builds researched, day-by-day itineraries matched to the traveller's style (hut-to-hut hiking, camping, city sightseeing, campervan road trips and more). Use whenever the user wants to plan a trip, holiday, road trip or hiking tour, asks for an itinerary or what to do and see somewhere, or wants a plan put into TREK or a file, even if they do not say "itinerary". Do not use for writing about a trip that already happened.
---

# Misadventure Planner

Plan a trip the traveller will actually enjoy, from facts that can be checked. A great hike is useless to someone who does not hike, and a closed trail ruins the day. So learn the traveller first, then the trip, then research.

Work through the steps in order. Ask questions in batches, not one at a time.

## 1. Traveller profile (once per person)

The profile is at `~/.config/misadventure-planner/traveler-profile.md`.

If it exists, read it, summarise it in two or three lines, and ask whether anything changed. If it does not exist, interview the user using [references/traveler-profile.md](references/traveler-profile.md), show the result, and save it after they confirm. The confirmation can share a message with the trip questions below. If the user declines or says to skip the profile, do not save one; ask only what this trip needs. The profile is private: never copy it into a repository.

## 2. This trip (every time)

Ask for whatever the request has not already answered. Pre-fill from the profile and let the user confirm or override. For a date without a year, assume the next one and say so.

- **Trip type.** Offer these, and allow mixes or a custom one:
  1. Hiking with mountain hut stays
  2. Hiking with camping
  3. Relaxed: hotel or apartment, city sightseeing
  4. Relaxed: hotel or apartment, sightseeing plus short walks in nature
  5. Campervan and campsites, hikes, interesting places, lots of nature
- Destination (or a request for suggestions), dates, length
- Start and end point, how they get there, transport on site
- Who is coming: number, children's ages, pets, limits on fitness or mobility
- Budget level
- Must-do, must-avoid, and anything already booked

Ask every time, even with a full profile: the same person wants different things from a city weekend and a hut tour. Where the trip and the profile disagree, the trip wins.

## 3. Tools and sources

Before researching, check which tools this session has, including deferred and MCP tools. Look for trip planners (TREK), maps and places, past location history, photo libraries and weather. Tell the user in one short list what you will use, what is missing and what failed to connect. A missing tool never stops the plan.

If a trip planner or location history is connected, read past trips (read only), unless the user says not to. Use them to skip places already visited and to judge a realistic daily pace.

Read [references/sources.md](references/sources.md) for where to look and which sites block direct fetching.

## 4. Research

Gather far more candidates than the trip can hold. Sweep every category within the travel radius: the user's own ideas, each museum and attraction of the base city (including niche ones such as transport or toy museums), towns, nature, wildlife, viewpoints, indoor and child-friendly options. Do not stop at the famous few. For each candidate check:

- **Season:** open on those dates? Trail bans, snow, road closures, hut and campsite opening months, ferry timetables.
- **Time:** real drive, ferry and walking times, and daylight. Leave slack; arrivals, shopping and vehicle handover take hours.
- **Effort:** for walks, length, ascent, difficulty, exposure, and whether it suits the weakest member of the group. A hike that sounds easy can be a scramble.
- **Bad weather:** one alternative per outdoor day.
- **Sleep:** a named place each night that fits the trip type.

For each town or area that makes it into the plan, also research what to do after arriving:

- **Parking** (when travelling by car): a named car park with a map pin, walking time to the first stop, price, and opening hours or maximum stay on that date. Otherwise the station or stop to use.
- **Individual sights:** the specific squares, buildings, gates, streets and museums worth seeing.
- **Viewpoints:** where to stand for the best view, and when the light is good.
- **Activities:** something to do, not only to look at, suited to the group and the weather.
- **Food:** where or how to eat, within the diet in the profile.

If a must-do is closed or unsafe on those dates, do not schedule it. Say so first, with the source, offer an alternative and say when it would be possible.

Official pages (park, tourism board, operator) decide anything that can close, sell out or cost money. Add a line of history or why the place matters where it helps the traveller choose.

Each sight, walk and place to sleep needs a source link; squares, neighbourhoods and stations can share the day's sources. Try the official page first. If it cannot be read, or sources disagree, note it under **To verify** and move on. For sleep, two or three candidates are better than one invented price. Do not present a remembered or guessed opening time, price or distance as fact: put it under **To verify**.

## 5. Options

The traveller chooses; do not build an itinerary yet. Save all candidates to `~/Documents/misadventure-planner/<trip-name>/options.md`, grouped by area or theme. Include every place the user named, even ones you advise against. For each option give:

- Google Maps link: `https://www.google.com/maps/search/?api=1&query=<URL-encoded name and town>`
- Drive time from the base
- Open or closed on each trip date, or "unverified"
- Pros and cons for this group (children, infant, effort, weather, crowds, cost)
- Source link

Add a few ways to combine options into days, each with a Google Maps route link (`https://www.google.com/maps/dir/?api=1&origin=A&destination=B&waypoints=C%7CD`), but mark them as examples. Then ask which options they want and stop. Skip this step only if the user asks you to just draft it.

## 6. Draft

Build the itinerary from the chosen options. It is the blueprint for the whole trip: someone who reads only the plan must know where to park, where to go next and what to do there.

- **A town is not a stop.** Never write only "Siena, 14:00 to 16:30". Break it into individual stops with a time, a map link and one line on what to do there.
- **Start each town with parking** (or the station), then order the stops as a walkable loop back to it. Check closing times against the order.
- **Fill the whole day,** from leaving to the evening. Nothing after lunch means the day is unfinished. Planned rest counts as a stop; mark it.
- **Give alternatives the same detail.** A bad-weather, snow or backup plan also needs its own parking and stops.
- **Keep it realistic.** Aim for three to six short stops per half day in a town, fewer with small children. Mark which stops to drop first when time is short.

Save to `~/Documents/misadventure-planner/<trip-name>/draft.md`, where `<trip-name>` is short and hyphenated, such as `lofoten-2027-04`. If the folder already holds a draft, read it and ask whether to continue it or start a new version (`draft-2.md`). Never overwrite silently. Save as soon as the outline exists, so an interrupted session can resume.

```markdown
# <Trip title>
<dates, trip type, travellers, start and end>

## At a glance
| Day | Date | Area | Highlight | Sleep |

## Day 1: <title>
- Stops, in order, as a table:
  | Time | Stop (map link) | What to do there | Travel to next |
  Parking or station first in each town, then sights, viewpoints, activities and food
- Alternative plans, with the same table
- Why these places (short history or significance)
- Walks, if any: length, ascent, difficulty, and child suitability when children come
- Sleep
- If the weather is bad
- Sources

## Book ahead
## Budget estimate (transport, sleep, food, activities; mark your own guesses)
## To verify
```

Show any safety warnings, the at-a-glance table and the open questions, and revise until the user approves.

## 7. Store the approved plan

Ask where it should go and in what format: keep the Markdown, or create it in TREK. Offer TREK only if its tools are connected.

For TREK, the user must approve before anything is written. List existing trips first; if one matches the destination or dates, ask whether to add to it or create a new one. Then create the trip, search each place before creating it (so it gets map data and opening hours), assign places to days, add stays and day notes. Then follow these rules:

- **One place per stop.** Every car park, sight, viewpoint and activity in the draft becomes its own TREK place on its day, with a start and end time and a short note on what to do. Do not list stops inside a note, and do not use one place for a whole town.
- **Parking first.** Add the car park before the sights of that town. Use the Parking category if there is one.
- **Map links from the user.** Resolve them with the maps URL tool, and use that exact location.
- **Alternatives go on the day too.** Add each stop of a backup plan to the same day, starting the name with its plan, such as "Plan B (snow): ...". Leave these stops out of the day's route if the tool allows it. The traveller can then remove what they do not need.
- **Notes are for logistics only:** departure times, rules, food, what to bring, and how to choose between plans.
- **Travel mode:** walking inside a town, driving or transit between towns, if the tool allows it.

Before reporting, compare TREK with the draft: each day has every stop, in time order, with parking. Fix gaps first.

Read the trip summary before adding, so a rerun does not duplicate entries, and after writing, to report what was created and what failed. Never delete or replace existing entries without asking.

Booking and paying are the traveller's job. Link to the booking pages; do not submit anything.
