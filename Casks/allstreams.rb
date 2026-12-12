cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.0.7"
  sha256 arm:   "8bc4e9401e558cb20a74cd0ed59ec2e3c541fc1ffc60fc690765d11c6a8a8b2e",
         intel: "c2ee6c5f58042b071978acce62124aaea1660c8bd34a2a9b33bab1ac656a1d4f"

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
