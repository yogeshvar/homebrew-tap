class Maxnits < Formula
  desc "Free CLI that unlocks full XDR brightness on MacBook Pro displays"
  homepage "https://github.com/yogeshvar/maxnits"
  url "https://github.com/yogeshvar/maxnits/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "386d4ad0163bd8129c99e8ed05e7ae200ef854dcd5323777e78257a0f0e5985d"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"

    app = libexec/"MaxNits.app"
    (app/"Contents/MacOS").mkpath
    (app/"Contents/Resources").mkpath
    cp ".build/release/MaxNits", app/"Contents/MacOS/MaxNits"
    cp "Resources/Info.plist", app/"Contents/Info.plist"
    system "codesign", "--force", "--sign", "-", app

    bin.install_symlink app/"Contents/MacOS/MaxNits" => "maxnits"
  end

  def caveats
    <<~EOS
      MaxNits runs as a background daemon, started automatically on first use:
        maxnits on
        maxnits status
        maxnits off

      To start it automatically at login:
        maxnits enable-login
    EOS
  end

  test do
    output = shell_output("#{bin}/maxnits --status")
    assert_match "EDR headroom", output
  end
end
