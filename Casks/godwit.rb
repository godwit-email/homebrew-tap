cask "godwit" do
  version "1.45.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.45.0-arm64.dmg"
    sha256 "860f106484da27e621ca1e1a82c478e77a6eb1912a4c8ad73f7873eac6f70f51"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.45.0-amd64.dmg"
    sha256 "89d1585009148650735008366a8bdad8ff8b83ff48110bf3c30fb76662752b72"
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
