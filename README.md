# Slingy for Homebrew

[Slingy](https://github.com/rishabh4884/slingy) helps you inspect a project’s dependencies, test a local Python environment and return to a working checkpoint.

## Install

```sh
brew install rishabh4884/tap/slingy
slingy --version
```

If Homebrew asks for [explicit trust](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap), review [the formula](Formula/slingy.rb) and run `brew trust --formula rishabh4884/tap/slingy` before installing. That grants trust to Slingy alone.

This tap builds the experimental CLI from a [tagged source archive](https://github.com/rishabh4884/slingy/tags). Homebrew verifies its checksum and supplies Rust for the build. The first install can take several minutes and requires network access.

## Try it

Run `slingy inspect .` in a Python or Rust project. Inspection leaves the project untouched and runs no project code. Open `slingy dashboard` to review the project, explore its definition and see the last selected checkpoint.

With a trusted standalone Python script, you can [check an answer and test an independent edit](https://github.com/rishabh4884/slingy#from-a-python-file-to-a-working-checkpoint). File experiments require a small, idle project outside Git. The one-off experiment check uses the system Python standard library.

Use the [command guide](https://github.com/rishabh4884/slingy/blob/main/docs/commands.md) for supported tasks, local approvals and platform requirements.

## Update or remove

```sh
brew update
brew upgrade rishabh4884/tap/slingy
```

To remove the CLI, run `brew uninstall rishabh4884/tap/slingy`. Your project files and private Slingy state stay in place.

Report problems in the [Slingy repository](https://github.com/rishabh4884/slingy/issues).
