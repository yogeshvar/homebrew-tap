# homebrew-tap

Homebrew tap for my Mac apps.

| App | Install | What it is |
|---|---|---|
| [Pullshelf](https://github.com/yogeshvar/pullshelf) | `brew install --cask yogeshvar/tap/pullshelf` | A pull-down shelf for the Mac: terminal, clipboard and more |
| [MaxNits](https://maxnits.vercel.app) | `brew install --cask yogeshvar/tap/maxnits` | Menu bar app that unlocks full XDR brightness on MacBook Pro, with Battery Guard and a `maxnits` command |
| [Lockshelf](https://yogeshvar.github.io/lockshelf.html) | `brew install --cask yogeshvar/tap/lockshelf` | Menu bar app and `lockshelf` command for encrypted secrets. On Linux: `brew install yogeshvar/tap/lockshelf-cli` |
| [Holdpad](https://yogeshvar.github.io/holdpad.html) | `brew install --cask yogeshvar/tap/holdpad` | Hold a key and use the Mac trackpad as a control pad |
| [Crest](https://yogeshvar.github.io/crest.html) | `brew install --cask yogeshvar/tap/crest` | A live island for the MacBook notch |
| [Glance](https://yogeshvar.github.io/glance.html) | `brew install --cask yogeshvar/tap/glance` | Look at the camera to unlock a locked Mac |

Or tap once, then install by name:

```sh
brew tap yogeshvar/tap
brew install --cask pullshelf
brew install --cask maxnits
brew install --cask lockshelf
brew install --cask holdpad
brew install --cask crest
brew install --cask glance
```

The apps are ad-hoc signed and not notarized, so macOS blocks their first launch. The install output explains how to open them (System Settings, Privacy & Security, Open Anyway). Pullshelf and MaxNits need macOS 13 Ventura or later, Lockshelf needs macOS 14. Pullshelf is Apple Silicon only; the others are universal.

`Casks/pullshelf.rb` and `Casks/maxnits.rb` are kept in step with each app's releases; see `RELEASING.md` in each app's repository.

> **MaxNits is a cask now.** Before 0.2.0 it was a formula that built from source. If you installed that, run `brew uninstall maxnits`, then `brew install --cask yogeshvar/tap/maxnits`.

> **Moved taps.** This tap was `yogeshvar/pullshelf` (and MaxNits had `yogeshvar/maxnits`). If you tapped either one, switch over:
> `brew untap yogeshvar/maxnits; brew tap yogeshvar/tap`. Pullshelf was called Perch before 0.1.1: if you installed `perch`, run `brew uninstall --cask perch` and then install `pullshelf`; your data moves over automatically.
