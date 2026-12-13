# Watchglass for Homebrew

Install [Watchglass](https://watchglass.cloudzzy.co.uk/) on an Apple Silicon Mac running macOS 15 or later.

```sh
brew tap nihalcastelino/watchglass
brew install --cask nihalcastelino/watchglass/watchglass
watchglass --help
```

If Homebrew asks you to trust this cask, review [the cask](Casks/watchglass.rb), then run `brew trust --cask nihalcastelino/watchglass/watchglass` and repeat the install command.

Open Watchglass from Applications. To use the firewall, follow the prompts to approve the network extension in System Settings.

## Update

```sh
brew update
brew upgrade --cask nihalcastelino/watchglass/watchglass
```

## Remove

If you activated a paid seat, deactivate it in Watchglass first to make it available on another Mac. Quit the app, then run

```sh
brew uninstall --cask watchglass
brew untap nihalcastelino/watchglass
```
