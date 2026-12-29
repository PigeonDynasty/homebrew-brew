cask "rozi-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:   "5f4f664119ad1b5a1098cbeb8f78a267285c78454afe840ab14aaf66ba18fbd5",
         intel: "5b74bd1c0c512b73999dbc58b9211f836f143d2b643a0900b32bec3509b6478d"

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
