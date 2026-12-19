# Review instructions

Failure in this repo means a consumer's timeline renders the wrong thing, loses
an event, crashes, or the published package breaks its exports. That's always
Important.

- A claim about behavior needs a file and a line as evidence.
- If a bug is part of a pattern, say so, so every case gets fixed.
- When an exported type or prop changes, check the package exports, the
  `svelte-package` build and the demo; `publint` must stay clean.
- Check the horizontal and mobile layouts, keyboard/focus and a year with no
  events when the change touches the timeline UI.
- Skip `dist/`, `node_modules/` and the lockfile; don't repeat what CI checks.
- Style and naming are a Nit. Report five of those at most.
