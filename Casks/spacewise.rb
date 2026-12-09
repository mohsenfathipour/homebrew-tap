cask "spacewise" do
  version "0.1.2"
  sha256 "85c38f43909ecbc472b20f93db12ca78db67ec88e6296ada2dd3c9bcfb4f9df2"

  url "https://github.com/mohsenfathipour/Spacewise/releases/download/v#{version}/Spacewise_#{version}_aarch64.dmg"
  name "Spacewise"
  desc "Menu bar storage manager that suggests what is safe to delete"
  homepage "https://github.com/mohsenfathipour/Spacewise"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Spacewise.app"

  # Not notarized yet: without this, macOS blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Spacewise.app"]
  end

  uninstall launchctl: "Spacewise",
            quit:      "app.spacewise.desktop"

  zap trash: [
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
    Give Spacewise Full Disk Access so it can measure the Trash, Mail and app data:
      System Settings → Privacy & Security → Full Disk Access
  EOS
end
