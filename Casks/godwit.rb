cask "godwit" do
  version "1.43.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.43.0-arm64.dmg"
    sha256 "2d86335d7c8a0bb995489625db251ae9637d4c54e78beda79fbc7fec51ed8cff"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.43.0-amd64.dmg"
    sha256 "0e5c7dfa1fee9239ef88ff438c0c003e405e8475d918e59d25c4065157f853ab"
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
