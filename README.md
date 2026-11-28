# homebrew-davish

Homebrew tap for [Davish](https://github.com/2hjaito/davish), an SSH client with an OS-like desktop for managing Linux servers.

```sh
brew install --cask daeviz/davish/davish
```

The cask installs `Davish.app` from the release zip and removes the quarantine flag, because the app is not signed yet. Update with `brew upgrade --cask davish`.

`Casks/davish.rb` is written by the release workflow of Davish; do not edit it by hand.
