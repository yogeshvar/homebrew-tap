# homebrew-tap

Homebrew tap for my Mac apps.

| App | Install | What it is |
|---|---|---|
| [Pullshelf](https://github.com/yogeshvar/pullshelf) | `brew install --cask yogeshvar/tap/pullshelf` | A pull-down shelf for the Mac: terminal, clipboard and more |
| [MaxNits](https://github.com/yogeshvar/maxnits) | `brew install yogeshvar/tap/maxnits` | Unlocks full XDR brightness on MacBook Pro displays (`maxnits on`, `maxnits status`, `maxnits off`) |

Or tap once, then install by name:

```sh
brew tap yogeshvar/tap
brew install --cask pullshelf
brew install maxnits
```

Both apps are ad-hoc signed and not notarized, so macOS blocks Pullshelf's first launch. The install output explains how to open it (System Settings, Privacy & Security, Open Anyway). Apple Silicon, macOS 13 or later (MaxNits: macOS 13 Ventura or later).

`Casks/pullshelf.rb` and `Formula/maxnits.rb` are kept in step with each app's releases; see `RELEASING.md` in each app's repository.

> **Moved taps.** This tap was `yogeshvar/pullshelf` (and MaxNits had `yogeshvar/maxnits`). If you tapped either one, switch over:
> `brew untap yogeshvar/maxnits; brew tap yogeshvar/tap`. Pullshelf was called Perch before 0.1.1: if you installed `perch`, run `brew uninstall --cask perch` and then install `pullshelf`; your data moves over automatically.
