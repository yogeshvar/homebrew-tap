# frozen_string_literal: true

cask "maxnits" do
  version "0.2.0"
  sha256 "b669dc97f1fc7d2a9e2f43cd26a9118208b34961f8e0eac450ed19f656e5b6d6"

  url "https://github.com/yogeshvar/maxnits/releases/download/v#{version}/MaxNits-#{version}.zip"
  name "MaxNits"
  desc "Menu bar app that unlocks full XDR display brightness"
  homepage "https://maxnits.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "MaxNits.app"
  binary "#{appdir}/MaxNits.app/Contents/MacOS/MaxNits", target: "maxnits"

  uninstall launchctl: "io.github.yogeshvar.MaxNits",
            quit:      "io.github.yogeshvar.MaxNits"

  zap trash: [
    "~/Library/Application Support/MaxNits",
    "~/Library/LaunchAgents/io.github.yogeshvar.MaxNits.plist",
    "~/Library/Preferences/io.github.yogeshvar.MaxNits.plist",
  ]

  caveats <<~EOS
    MaxNits is ad-hoc signed and not notarized by Apple, so macOS blocks the first launch.
    On macOS 15 and later, open it once, then go to System Settings -> Privacy & Security
    and click "Open Anyway". On macOS 13 and 14, right-click MaxNits.app and choose Open.
    Or, on any version, run:

      xattr -dr com.apple.quarantine #{appdir}/MaxNits.app

    Then click the sun in the menu bar, or use the command line: maxnits on, maxnits status.

    Coming from the old maxnits formula? Run `brew uninstall maxnits` before installing this cask.
  EOS
end
