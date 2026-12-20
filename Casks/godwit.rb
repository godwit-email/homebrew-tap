cask "godwit" do
  version "1.48.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.48.0-arm64.dmg"
    sha256 "57e9633e81e156b07b5c4cd39646f60d014ed961965124eb8e4574de1963ae2e"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.48.0-amd64.dmg"
    sha256 "e9e9e03beb9d27ad8d806b8c32099bc0f384976957b603fe313bd847267c1162"
  end

  name "Godwit"
  desc "AI-native email client"
  homepage "https://godwit.email"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Godwit.app"

  zap trash: [
    "~/Library/Application Support/Godwit",
    "~/Library/Preferences/email.godwit.app.plist",
  ]
end
