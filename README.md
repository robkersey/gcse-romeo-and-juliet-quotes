# gcse-romeo-and-juliet-quotes

A quiz skill for Claude and ChatGPT that helps a GCSE student learn key Romeo and
Juliet quotes by heart: the exact words, who says them, the technique and the effect.

## How it works

- Each quote climbs four levels: multiple choice, fill the gaps, typed recall, then
  a full answer covering wording, speaker, technique and effect.
- A session is about 10 questions. The weakest and overdue quotes come first.
- A quote is mastered after a full, unhinted answer on three different days. It then
  comes back for review after 7, 14 and 30 days.
- Neither Claude nor ChatGPT remembers scores between chats, so each session ends
  with a **progress code**. The student pastes it in at the start of the next one.

## Install in Claude

1. Download `dist/romeo-juliet-quote-quiz.zip`.
2. In Claude, open Settings, then Capabilities, then Skills, and upload the zip.
3. Start a chat and say "quiz me on my Romeo and Juliet quotes".

## Install in ChatGPT

1. Create a custom GPT (or a project).
2. Paste the contents of `dist/chatgpt-instructions.md` into the Instructions box.
3. Upload `dist/quotes.md` as a knowledge file.
4. Start a chat and say "quiz me".

## Using it

| Say | What happens |
| --- | --- |
| `new` | Starts from scratch |
| *(paste a progress code)* | Carries on from last time |
| `hint` | Gives a hint; that answer will not count toward mastery |
| `stop` | Ends early and prints the summary and progress code |
| `report` | Shows progress without a quiz |
| `parent report` | A plain-English paragraph for an adult |

## Adding quotes

Edit `skill/romeo-juliet-quote-quiz/quotes.md`, following the format at the top of
the file, then run `./build.sh` to regenerate everything in `dist/`. Never renumber
existing quote IDs: progress codes refer to them.

## Layout

- `skill/romeo-juliet-quote-quiz/SKILL.md`: the quiz rules (single source for both platforms)
- `skill/romeo-juliet-quote-quiz/quotes.md`: the quote bank and answer key
- `build.sh`: builds `dist/`
- `dist/`: ready-to-install packages

## Differences from the original revision sheet

The quote bank corrects the handout it was based on:

- "My bounty is as boundless as the sea" is spoken by Juliet and is a simile.
- "Away, you scullion!" is not in Romeo and Juliet. It is replaced with Tybalt's
  "What, drawn, and talk of peace? I hate the word".
- "O, she doth teach the torches to burn bright" is filed under Love, as hyperbole
  about Juliet's beauty.
- "A plague o' both your houses" (Mercutio) is added so Conflict / Violence has a quote.
