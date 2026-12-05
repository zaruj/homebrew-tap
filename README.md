# zaruj/homebrew-tap

Homebrew casks for apps by zaruj.

```bash
brew tap zaruj/tap
brew trust zaruj/tap        # Homebrew 7+ asks before loading third-party taps
brew install --cask winter
```

Works on Apple Silicon and Intel Macs.

Update with `brew upgrade --cask zaruj/tap/winter`.

The app is ad-hoc signed, not notarized by Apple: the cask removes the quarantine
attribute after install so macOS opens it without the "cannot be verified" prompt.
