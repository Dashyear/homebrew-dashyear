# Dashyear for Homebrew

Install [Dashyear](https://github.com/Dashyear/Dashyear-Releases) on macOS 14 or later, on Apple silicon or Intel.

```sh
brew trust --cask dashyear/dashyear/dashyear
brew install --cask dashyear/dashyear/dashyear
```

Update with `brew upgrade --cask dashyear`. The app also checks for signed updates.

## Moving from Powerbeat

Run `brew update`. If Homebrew asks you to trust the new source or still lists the Powerbeat tap, run the following commands.

```sh
brew tap dashyear/dashyear
brew trust --cask dashyear/dashyear/dashyear
brew reinstall --cask dashyear/dashyear/dashyear
```

Keep the Powerbeat tap for any other apps you use. Starting with 1.5.0, Dashyear uses fresh settings on macOS. Choose your TeslaCam folder again. Earlier settings and recordings stay in place.
