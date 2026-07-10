cask "friendgents" do
  version "0.1.2"
  sha256 "dd79fc7e3822455c66a2e4d8677e7cc47d09b9f7af0015134fdb6b0b7a334315"

  url "https://friendgents-releases.goblins.sh/homebrew/Friendgents-0.1.2-macos-arm64.dmg",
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
