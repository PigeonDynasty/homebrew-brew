cask "usque-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "8137344dde0a2a433480a3a72906736ec93f84707aeff4a92c2a266ddb764392",
         intel: "73968b13e9c1e02d4a0c4cc1aff36e952a715b122a13a2db253adda5409168c9"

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
