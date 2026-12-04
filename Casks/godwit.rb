cask "godwit" do
  version "1.44.0"

  on_arm do
    url "https://dl.godwit.email/godwit-1.44.0-arm64.dmg"
    sha256 "5ce4e8df01b3db5b2f0cb7ef783cf013f4046f9b07e147ef158077ff6b96e360"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.44.0-amd64.dmg"
    sha256 "5080895e386e015b8720f3d0e4239c4290f0bf4c19387b4b3193a228779074f6"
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
