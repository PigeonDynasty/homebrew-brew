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
      url "https://github.com/tui-lipan/rozi/releases/download/v0.5.1/rozi-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "ae1f5ed86eb06cfcef6b5f3b366df7fb7a4d24e7df478a5e1044d5d65b55bfa8"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.5.1/rozi-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "2959524de4c7c1ba6f3f16d36bd71d4ea2ad7c77c6a925f7f68893a3da476462"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
