# Better Muse Vid Gen

A skill that makes AI video generation in Muse feel directed, not random.

Instead of letting the model improvise, the AI must plan the whole video
first — full script, timing for every beat, and camera movement (運鏡)
for every shot — then generate, chain, merge, and check the result
before delivering.

## What it does

- **Whole script first** — exact dialogue (no NPC talk), timing per beat,
  camera movement per shot, shown for approval before generating
- **Character sheet** — no reference image? The AI asks first, then makes
  front / side / back views plus voice, outfit and character info
- **Pronunciation & voice consistency** — short lines, language + accent
  named, pronunciation guides, same voice for a character in every part
- **Longer than 10 seconds** — builds ~10s parts chained by
  image-to-video (last frame + text prompt) and merges them into one file
- **Continuity** — same character, same place, glasses stay on;
  unless the user wants changes (e.g. changing clothes), then it follows
  the user, not the rules
- **Captions only if asked** — never added by default
- **Loop ending** — asks the user when a loop is feasible, never assumes
- **Seedance-style natural look** — lighting + style anchors, slow
  continuous motion, micro-expressions, ambient sound
- **End check** — verifies the character is the same person and the
  place is correct before delivering; unclear anything = ask, don't guess

## Philosophy

User requests override every default. Rules are tools, not a cage —
apply them flexibly （靈活變通）.

## Author

**Realyoking**
- GitHub: https://github.com/Realyoking
- X: https://x.com/realyoking
- Web: https://realyoking.bond
