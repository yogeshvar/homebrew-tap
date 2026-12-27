# frozen_string_literal: true

cask "holdpad" do
  version "0.1.0"
  sha256 "88715636355eba79d5fde2f9f547ca357eaad1115651bab0d055cd12d7604535"

  url "https://github.com/yogeshvar/holdpad/releases/download/v#{version}/Holdpad-#{version}.zip"
  name "Holdpad"
  desc "Hold a key and use the trackpad as a control pad"
  homepage "https://yogeshvar.github.io/holdpad.html"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Holdpad.app"

  caveats <<~EOS
    Holdpad is ad-hoc signed and not notarized by Apple, so macOS blocks the first launch.
    Open it once, then go to System Settings -> Privacy & Security and click "Open Anyway". Or run:

      xattr -dr com.apple.quarantine #{appdir}/Holdpad.app

    Then allow Accessibility so Holdpad can watch the hold key.
  EOS
end
