# Watchglass for Homebrew

[Watchglass](https://watchglass.cloudzzy.co.uk/) is a macOS firewall and Git secret scanner. See where apps connect and catch a staged `.env` before it goes into a commit. Both features are free and require no account.

## Install on Apple Silicon

Requires macOS 15 or later. Choose Homebrew or the [signed Mac download](https://watchglass.cloudzzy.co.uk/install/).

```sh
brew tap nihalcastelino/watchglass
brew install --cask nihalcastelino/watchglass/watchglass
watchglass --help
```

If Homebrew asks you to trust this cask, review [the cask](Casks/watchglass.rb), then run `brew trust --cask nihalcastelino/watchglass/watchglass` and repeat the install command.

Open Watchglass from Applications. To use the firewall, follow the prompts to approve the network extension in System Settings.

## Try a scan in a temporary repository

This example uses a dummy value, makes no commit and leaves your global Git settings alone. It works without enabling the firewall.

```sh
repo=$(mktemp -d) &&
git init -q "$repo" &&
printf 'DEMO_VALUE=example-only\n' > "$repo/.env" &&
git -C "$repo" add -f .env &&
watchglass git-hook --project "$repo"
```

Expect exit status 1 and a warning about the staged file. The terminal replay below shows the output from version 1.0.0.

![Watchglass flagging a staged .env file in a temporary Git repository](git-scan.png)

[How to check existing Git hooks](https://watchglass.cloudzzy.co.uk/guides/git-secret-scanning/) · [What runs locally](https://watchglass.cloudzzy.co.uk/security/)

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
