cask "usque-app" do
  arch arm: "arm64", intel: "x86_64"
  version "0.4.1"
  sha256 arm:   "10ebeec3f93ff84e8b2591be9dab7a743b16049538f35948f179fefe0f82647c",
         intel: "c0ff13cbe3ffe7688f851882a0e56a36675e38c0590227e58d168a88040ddf12"

  url "https://github.com/GeorgeXie2333/usque-app/releases/download/v#{version}/usque-v#{version}-macos-#{arch}.dmg"
  name "Usque"
  desc "Unofficial MASQUE client compatible with Cloudflare WARP services"
  homepage "https://github.com/GeorgeXie2333/usque-app"

  livecheck do
    url "https://github.com/GeorgeXie2333/usque-app/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Usque.app"

  postflight_steps do
    run "xattr",
        args: ["-r", "-d", "com.apple.quarantine",
               "/Applications/Usque.app"]
  end

  caveats "postflight script already executed quarantine removal."
end
