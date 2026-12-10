cask "pebblevault" do
  version "1.0.0"
  sha256 "cf6f058d9d4327868d7f555c5543a1842dd169ff8e2cb71be551ff053184030e"

  url "https://github.com/maned3v/pebblevault-releases/releases/download/desktop-v#{version}/PebbleVault-#{version}.dmg"
  name "PebbleVault"
  desc "Links, documents and notes, private and synced to your Google Drive"
  homepage "https://github.com/maned3v/pebblevault-releases"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "PebbleVault.app"

  zap trash: [
    "~/Library/Application Support/PebbleVault",
    "~/Library/LaunchAgents/com.manedev.pebblevault.plist",
  ]

  caveats <<~EOS
    PebbleVault is not signed with an Apple Developer ID. The first time, macOS blocks it:
    open System Settings > Privacy & Security and click "Open Anyway" next to PebbleVault.
  EOS
end
