cask "spacewise" do
  version "0.2.0"
  sha256 "ffdcea450c67f756d8d021c7aa9f84a418733b937bf5c4f9df954d0ebbc41225"

  url "https://github.com/mohsenfathipour/Spacewise/releases/download/v#{version}/Spacewise_#{version}_aarch64.dmg"
  name "Spacewise"
  desc "Menu bar storage manager that suggests what is safe to delete"
  homepage "https://github.com/mohsenfathipour/Spacewise"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Spacewise.app"

  # No launchctl here: uninstall also runs on every upgrade and would delete the login item.
  uninstall quit: "app.spacewise.desktop"

  zap launchctl: "Spacewise",
      trash:     [
        "~/Library/Application Support/app.spacewise.desktop",
        "~/Library/Caches/app.spacewise.desktop",
        "~/Library/Caches/spacewise",
        "~/Library/LaunchAgents/Spacewise.plist",
        "~/Library/Preferences/app.spacewise.desktop.plist",
        "~/Library/Saved Application State/app.spacewise.desktop.savedState",
        "~/Library/WebKit/app.spacewise.desktop",
        "~/Library/WebKit/spacewise",
      ]

  caveats <<~EOS
    Spacewise is not notarized yet, so macOS blocks the first launch.
    Open System Settings → Privacy & Security and click "Open Anyway".

    Then give Spacewise Full Disk Access so it can measure the Trash, Mail and app data:
      System Settings → Privacy & Security → Full Disk Access
  EOS
end
