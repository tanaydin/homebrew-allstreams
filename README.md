# Homebrew tap for AllStreams

[AllStreams](https://github.com/tanaydin/AllStreams) is a desktop browser for streaming sites that blocks popups, redirects and ads.

```bash
brew install --cask tanaydin/allstreams/allstreams
```

Update with `brew upgrade --cask allstreams`.

AllStreams is not notarized by Apple. If macOS says the app is damaged or cannot be opened, run once:

```bash
xattr -dr com.apple.quarantine /Applications/AllStreams.app
```

The cask in `Casks/allstreams.rb` is updated automatically for every AllStreams release.
