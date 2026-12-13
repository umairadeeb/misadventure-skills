# Social formats

Platforms change these numbers often. Each fact has a confidence mark. If a number matters and you have web access, check it.

## Canvas

One file per slide, used on both platforms: **2160x3840 (9:16, 4K)**, sRGB JPEG, quality 92, metadata stripped.

| Where | What happens to 2160x3840 | Confidence |
|---|---|---|
| TikTok photo post | Shown full 9:16 | High |
| Instagram Stories / Reels cover | Shown full 9:16 | High |
| Instagram feed carousel | Cropped to the centre at 4:5 (y 570 to 3270), then downscaled to 1080 wide | Med |
| Instagram profile grid | Centre crop (about 3:4) | Med |

Because the feed crops to the centre, all text must sit inside the IG 4:5 band so it survives the crop.

## Shared safe box (2160x3840 pixel coordinates)

Platform buttons and bars cover the edges. Text must sit inside this box:

```
x: 120 .. 1880   (left margin, TikTok right action rail ~280 px)
y: 570 .. 3100   (IG 4:5 crop top; TikTok caption/sound bar ~740 px at the bottom)
```

Exact UI sizes vary by device. Confidence: Med.

## Text size at 2160 wide

| Block | Point size | Max width |
|---|---|---|
| Line (the funny bit) | 130 to 170 | 1760 px (the full safe width) |
| Note (the description) | 70 to 90 | 1760 px |

- Gap between Line and Note: about 40 px.
- Keep the Line to 3 lines or fewer. If it wraps to 4, shorten the text; do not shrink it below 120.

## Caption limits

| | Limit | Confidence |
|---|---|---|
| Instagram caption | 2,200 characters | High |
| Instagram hashtags | Use 3 to 5. Instagram has been moving to a low cap; check the current limit. | Med |
| Clickable links in an IG caption | None, so say "link in bio" | High |
| TikTok photo post title | 90 characters | Med |
| TikTok description | 4,000 characters including hashtags | Med |

## Trends

Neither platform has a public trends API, so hashtags come from a web search on the day you post. Mark every tag with its source and a confidence level. Trending audio is added by hand in the app.
