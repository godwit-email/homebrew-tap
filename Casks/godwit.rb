cask "godwit" do
  version "1.42.1"

  on_arm do
    url "https://dl.godwit.email/godwit-1.42.1-arm64.dmg"
    sha256 "352fc89fa7585a4dc6dd36ddf33956881daf2e95d7da6df5b2714e2ecd1c1f0e"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.42.1-amd64.dmg"
    sha256 "bcfcaa0732437fce271210b070ead39e7fbfcd31aad2c7d43617b0e070e15fcd"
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
