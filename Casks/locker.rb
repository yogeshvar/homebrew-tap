cask "locker" do
  version "0.1.0"
  sha256 "0aef8e46c2d9c41e070144e2ed77d0da2b220dfe21e26e3a844f724d83338cb6"

  url "https://github.com/yogeshvar/locker/releases/download/v#{version}/Locker-#{version}-arm64.zip"
  name "Locker"
  desc "Menu bar utility for covering selected apps until you authenticate"
  homepage "https://github.com/yogeshvar/locker"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Locker.app"

  zap trash: "~/Library/Application Support/Locker"

  caveats <<~EOS
    Locker is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the source and release before opening.
    Use the shield in the menu bar to choose apps in Settings.
  EOS
end
