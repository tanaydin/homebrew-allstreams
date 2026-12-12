cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "e60e82b5d754ceaffd79cb9b7e2502cb79635f9aa8daa11df34aae5e61defef4",
         intel: "87eab9b2b4958d3daaf83cbba834afec1341a26fd196e41f05e34719475a1417"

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
