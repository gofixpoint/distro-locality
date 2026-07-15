# distro-locality

## What is Locality?

[Locality](https://docs.locality.dev) mounts remote apps — Notion, Google Docs, Gmail, Granola — as local Markdown folders. Remote pages become directories, page content becomes `page.md` files, and databases get a `_schema.yaml` schema. This lets humans and agents read, edit, and diff content as plain files instead of going through each app's API or web UI, then push changes back once reviewed.

## Setup 1: Connect via the amika web UI

1. Go to [app.amika.dev](https://app.amika.dev) and open **Integrations**.
2. Click **Connect** on Locality.
3. Authorize the Locality OAuth app when prompted. amika stores the resulting connection and uses it on your behalf — no local CLI setup required.

## Setup 2: Connect from inside a sandbox

If Locality isn't connected yet in a given sandbox:

1. Run the Locality setup command in the sandbox shell.
2. It walks you through the OAuth flow for the source you want (e.g. Notion), opening a browser to authorize access.
3. Once authorized, the sandbox mounts the workspace locally so it can be read, edited, and pushed back via `loc` commands (`loc pull`, `loc diff`, `loc push`, etc.).

> Note: Notion, Google Docs, Gmail, and Granola are supported connectors today. Linear is not yet supported.
