cask "thufur" do
  version "0.2.0"
  sha256 "98d80c98f0e0b6b8f4712dd01473c0e7cc5a858ee2a95baa71161b36ca027f15"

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
