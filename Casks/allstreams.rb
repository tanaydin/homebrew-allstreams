cask "allstreams" do
  arch arm: "arm64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "62a791302acd7eb6b9d89738f425a2e4ce7f63f4432dc0655938a9db4ebaeda4",
         intel: "2324b73ecd4bd7df0ef6486adf4f45b988fcabe72d623a6be90bd5e77c8479d4"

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
