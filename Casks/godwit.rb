cask "godwit" do
  version "1.41.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.41.0-arm64.dmg"
    sha256 "2cf957defd2e70da823947b0578d38aea6991a54a1fbd5bf0c77d708b8a4066f"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.41.0-amd64.dmg"
    sha256 "3b07479bd9df154546e6e7bc8548e504fc1ea0e5f3f89766b2b79d1fcb1b282e"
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
