# Homebrew tap for Unison+mcrotk

This tap lets Homebrew install [Unison+mcrotk](https://github.com/mcrotk/unison), a fork of the Unison file synchronizer with a clear text interface. The fork's README describes its changes.

## Installation

The formula builds the fork from source, installing OCaml for the build if it isn't there already:

```sh
brew install mcrotk/unison/unison-mcrotk
```

The fork installs a program called `unison`, so it can't be active at the same time as Homebrew's own `unison` formula. If that one is installed, Homebrew stops and asks you to first uninstall it with `brew uninstall unison`, or deactivate it with `brew unlink unison` while keeping it installed.

Later versions of the fork arrive through the usual `brew upgrade` command.

If you list your Homebrew packages in a `Brewfile` for `brew bundle`, add these two lines:

```ruby
tap "mcrotk/unison"
brew "unison-mcrotk"
```

## Problems

Please report problems with the formula itself, such as an installation that fails, in this repository's issues. Problems with Unison+mcrotk once it's installed belong in [the fork's issues](https://github.com/mcrotk/unison/issues).

## License

The formula is released under the BSD 2-Clause License; see [LICENSE](LICENSE) for the full text. It's based on Homebrew's own `unison` formula, whose copyright notice the license keeps. Unison+mcrotk itself, the program the formula installs, is released under the GNU General Public License, version 3, as described in [the fork's README](https://github.com/mcrotk/unison#license).
