# Rhizome AI plugin for Claude

The plugin is in [`rhizome-ai/`](rhizome-ai/): the Rhizome AI connector and eight biotech skills. [Its README](rhizome-ai/README.md) covers what it does and how to set it up.

The plugin sits in its own folder so that the Claude plugin directory, which reads only that folder, never sees this repository's CI files.

## Checking a skill

CI (`.github/workflows/check-skills.yml`) checks every skill's name, description length, the Rhizome tools it names, and wording the plugin directories reject, on every pull request.

## License

MIT
