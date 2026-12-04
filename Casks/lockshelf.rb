# frozen_string_literal: true

cask "lockshelf" do
  version "0.1.1"
  sha256 "a174e7a0894be659c1522063e48f62d71ee49af71ae507e9f0dbe151c5ffa835"

  url "https://github.com/yogeshvar/lockshelf/releases/download/v#{version}/Lockshelf-#{version}.zip"
  name "Lockshelf"
  desc "Menu bar app for encrypted secrets, unlocked with Touch ID"
  homepage "https://yogeshvar.github.io/lockshelf.html"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "yogeshvar/tap/lockshelf-cli"
  depends_on macos: :sonoma

  app "Lockshelf.app"

  uninstall launchctl: "io.github.yogeshvar.Lockshelf",
            quit:      "io.github.yogeshvar.Lockshelf"

  # Secrets in ~/.local/share/lockshelf and ~/.config/lockshelf are kept on purpose.
  zap trash: [
    "~/Library/LaunchAgents/io.github.yogeshvar.Lockshelf.plist",
    "~/Library/Preferences/io.github.yogeshvar.Lockshelf.plist",
  ]

  caveats <<~EOS
    Lockshelf is ad-hoc signed and not notarized by Apple, so macOS blocks the first launch.
    Open it once, then go to System Settings -> Privacy & Security and click "Open Anyway". Or run:

      xattr -dr com.apple.quarantine #{appdir}/Lockshelf.app

    Then set it up from the menu bar, or run: lockshelf init
  EOS
end
