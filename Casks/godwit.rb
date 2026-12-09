cask "godwit" do
  version "1.45.1"

  on_arm do
    url "https://dl.godwit.email/godwit-1.45.1-arm64.dmg"
    sha256 "c851325be913a3fda0b79fbf8e23943c284d96ad0d900e20b1e231b49cb57eae"
  end
  on_intel do
    url "https://dl.godwit.email/godwit-1.45.1-amd64.dmg"
    sha256 "3ac81a7fa75c2d71b9c89034e4463985675381feab10a58a7eec7dba961e642b"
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
