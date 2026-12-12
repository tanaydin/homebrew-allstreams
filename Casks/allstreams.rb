cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.0.10"
  sha256 arm:   "8c3132ecfc763720129d4e6a04b27e65bfb0ed0f5ca4b5d694dd9891a8c5722e",
         intel: "b0d38baefbce0fd0f9efe60ce80d3f61dd1ffe9db86e94aa94f9d1844d8e0264"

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
