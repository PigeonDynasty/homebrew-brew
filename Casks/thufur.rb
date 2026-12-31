cask "thufur" do
  version "1.0.1"
  sha256 "48fbd7a7a92c669f5a2371180218427819174d7f3bbdeee258fef17ed9c7a7f6"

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
