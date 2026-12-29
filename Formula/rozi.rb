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
      url "https://github.com/tui-lipan/rozi/releases/download/v0.5.2/rozi-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "ec165f8d05a12de49888a8aa45aff62f4078deb50597f55a60f7c5ff6fe6fbf3"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.5.2/rozi-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "64bb9fe25114303611ee964598f1f14350edf8e7b85784c477253981c3865ef0"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
