# LimitedBox Widget Demo — MiniGram Stories Bar

**One-line description:** `LimitedBox` gives a child a maximum width/height to size
itself against, but *only* when the parent hands it unbounded constraints
(e.g. inside a scrolling `ListView`) — otherwise it's ignored entirely.

## Real-world use case

A horizontal "stories" row (Instagram/WhatsApp-style) is built with a
horizontally-scrolling `ListView`. Along the scroll axis, `ListView` gives its
children **unbounded** width. A plain circle avatar or icon card has no
intrinsic size, so it doesn't know how big to be in that context. Wrapping it
in `LimitedBox` gives it a sensible fallback size, fixing the layout.

## How to run

```bash
flutter pub get
flutter run
```

## The three properties demonstrated

| Property    | Default (in this app) | What it changes on screen |
|-------------|------------------------|----------------------------|
| `maxWidth`  | 100                     | Caps how wide the avatar/card can grow inside the unbounded ListView row. |
| `maxHeight` | 100                     | Caps how tall the avatar/card can grow — visible as the story row height changes. |
| `child`     | `CircleAvatar`          | Swaps the content being sized — shows LimitedBox works the same regardless of what's inside it. |

Use the sliders and switch in the app to change each property live and see
the effect immediately.

## Screenshot

![App screnshoot](image.png)

## Presentation date


Presented on: [July 8,2026]

## Credits

Built from scratch for the Flutter widget presentation assignment. No
external tutorial code was used. 
