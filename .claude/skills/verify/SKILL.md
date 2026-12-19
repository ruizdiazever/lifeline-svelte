---
name: verify
description: Check a lifeline-svelte change by running the demo for real and showing the result. Use before calling any change done.
---

# Verify a lifeline-svelte change

There is no unit test suite. `scripts/check.sh` covers types and the package
build; a component change also needs the demo.

## Build and run the demo

```bash
pnpm install --frozen-lockfile
pnpm check
pnpm package
pnpm dev --host 127.0.0.1 --port 4321
```

Open `http://127.0.0.1:4321/` in a browser, exercise the changed timeline
surface (year markers, events, images, the horizontal rail and the mobile
layout), and take a screenshot to show what changed. Stop the dev server when
you are done; `dist/` is gitignored build output.

## Try the edges

Try one input or state that should not break: a year with no events, an empty
description, a long event text, or the narrow mobile width. Show the failure or
the correct fallback. A change to an exported type must also survive the
package build and `publint`.

## Done means

You showed the command, exit code and the relevant output, and a screenshot
path for a visual change. If a check is wrong or something blocks you, say what;
don't work around a failing check.
