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
      url "https://github.com/tui-lipan/rozi/releases/download/v0.2.1/rozi-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "e24ec43dfff8ad9b35076f5b7b76991b92e63dc449f49b18b3932c8c5b56e531"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.2.1/rozi-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "e14c99cec8d78a0896fe0308f9bf48de0b35ab2c6f7fd47cfa55e8d2f3d0cee6"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
