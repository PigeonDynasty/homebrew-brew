cask "thufur" do
  version "1.0.0"
  sha256 "cd807f5cb26732017887241580cffbafa398813b6d97588bfe522fded30b292f"

  url "https://github.com/zhs852/thufur/releases/download/v#{version}/Thufur-#{version}.dmg"
  name "Thufur"
  desc "Modern virtual machines with accelerated graphics and MCP support"
  homepage "https://thufur.zhs.moe/"

  livecheck do
    url "https://github.com/zhs852/thufur/releases/latest"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Thufur.app"
end
