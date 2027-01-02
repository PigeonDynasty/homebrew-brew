cask "rozi-desktop" do
  arch arm: "aarch64", intel: "x86_64"
  version "0.6.2"
  sha256 arm:   "2b98cce31fc3f6a36d43855ac4e28fb25519a971ceaf1e050d85bc59aad539cd",
         intel: "38507bf2c5944c793e9ecf5a747748a9671a369ff32753e6e629330b7f9c3867"

  url "https://github.com/tui-lipan/rozi/releases/download/v#{version}/rozi-desktop-#{version}-#{arch}-apple-darwin-unsigned.dmg"
  name "rozi"
  desc "Native desktop window for the rozi tiling terminal multiplexer"
  homepage "https://github.com/tui-lipan/rozi"

  livecheck do
    url "https://github.com/tui-lipan/rozi/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "rozi.app"

  postflight_steps do
    run "xattr",
        args: ["-r", "-d", "com.apple.quarantine",
               "/Applications/rozi.app"]
  end

  zap trash: "~/.local/share/rozi-desktop"

  caveats "postflight script already executed quarantine removal."
end
