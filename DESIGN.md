# DESIGN.md — `__PROJECT_NAME__`

> The aesthetic and experience covenant. Even CLIs have voice and feel — make them deliberate.

## One-line thesis

This product feels like ___ .

(Examples: "a darkroom developer's notebook" / "a precision tool you trust at 3am" / "a friendly co-pilot that never shouts".)

## Voice & POV

How does the product talk?

- **Tone:** <terse / wry / earnest / reverent / playful>
- **Person:** <first person? second? none?>
- **Vocabulary:** <preferred words and phrases — and forbidden ones>

Examples of on-voice messages:
- ✓ <a real example>
- ✗ <something it would never say>

## Output style

CLIs have aesthetics too:

- **Default verbosity:** <terse, with `--verbose` for more / loud, with `--quiet` to suppress>
- **Color usage:** <when, why, accessibility considerations>
- **Symbols:** <✓/✗/→/etc. — pick a small set, use consistently>
- **JSON output (`--json`):** <one object per command, schema documented in README>
- **Errors:** <how they look, what they include — exit code, message, suggested fix>

## Typography (when output is read on a terminal)

- **Width:** <wrap at 80? 100? respect $COLUMNS?>
- **Spacing:** <blank lines between sections? between items?>
- **Headers:** <bold? colored? prefixed?>

## Motion

For long-running operations:

- **Progress:** <spinner? bar? percent? log lines?>
- **Latency budget:** <how long before we show a spinner / message>
- **Cancellation:** <Ctrl+C behavior — clean exit code, partial state handling>

## Component vocabulary

The handful of primitives this CLI is built from. Pick 4–6 and use them everywhere:

- `<command>`: <when to use>
- `<flag>`: <when to use>
- `<subcommand>`: <when to use>

Explicitly not in the vocabulary:

- <thing we won't build, even if tempting>

## Reference shots

Paste screenshots or asciinema links of CLIs you admire. The aesthetic is faster shown than told.

- <link or image>
- <link or image>

## Anti-patterns

What this product never looks like:

- <anti-pattern 1 — concrete>
- <anti-pattern 2 — concrete>
