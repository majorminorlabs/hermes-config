# Hermes Config

A portable version of the [Hermes Agent](https://github.com/NousResearch/hermes-agent)
setup we use at MAJOR//minor Labs. The default voice gives short answers to
simple questions and asks for evidence before calling a job finished.

## Try it in a temporary directory

With Hermes installed, run these commands in a POSIX shell.

```sh
git clone https://github.com/majorminorlabs/hermes-config.git
cd hermes-config
demo=$(./scripts/create-example.sh builder) &&
  HERMES_HOME="$demo" hermes config show
```

Check that the config path points into the new `hermes-example.*` directory.
The script copies three files into a fresh directory on every run. Omit
`builder` for the general assistant or use `editor` for writing and revision.
Each variant supplies its own complete `SOUL.md`.

To start a session, select your provider and model in the same shell.

```sh
HERMES_HOME="$demo" hermes model
HERMES_HOME="$demo" hermes
```

Model calls may incur charges. The temporary home separates configuration
and session files. Hermes can still access your shell environment and files.
Use a disposable project for testing. Keep credentials in your private setup.
The commented entry in `.env.example` is optional.

## What to keep

- **[config.yaml](config.yaml)** sets a 90-turn limit, medium reasoning effort
  for models that support it, streaming output, and inline diffs. Compression
  starts at half the context window and protects the first three and last
  twenty messages. Flagged commands use manual approval in interactive sessions.
- **[SOUL.md](SOUL.md)** sets the general voice. The [builder](profiles/builder/SOUL.md)
  adds reproduction and testing instructions. The [editor](profiles/editor/SOUL.md)
  asks for complete revised copy and source checks.
- **[verify-work](skills/verify-work/SKILL.md)** gives the assistant a checklist
  for testing a change. Try asking it to use verify-work to check a local fix.

For an existing installation, back up your files and merge only the settings
you want. Choose one voice and copy the skill directory under your own
`skills/` directory. Provider accounts, local integrations, saved conversations,
and personal memory are omitted. The repository ignores new files by default.
Review the allowlist in `.gitignore` before adding anything.

[MIT license](LICENSE)
