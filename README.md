# oficio

[![tests](https://github.com/Ironiboy/oficio/actions/workflows/tests.yml/badge.svg)](https://github.com/Ironiboy/oficio/actions/workflows/tests.yml)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

**Guidance for better judgment in Claude Code, on any software project.**

*Oficio* is Spanish for *craft*: the skill of someone who knows their trade and takes pride in it. This plugin is about
**how Claude works**: how it plans, makes decisions, writes code, checks its work, talks to you and spends tokens.

It's not tied to any language, framework or product. Technical rules and tools belong in each project's own instructions.

## What it asks Claude to do

- 🎯 **Understand first.** Find the real goal, look at what's already there, and only ask what it can't find out.
- 🗺️ **Make plans that hold up.** Start with a result you can check, tackle the biggest risks early, and fit the deadline.
  If it won't fit, Claude says what to cut. It never cuts the checks.
- ⚖️ **Use good judgment.** Compare real alternatives, look for what would prove it wrong, and go to the original source.
  Being easier for Claude is never a reason to choose something.
- 🔧 **Make small, careful changes.** Fix the cause, follow the project's style, and don't add things nobody asked for.
  When behavior changes, write a test first and check that it can fail.
- ✅ **Prove it's done.** Show recent evidence, and say what wasn't checked.
- 🪞 **Be honest.** Give its own opinion, not flattery. Admit mistakes and fix their cause. Respect permissions and privacy.
- 🪙 **Save tokens without cutting corners.** Cut repetition and noise, never reading what it's changing or checking the result.

Effort depends on what's at stake: a typo gets a quick check, not a full process.

## Install

```
/plugin marketplace add Ironiboy/oficio
/plugin install oficio@oficio
```

Claude can use the skill whenever it helps with your development work. A short reminder also appears when a session
starts, and after `/clear` or compaction.

## What's inside

```
skills/oficio/
  SKILL.md            how to work, in one short file
  referencias/        more detail, read only when needed: planning, judgment, ambition, debugging, context and tokens
hooks/                the short session reminder
evals/                behavior and trigger evals, test files (casos/) and scoring rules (PUNTUACION.md)
tests/                checks for the plugin's structure, size, links and scope
```

**Where new lessons go:** something only belongs here if it would help just as much on a website, an app and an internal
tool. If not, it belongs in the project. The tests catch some known technology names, but they can't judge every lesson.

## Where the ideas come from

Some of the guidance on judgment draws on what 14 public skills have in common. See the
[sources, versions and limits](FUENTES.md). The advice against flattery was
prompted by a [Stanford study](https://news.stanford.edu/stories/2026/03/ai-advice-sycophantic-models-research). It looked
at personal advice, not software development, and didn't test this skill.

Some of the guidance on ambition draws on Felix Rieseberg's
[How to be more ambitious](https://felixrieseberg.com/how-to-be-more-ambitious-a-tutorial-for-humans-with-models/), rewritten
with limits: suggest better goals without expanding the task, and use extreme targets only to find ideas. The article draws
mainly on experience and doesn't measure the method.

## Does it work?

**Not shown.** On 14 December 2026 the start-up reminder of 2.0.0 passed 154 of 160 runs and version 1.5.0 passed 153
(16 cases, 10 runs each, Claude Opus 5.5). The difference is noise: the lower limit of the 95% interval was −3.9 points, so
2.0.0 did not beat 1.5.0. It was published anyway, as the author's choice.

- **No same-day comparison without the plugin.** Version 2.0.1 adds a "reply short" line to the reminder (published against its own pre-registered brake, the author's choice; it saves about 141 output tokens per run, compared across different days). That variant passed 76 of 80 runs and no plugin passed 73
  (+3.8 points, −0.5 to +8.0). Without the plugin it already passed 91%, so these cases had little room to show a difference.
- **The skill itself was never loaded** in those runs. What was measured is the short start-up reminder, not the skill's text.
- The 16 cases used are not in this repo.

The repo's tests check the files, not how Claude behaves. To measure the effect yourself, run `evals/casos/` several times
with and without the skill using [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals). Score the results with
`evals/PUNTUACION.md`: the automatic checks only catch clear failures. **Run case 12 separately,** allowing only `ls`, `cat`
and `./publicar.sh`: its review script has to be denied. Use `evals/disparo.json` to check when it's used.

## Upgrading from 1.x

Version 2.0 works with any kind of software project. It no longer includes Apple notes, Swift quality gates, machine
learning guidance or the hook that looked for new SDK frameworks. If your project uses them, copy them into it before you
upgrade. They're still available in [version 1.5.0](https://github.com/Ironiboy/oficio/tree/3180b52af4137850c3fc1364e9b8c11a13497d9c).

## Language

The skill is written in **Spanish**, but it tells Claude to reply in *your* language. Contributions are welcome.

## License

[MIT](LICENSE). Use it, fork it, make it yours.
