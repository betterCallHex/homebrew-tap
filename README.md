# betterCallHex Homebrew tap

```sh
brew trust --tap betterCallHex/tap
brew install --cask betterCallHex/tap/awake
brew install --cask betterCallHex/tap/flick
brew install betterCallHex/tap/pressure-guard && brew services start pressure-guard
brew install betterCallHex/tap/spotify-ad-mute && brew services start spotify-ad-mute
brew install betterCallHex/tap/client-decisions poppler && decisions install && brew services start client-decisions
```

Homebrew 7+ only loads third-party taps you trust; skip the first line on older Homebrew.

| Cask | Description |
| --- | --- |
| [awake](https://github.com/betterCallHex/awake) | Menu bar app that keeps your Mac awake |
| [flick](https://github.com/betterCallHex/flick) | Fast, quiet video player built on libmpv |

| Formula | Description |
| --- | --- |
| [pressure-guard](https://github.com/betterCallHex/pressure-guard) | Slows macOS background services under memory pressure or heat, never your apps |
| [spotify-ad-mute](https://github.com/betterCallHex/spotify-ad-mute) | Lowers the Spotify app's volume while ads play, then restores it |
| [client-decisions](https://github.com/betterCallHex/client-decisions) | Answers what each client requested, decided and was offered, with quotes (private: needs access to its repository) |
