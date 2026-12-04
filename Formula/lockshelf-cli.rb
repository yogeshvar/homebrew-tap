# frozen_string_literal: true

# The lockshelf command, for macOS and Linux. The Mac app (Casks/lockshelf.rb) depends on it.
class LockshelfCli < Formula
  desc "Encrypted secrets on your machine, synced through a private git repo"
  homepage "https://yogeshvar.github.io/lockshelf.html"
  url "https://github.com/yogeshvar/lockshelf/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "e2e04e7c56d7298bf66d717f0dc9938f1dc610a1d574d2747ba437f92e78902d"
  license "MIT"

  depends_on "age"
  uses_from_macos "python"

  on_macos do
    depends_on "age-plugin-se"
  end

  def install
    bin.install "bin/lockshelf"
  end

  test do
    assert_match "lockshelf init", shell_output("#{bin}/lockshelf help")
  end
end
