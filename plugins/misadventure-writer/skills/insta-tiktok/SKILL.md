---
name: insta-tiktok
description: Turns a published travel blog post and a shortlist of trip photos into a 9:16 image carousel for Instagram and TikTok, with short funny lines and place descriptions set on the empty parts of each photo, plus a caption and hashtags in the user's voice. Use when the user wants Instagram or TikTok slides, a carousel, story images, or social captions from a blog post and photos. Produces files only; never posts anything.
---

# Insta-TikTok slides

Input: shortlisted photos plus a blog post. Output: one 2160x3840 JPEG per photo with text on it, a contact sheet, and `captions.md`. The user posts by hand. This skill never posts, schedules, or uploads anything.

Helper: `scripts/slide.sh` (ImageMagick 7). Run it with no arguments to see its usage.
Platform facts and safe zones: `references/social-formats.md`. Read it before Step 5.

## Step 0: Load private settings

Read these, in this order, and stop if one is missing:

1. `~/.config/misadventure-writer/voice-profile.md`, the user's voice. If it is missing, offer the main misadventure-writer setup.
2. `~/.config/misadventure-writer/social-style.md`, the fonts, text rules, and output folder (default `~/Pictures/misadventure-writer/<post-slug>/`; never write slides under `~/.config`). If it is missing, copy `social-style.template.md` there and ask the user to fill in the fonts.
3. Example posts in `~/.config/misadventure-writer/examples/`, to calibrate the jokes.

Use only the font files listed in `social-style.md`. Check that each file exists with `ls`.

## Step 1: Get the post

- If the user gave a Ghost URL or slug, read that post.
- If not, search the Ghost posts by trip name or place (ghost-mcp `posts_browse`, read-only). If there is more than one match, ask which post. If there is no match, ask for the link. Do not write from raw notes without saying so.
- Never edit the post.

## Step 2: Get the photos

- Accept file paths, a folder, or Immich links or IDs. Immich is read-only: download only. Never edit, tag, move, or share anything in Immich.
- Copy each photo to `<out>/work/src/`. Never change the originals.
- Run `slide.sh info` on each photo and record its size and orientation after auto-orient.

## Step 3: Screen the photos (hard rule)

- Look at every photo. If a family member's face can be seen, or might be, drop the photo and tell the user which file was dropped and why.
- If you are unsure whether a person is family, ask. Do not guess.
- Strangers who are small in the background are fine.
- Text may mention family by role ("my son", "my wife"). Never use their names.

## Step 4: Write the text for each slide

**Audience:** a stranger scrolling past who has never read the post and never will. Each slide must make sense on its own, without the other slides. Test every slide: "Would a stranger get this slide alone?" If not, rewrite it or cut it.

### 4a. Describe each photo first

Before writing any text, write one line per photo: what it actually shows (subject, place, light, mood). Every slide's text must be about what is visible in its photo. Text that could sit on any photo is wrong.

### 4b. Mine the post

Take only two kinds of material from the post:

- **Info**: facts a viewer can use or would find interesting. What the place is, where it is, how deep, high, old or long. Best time to go, access, cost, a practical tip. Add well-established public facts where the post is thin, and list them under "to verify".
- **Funny**: moments from the post that are funny on their own once you give one line of context.

Skip everything else: inside jokes, lines that depend on earlier parts of the post, names, logistics only the group cares about (meeting points, who was late).

### 4c. Mix: about 70% info, 30% funny

Count the mix across the whole carousel. Use two slide types:

- **Info slide**: the Line is a fact about what the photo shows. The Note gives the place name and the practical detail. A light, wry touch in the Note is fine.
- **Funny slide**: use a funny moment only if its subject is visible in this photo (a joke about the walkway goes on a walkway photo). The slide carries its own setup:
  - the Line holds the setup and the punchline
  - the Note gives the context: where, and who ("Breitachklamm gorge, with ten kids in tow")

  Rewrite the moment for a stranger. Never paste a post sentence that relies on context. If no photo shows a joke's subject, drop the joke.

Roughly 7 info slides to 3 funny ones. Alternate them; don't clump the jokes together.

### 4d. Text rules

- **Line**: at most 12 words. **Note**: 4 to 16 words.
- Use the voice profile. Follow the main skill's anti-slop rules: no "hidden gem", no "breathtaking".
- Never invent a fact. Each claim comes from the post or goes under "to verify".
- Order:
  - Slide 1 is the hook: the strongest photo, plus a line that is informative and makes people curious ("A 150 m deep gorge you can walk through. With ten kids.").
  - Then follow the route or story order.
  - The last slide points to the full story ("Full story: link in bio").

## Step 5: Frame each photo to 2160x3840

- **Portrait** photo: `slide.sh frame IN <out>/work/base-NN.jpg cover [GRAVITY]`. Choose the gravity that keeps the subject.
- **Landscape** photo: use `blurfill`. It keeps the whole photo and gives calm blurred bands above and below it for text. Use `cover` only if the subject fits in the centre ~55% of the width. If you are unsure, use blurfill.
- Look at every base image before moving on.

## Step 6: Place the text on empty space only

1. Run `slide.sh zones <base>` to get the busy and bright score for each cell.
2. Look at the base image yourself. A candidate area must meet all of these:
   - It lies inside the shared safe box from `references/social-formats.md`.
   - Its cells have busy < 0.5, or up to 1.0 if the area is clearly uninteresting, such as plain sky, snow, water, fog, road, or a blurred band.
   - It does not cover any subject: a face, a person, an animal, a peak, a building, a boat, the horizon line, or the focal point.
3. Put the Line and the Note together in one area, the Line above the Note, both left-aligned unless centring suits the space. The text block must be at least 1200 px wide, and the Line must wrap to 3 lines or fewer. Narrow columns of 4 to 6 short lines are hard to read. If the only empty area is narrower than that, ask.
4. Choose the text colour from the area's brightness:
   - bright > 0.65: dark text `#1a1a1a`
   - otherwise: white `#ffffff`
5. Busy but unimportant areas need a band behind the text. Examples: rock walls in a gorge, or forest canopy. Use `slide.sh scrim` (a soft dark band) behind the text, and flag that slide at the preview checkpoint.
6. If no area qualifies, **stop and ask the user**. Show them the base image and offer these options:
   - move the crop
   - switch between blurfill and cover
   - use the Note only
   - put no text on this slide
7. Render the text with `slide.sh text` into `<out>/work/preview/NN-<place>.jpg`, never into `slides/` yet. Use the font sizes from `social-style.md`. If the script prints `WARN`, shrink the text or reflow it; never let it run outside the area.

## Step 7: Preview checkpoint (stop here)

1. Look at every preview at full size. Check five things:
   - the text is readable on a phone (imagine it at 1080 wide)
   - no subject is covered
   - nothing sits outside the safe box
   - the text is spelled right, including ø, æ, and å
   - a stranger would get the slide alone
2. Build a preview sheet: `slide.sh sheet <out>/work/preview-sheet.jpg <out>/work/preview/*.jpg`.
3. Open it for the user, with `open`.
4. Show the user a table with one row per slide: number, photo, type (info or funny), Line, Note, and why the text fits this photo. Put the info/funny count above the table.
5. **Wait for approval.** Apply the user's changes and re-render only the slides that changed. Repeat until they approve.

## Step 8: Export

- Copy the approved previews to `<out>/slides/`. Remove old files in `slides/` first, so stale slides from earlier runs never stay mixed in.
- Final files: 2160x3840, sRGB, quality 92, metadata stripped. Check them with `exiftool`: there must be no GPS data.
- Build the contact sheet: `slide.sh sheet <out>/contact-sheet.jpg <out>/slides/*.jpg`.

## Step 9: Write captions.md

Put these sections in `<out>/captions.md`:

- **Instagram caption**: a hook line, 2 to 4 short lines in the user's voice, and a call to read the post ("link in bio"). Follow the IG hashtag limit in `references/social-formats.md`.
- **TikTok**: a title of at most 90 characters, then the description and hashtags.
- **Hashtags**: search the web for the current trending tags in travel and for this place. Mix broad, niche, and location tags. Mark each tag with its source and a confidence level (High, Med, or Low). Never invent a trend.
- **Per-slide alt text**: one plain sentence for each slide.
- **To verify**: every outside fact and every guess.

## Step 10: Hand over

Open the output folder in Finder with `open "<out>"`. Then report:

- which photos were dropped, and why
- which font pair you used
- any slide where you asked the user or made a judgement call
- anything listed under "to verify"

Do not post anything.
