# Naming conventions

Conventions for file and folder names in this repository. A skill that creates a file names it by its own rule.

**Keep a name a tool requires exactly as the tool requires it**, such as `package.json`, `Dockerfile` or `.github/workflows/`.

**Name a path in snake_case when code imports it or reads it**: packages, modules, and the config, SQL, prompt and data files an app loads.

**Name every other file and folder in lowercase kebab-case**, such as `docs/conventions/`.

**Name a skill that keeps one doc file after that doc, with a verb first:** `update-<doc>` when it records items handed to it, such as `update-glossary`, and `write-<doc>` when it writes the whole doc from the code or the repository, such as `write-architecture` or `write-readme`.

**Keep the standard files uppercase**: `README.md`, `AGENTS.md`, `CLAUDE.md`, `ARCHITECTURE.md`, `GLOSSARY.md`, `PROJECT.md`, `UNDECIDED.md`, `SKILL.md`.
