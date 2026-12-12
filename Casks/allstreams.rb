cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.0.25"
  sha256 arm:   "97b5dbec436e059db224224d285064d1c999f37cdc9ca2c92d54b63878115688",
         intel: "5df67bfba52c84652a86e98f68007f090c1cb8e61413cd05d463fb1d88bcb6d8"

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
