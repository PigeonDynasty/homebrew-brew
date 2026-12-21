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
      url "https://github.com/tui-lipan/rozi/releases/download/v0.4.0/rozi-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d8abdaacc5be8a6935f9e38049e4b7dbfe46dbbe3ec5b399627aedee61736fcd"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.4.0/rozi-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b57160ac1424ea80aee55baeb18d67802edb383bc0380a0d5f5753f92ad7d74"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
