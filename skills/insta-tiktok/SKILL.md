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
2. `~/.config/misadventure-writer/social-style.md`, the fonts, text rules, and output folder. If it is missing, copy `social-style.template.md` there and ask the user to fill in the fonts.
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

Every slide gets two text blocks:

- **Line**: the funny bit, at most 12 words. Take it from what the post says about this place or moment. Cut it down; never add a new fact. If the post has nothing funny about this place, use a plain wry line that is true, or ask the user.
- **Note**: a small description, 4 to 14 words. Name the place, plus one fact or detail from the post or from well-established public knowledge.

Rules for the text:

- Use the voice profile. Follow the main skill's anti-slop rules: no "hidden gem", no "breathtaking".
- Every claim must trace back to the post. Mark any outside fact in `captions.md` under "to verify".
- Order the slides by the story in the post, not by file name. Make slide 1 the hook: the strongest photo plus the strongest line.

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
3. Put the Line and the Note together in one area, the Line above the Note, both left-aligned unless centring suits the space.
4. Choose the text colour from the area's brightness:
   - bright > 0.65: dark text `#1a1a1a`
   - otherwise: white `#ffffff`
5. If no area qualifies, **stop and ask the user**. Show them the base image and offer these options:
   - move the crop
   - switch between blurfill and cover
   - use the Note only
   - put no text on this slide
6. Render the text with `slide.sh text`. Use the font sizes from `social-style.md`. If the script prints `WARN`, shrink the text or reflow it; never let it run outside the area.

## Step 7: Check, then export

- Look at every final slide at full size. Check four things:
  - the text is readable on a phone (imagine it at 1080 wide)
  - no subject is covered
  - nothing sits outside the safe box
  - the text is spelled right, including ø, æ, and å
- Final files go to `<out>/slides/NN-<place>.jpg`, 2160x3840, sRGB, quality 92, with metadata stripped. Check them with `exiftool`: there must be no GPS data.
- Build the contact sheet: `slide.sh sheet <out>/contact-sheet.jpg <out>/slides/*.jpg`.

## Step 8: Write captions.md

Put these sections in `<out>/captions.md`:

- **Instagram caption**: a hook line, 2 to 4 short lines in the user's voice, and a call to read the post ("link in bio"). Follow the IG hashtag limit in `references/social-formats.md`.
- **TikTok**: a title of at most 90 characters, then the description and hashtags.
- **Hashtags**: search the web for the current trending tags in travel and for this place. Mix broad, niche, and location tags. Mark each tag with its source and a confidence level (High, Med, or Low). Never invent a trend.
- **Per-slide alt text**: one plain sentence for each slide.
- **To verify**: every outside fact and every guess.

## Step 9: Hand over

Open the output folder in Finder with `open "<out>"`. Then report:

- which photos were dropped, and why
- which font pair you used
- any slide where you asked the user or made a judgement call
- anything listed under "to verify"

Do not post anything.
