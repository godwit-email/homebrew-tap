cask "godwit" do
  version "1.42.2"

  on_arm do
    url "https://dl.godwit.email/godwit-1.42.2-arm64.dmg"
    sha256 "08f65fc30132ecbd2c442a3a698946170f061d299b723f93110bfba5179f82b0"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.42.2-amd64.dmg"
    sha256 "b9d65e1a3d29e6b8a2dca259593c30ce0a0873f1a38ed93f77cba766c6e18dc3"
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
