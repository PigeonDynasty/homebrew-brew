class Rozi < Formula
  desc "Tiling terminal multiplexer with self-arranging panes and persistent sessions"
  homepage "https://github.com/tui-lipan/rozi"
  license "MPL-2.0"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.6.2/rozi-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "ac139727665193f2a45c5d0b76cc2bb3a787943e6c7b81b3d1382e629d7e6bde"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.6.2/rozi-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "a52c47fec33f9cb72c334259ea76d8cd8444bd9c7aa8e274c8d1f8d6cc137766"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
