cask "friendgents" do
  version "0.1.3"
  sha256 "6c96c80352bb48319ed83fd08daabd705d58d4aff97ab0ee440f36b0d7925a43"

  url "https://friendgents-releases.goblins.sh/homebrew/Friendgents-0.1.3-macos-arm64.dmg",
      verified: "friendgents-releases.goblins.sh/"
  name "Friendgents"
  desc "Share live coding-agent activity securely with friends"
  homepage "https://github.com/Daniyaalbeg/friendgent/"

  livecheck do
    url "https://friendgents-releases.goblins.sh/stable-macos-arm64-update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Friendgents.app"

  uninstall quit: "app.friendgents.desktop"

  zap trash: [
    "~/Library/Application Support/Friendgents",
    "~/Library/Caches/app.friendgents.desktop",
    "~/Library/Preferences/app.friendgents.desktop.plist",
    "~/Library/Saved Application State/app.friendgents.desktop.savedState",
  ]

  caveats <<~EOS
    Friendgents is currently distributed without Apple notarization. After
    installing, remove Apple's download quarantine only if you trust this tap:

      xattr -dr com.apple.quarantine /Applications/Friendgents.app
  EOS
end
