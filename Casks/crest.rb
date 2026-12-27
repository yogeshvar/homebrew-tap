# frozen_string_literal: true

cask "crest" do
  version "0.1.0"
  sha256 "ef9bad76418cb69f07c3488575ddadd78d5a123ebcb28f8d7086581dd2f36951"

  url "https://github.com/yogeshvar/crest/releases/download/v#{version}/Crest-#{version}.zip"
  name "Crest"
  desc "Live island for the MacBook notch"
  homepage "https://yogeshvar.github.io/crest.html"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Crest.app"

  caveats <<~EOS
    Crest is ad-hoc signed and not notarized by Apple, so macOS blocks the first launch.
    Open it once, then go to System Settings -> Privacy & Security and click "Open Anyway". Or run:

      xattr -dr com.apple.quarantine #{appdir}/Crest.app
  EOS
end
