cask "godwit" do
  version "1.46.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.46.0-arm64.dmg"
    sha256 "784994c9fbc1094458bf4a0a054ff88c017599b5181ef7589b6534d2861f8e51"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.46.0-amd64.dmg"
    sha256 "97112621088ed49daa80cab61165827a528abbf266ae5959397b5203e2ea0cfc"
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
