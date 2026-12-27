# frozen_string_literal: true

cask "glance" do
  version "0.1.0"
  sha256 "dd8586890aa84c584004272962a7851aa6bcaaaad791c703efac0e39d9ff4edc"

  url "https://github.com/yogeshvar/glance/releases/download/v#{version}/Glance-#{version}.zip"
  name "Glance"
  desc "Look at the camera to unlock a locked login session"
  homepage "https://yogeshvar.github.io/glance.html"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Glance.app"

  caveats <<~EOS
    Glance is ad-hoc signed and not notarized by Apple, so macOS blocks the first launch.
    Open it once, then go to System Settings -> Privacy & Security and click "Open Anyway". Or run:

      xattr -dr com.apple.quarantine #{appdir}/Glance.app

    Glance is a convenience, not a lock. A photo or video may fool the camera.
  EOS
end
