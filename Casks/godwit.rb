cask "godwit" do
  version "1.42.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.42.0-arm64.dmg"
    sha256 "4b5f89464cfa4a9ed74c79e60a51c21fe75f0e5598106d8ec73f1b10e7851f6c"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.42.0-amd64.dmg"
    sha256 "c1eee8ad1882d7dd63a6f0ae61d9a8eb3507bb78d8c3c6ad499e3f41bc0695dc"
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
