cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.0.6"
  sha256 arm:   "5ac91860a9b6490c1a1f8410e3f749d4b0c327c296484f07ee76955e80500793",
         intel: "bc0c2ed0b38c0dffda97983924b5354d2584bfdcf159c10df38a4526e0968475"

  url "https://github.com/tanaydin/AllStreams/releases/download/v#{version}/AllStreams-#{version}-mac-#{arch}.dmg"
  name "AllStreams"
  desc "Browser for streaming sites that blocks popups, redirects and ads"
  homepage "https://github.com/tanaydin/AllStreams"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "AllStreams.app"

  zap trash: [
    "~/Library/Application Support/allstreams",
    "~/Library/Preferences/app.allstreams.browser.plist",
    "~/Library/Saved Application State/app.allstreams.browser.savedState",
  ]

  caveats <<~EOS
    AllStreams is not notarized by Apple. If macOS says the app is damaged or
    cannot be opened, run once:
      xattr -dr com.apple.quarantine /Applications/AllStreams.app
  EOS
end
