cask "friendgents" do
  version "0.1.0"
  sha256 "51b02bb590df5fd2517ebbb5626991832e67e82ebc75c74a9a0592dbd77f5ad0"

  url "https://friendgents-releases.goblins.sh/homebrew/Friendgents-0.1.0-macos-arm64.dmg",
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
    Friendgents is currently distributed without Apple notarization. Install it
    with Homebrew's quarantine bypass only if you trust this tap:

      HOMEBREW_CASK_OPTS=--no-quarantine brew install --cask Daniyaalbeg/tap/friendgents
  EOS
end
