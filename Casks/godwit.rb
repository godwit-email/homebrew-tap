cask "godwit" do
  version "1.49.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.49.0-arm64.dmg"
    sha256 "a877504713fc08633e7dc05e92c93c858d16b0f76490b95da7bdc435b49b8a2f"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.49.0-amd64.dmg"
    sha256 "3a0b322c15340ddaf02c57e79dea047b649be6d2da143a67e98b6eacd7a87762"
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
