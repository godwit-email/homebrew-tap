cask "godwit" do
  version "1.50.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.50.0-arm64.dmg"
    sha256 "514ad58b722bdcad552210f5105aee27fc3d0f786ab694d4a835bc79498f08ec"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.50.0-amd64.dmg"
    sha256 "a773dd605377a7c093fd858ceb593fce6f4df0c56723111d5eac36f31af162bd"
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
