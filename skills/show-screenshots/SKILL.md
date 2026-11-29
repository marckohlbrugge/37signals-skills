---
name: show-screenshots
description: >-
  Put screenshots of a visible change, before and after, in the pull request
  (and on the issue), so reviewers can see it without running the app. Use
  whenever work changes what users see (a redesign, a new screen, styling,
  layout, empty or loading states, UI copy), when opening or updating a PR for
  such work, or when someone asks to see what something looks like.
---

# Show screenshots

Reviewers often look at UI work from the PR alone, sometimes on a phone. Every change they can see gets screenshots in the PR description. You already take screenshots to check your own work; these are the same ones, cropped and posted.

## 1. Capture

- Real captures of the running app, never mock-ups. Use realistic data (seeds or a copy of production-like data), not "Lorem ipsum" and three rows.
- **Before and after** for any change to existing UI: capture the same screen, state and size on the base branch first (a second worktree avoids stashing), then on yours. A new screen only needs an after.
- Cover what the change is about: light and dark mode when the app has both, each state the change touches (empty, loading, signed in or out, the edge case that was fixed).
- Web: Playwright or whatever browser tool you have, at a phone width and a desktop width when the layout differs.
- iOS: a simulator of your own so parallel sessions don't fight over one (`xcrun simctl create pr-shots "iPhone 17 Pro"`, boot, install, `simctl ui <udid> appearance dark`, `simctl launch <udid> <bundle-id> <args>`, `simctl io <udid> screenshot <file>`), deleted afterwards. Launch arguments that open the screen directly save a lot of tapping. In zsh, `$ARGS` holding several words is passed as one argument; write them out.
- Look at every image yourself before posting it.

## 2. Prepare

Crop to the part that changed, with a little context, and scale to about 640px wide. Crop before and after to the same box so they line up. Use ImageMagick (`sips --cropOffset` is unreliable):

```bash
magick full.png -crop <w>x<h>+<x>+<y> +repage -resize 640x -strip out.png
```

To join several into one image (handy for issue trackers and chat):

```bash
magick a.png b.png c.png -background white -splice 24x0 +append -chop 24x0 -resize 1600x -strip strip.png
```

## 3. In the pull request

Agents can't reliably upload images to a PR description from the command line, so the images ride along on the PR branch and leave again before merge:

```bash
mkdir -p pr-assets && cp <images> pr-assets/
git add pr-assets && git commit -m "Screenshots for PR"
SHA=$(git rev-parse HEAD)
git rm -rq pr-assets && git commit -m "Remove PR screenshots"
git push
```

Embed them in the PR description as a table with a short caption per column, using the screenshot commit's SHA:

```markdown
| Before | After |
|---|---|
| <img src="https://github.com/<owner>/<repo>/blob/<SHA>/pr-assets/before.png?raw=true" width="300"> | <img src="https://github.com/<owner>/<repo>/blob/<SHA>/pr-assets/after.png?raw=true" width="300"> |
```

For light and dark, use one row each: `| Light | before | after |`.

- The PR's ref keeps the commit, so the links keep working after merge. With squash merges the images never reach `main`; with merge commits they stay in history but not in the tree.
- A rebase or force-push changes the SHA: update the links. Check an image exists with `gh api "repos/<owner>/<repo>/contents/pr-assets/after.png?ref=<SHA>" --jq .size`.
- Images in a public repo are public. Crop out personal data.

## 4. On the issue (optional)

If the work is tracked in an issue tracker, post one comment with the joined image, a one-line caption saying what each panel shows, and the PR link. For Linear's MCP, upload in two steps within 60 seconds: `prepare_file_upload` (filename, `image/png`, exact byte size from `stat -f %z`), then `curl -X PUT --data-binary @strip.png` to the returned URL with every returned header, then `save_comment` with the returned markdown.

When the change is iterated after review, post new screenshots rather than editing old ones, so the history shows what changed.

## Never

- Leave `pr-assets/` in the final diff (`git diff origin/main --stat` before asking for review).
- Post a screenshot you haven't looked at.
- Show only the after for a change to existing UI.
