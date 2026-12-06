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
      url "https://github.com/tui-lipan/rozi/releases/download/v0.3.1/rozi-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "2d7ee194c05f27065d94ec5f49feb3ef0609b6dcd8055e26c3ea324a55a1ec03"
    end
    on_intel do
      url "https://github.com/tui-lipan/rozi/releases/download/v0.3.1/rozi-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "92fa57cf033ff0bab51fbe2b99839539ee96bc10aad8e81f59de011cc1c578ef"
    end
  end

  def install
    bin.install "rozi"
  end

  test do
    assert_match "rozi #{version}", shell_output("#{bin}/rozi --version")
  end
end
