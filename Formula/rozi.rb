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
      url "https://github.com/tui-lipan/rozi/releases/download/v0.2.2/rozi-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "475fa1d027dfe60b5e3b6136fa597a58bbe6a0eacc903e26325a56fb7a2bda3e"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.2.2/rozi-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "fedb585e2d36c7de761907f63a6db1792e231f27c751f38ed459cb04c4a366ed"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
