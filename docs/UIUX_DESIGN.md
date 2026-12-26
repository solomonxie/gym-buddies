# Interface: one screen matters, the rest is setup

Every screen is drawn in [`uiux/`](uiux/) — this file is the map, the flows, and
the rules that cross screens. Product reasoning is in [`DESIGN.md`](DESIGN.md).

Drawn against the `uiux` skill: `references/notation.md` for glyphs,
`references/text-figma.md` for the per-screen files, `references/mobile.md` for
gestures, in-place pickers, and the ⓘ rule.

## Screens & surfaces

| Surface | Kind | Drawing |
|---|---|---|
| **Session** (active workout) | full-screen cover | [`uiux/session.md`](uiux/session.md) |
| Train · New workout / templates · Workout detail · Add exercises | root, sheet, pushed pages | [`uiux/workouts.md`](uiux/workouts.md) |
| Exercises (♥ section) · Exercise detail · Editor | pushed from Train, pushed page, sheet | [`uiux/exercises.md`](uiux/exercises.md) |
| Gyms · Gym editor | pushed from Train, pushed page | [`uiux/gyms.md`](uiux/gyms.md) |
| Progress · Session log · Trend | pushed from Train, pushed pages | [`uiux/logs.md`](uiux/logs.md) |
| Settings · About | pushed from Train's bottom row, pushed page | [`uiux/settings.md`](uiux/settings.md) |
| Privacy | sheet: first launch, Settings row | [`uiux/privacy-welcome.html`](uiux/privacy-welcome.html) |
| Components | reused parts | [`uiux/components.md`](uiux/components.md) |

No tabs. Train is the one root: start a workout, glance at progress, and
reach Exercises, Gyms and Settings from cards and the Settings row at its foot — each is looked
up now and then, and five tabs read as five equal jobs.
Favourites is a section at the top of Exercises, not a tab —
the same rows repeated, so it lives in the same list and drawing.

Look: neutral system surfaces, cards with 20pt corners, one accent (ember
orange). Colour means "you can act on this"; everything else is grey.

## Screen map

```
      Launch
        │
        ▼
 ┌─────────┬───────────┬──────┬──────────┬──────────┐
 │  Train  │ Exercises │ Gyms │ Progress │ Settings │
 └─────────┴───────────┴──────┴──────────┴──────────┘
      │          │         │         │          │
      │          │         │         │          ├─▶ Units · Rest (in place)
      │          │         │         │          ├─▶ Export ─▶ [share] · Import ─▶ [picker]
      │          │         │         │          └─▶ About
      │          │         │         │
      │          │         │         ├─▶ Session log ─▶ Trend ─▶ Exercise detail
      │          │         │         └─▶ [share] CSV
      │          │         │
      │          │         └─▶ Gym editor ─▶ Workout detail
      │          │
      │          ├─▶ Exercise detail ─▶ Trend · Session log · Workout detail
      │          └─▶ New exercise (sheet)
      │
      ├─▶ New workout (sheet) ─▶ Template preview
      ├─▶ Workout detail ─┬─▶ Add exercises ─▶ New exercise (sheet)
      │                   ├─▶ Gyms (tick in place)
      │                   └─▶ Edit line (in place)
      │
      └─▶ ▶ Start / Resume ═════▶ ┏━━━━━━━━━━━━━┓
                                  ┃   SESSION   ┃
                                  ┗━━━━━━━━━━━━━┛
                                        │
                       ┌────────────────┼───────────────┐
                       ▼                ▼               ▼
                   ≡ Jump to     Keypad (sheet)   Finish ─▶ Summary

 [brackets] = OS-owned surface    ═══ = full-screen cover
```

## The flow that the app is for

End a set. It happens fifty times a workout and it is one tap — the same
button, whatever comes next:

```
   set in progress            tap [[ ✓ End set ]]        resting
 ┌──────────────────┐       ┌──────────────────┐     ┌──────────────────┐
 │ ●○○ Set 2 of 3   │       │   written to the │     │ ●●○ Set 3 of 3   │
 │ (−)   10    (+)  │  ──▶  │   log as-is, the │ ──▶ │ (−)   10    (+)  │
 │ (−)  50.0   (+)  │       │   plan untouched │     │ (−)  50.0   (+)  │
 │                  │       └──────────────────┘     │                  │
 │ [[ ✓ End set ]]  │                                │[[▶ Start set]]▒▒▒│
 └──────────────────┘                                └──────────────────┘
                                                      ↑ fill is the clock
```

**One button that never lies.** Resting, it says Start set — rest is its fill.
Once a set has begun, it says End set. A rep set begins on its own when rest
runs out (one tap a set); cutting rest short is Start, then End. A timed set
(plank, treadmill) always needs Start for its countdown.

Finishing an exercise, and finishing the workout:

```
  last set of exercise ──▶ rest starts ──▶ next exercise loaded
                                            with ITS targets
  last set of last one ──▶ Summary sheet ──▶ ( Discard )! [[ Save ]]
                                                  │
                                         "Discard this workout?"
                                          asked once more
```

## Cross-screen states

Drawn per screen; these are the rules behind them.

```
empty      no workouts     → "Build a workout" invitation, not a blank list
           no logs yet     → Progress says what will appear, → Train
           no favourites   → no Favourites section, doesn't scold
loading    none            → everything is a local SQLite read; a spinner
                             would be a lie
error      db unreadable   → one screen, "restore from a backup", never a
                             silent empty list
partial    exercise with   → weight controls hide entirely rather than
           no load            showing a disabled "0.0"
offline    always          → the word never appears; there is no network
```

## Copy rules

- **Numbers over words.** `3 × 10 · 50 lb` beats "3 sets of 10 reps at 50
  pounds" on a card read at arm's length.
- **Never congratulate.** No "Great job!", no confetti. The summary states what
  happened: sets, volume, duration, any personal record.
- Weights carry their unit every time they appear. A bare `50` in a log read six
  months later is worthless.
- A skipped exercise says **`skipped`**, never "failed" or "missed".
- Rest and elapsed share one format (`00:00:28`) so they read as a pair;
  finished durations drop to `42:18`.

Full strings live per screen, under each drawing's `Copy` table.

## Deviations from the `uiux` skill

- **60pt minimum tap target** for anything touched mid-set, against the usual
  44pt. The skill's figure assumes a dry finger and a steady hand; this app is
  used with neither. Everywhere outside the Session screen, 44pt stands.
- **No tabs, not the reference app's five.** Favourites was the library
  with a filter, so it became a section atop Exercises. Five tabs were too
  many to take in (user feedback, Sep 2026), so everything else became a
  card or button on Train that pushes its screen.
- Otherwise none. Two of its mobile rules are load-bearing and cited where used:
  the **in-place unfolding picker** for the workout line editor
  ([`uiux/workouts.md`](uiux/workouts.md)) and **explanations behind an ⓘ** in
  Settings ([`uiux/settings.md`](uiux/settings.md)).
