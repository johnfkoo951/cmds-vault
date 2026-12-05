# local-files

Source copies of machine-local agent config files. Dotfolders such as `.gemini/` do not travel with Obsidian Sync, so a second machine can receive the vault without them.

`setup-agent-links.sh` / `setup-agent-links.ps1` copy a file from here only when the target is missing. An existing file is never overwritten, so local edits stay.

| Source here | Copied to | What it does |
|-------------|-----------|--------------|
| `gemini-settings.json` | `.gemini/settings.json` | Makes Gemini CLI read `AGENTS.md` (by default it reads only `GEMINI.md`). |
