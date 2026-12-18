cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.3.1"
  sha256 arm:   "f9533e3e0ed30b9464ff868ea8f2593f43d83d2ef6f0fdebdba164aa6919112a",
         intel: "d0f4ed8d9f50c3d129ccfcb9a6f441bb66a2dd1c993f63a627ba11e99f9a34cd"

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
