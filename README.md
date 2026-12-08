# Homebrew tap for Unison+mcrotk

This tap lets Homebrew install [Unison+mcrotk](https://github.com/mcrotk/unison), a fork of the Unison file synchronizer with a clear text interface. The fork's README describes its changes.

## Installation

The formula builds the fork from source, installing OCaml for the build if it isn't there already:

```sh
brew install mcrotk/unison/unison-mcrotk
```

The fork installs a program called `unison`, so it can't be active at the same time as Homebrew's own `unison` formula. If that one is installed, Homebrew stops and asks you to uninstall it or deactivate it first, with `brew uninstall unison` or `brew unlink unison`.

Later versions of the fork arrive through the usual `brew upgrade` command.
