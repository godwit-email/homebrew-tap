cask "godwit" do
  version "1.47.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.47.0-arm64.dmg"
    sha256 "d798bfaa94378337b8e2b92c070d698d7fc7569d4d572c014105519585e00a6b"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.47.0-amd64.dmg"
    sha256 "e164c71178ee1f879b690856c4454bf8b9897585794825d0d44f70e8d235f1d0"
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
