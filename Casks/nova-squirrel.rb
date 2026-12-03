cask "nova-squirrel" do
  version "1.0.5.5"
  sha256 "51a6685a46e1432b6b886dcedc8cfaa1dc30fd891c4242b2ae68dc135e231ed3"

  url "https://github.com/nova-ime/nova-macos/releases/download/v#{version}/Nova-#{version}.pkg"
  name "Nova 星语"
  desc "Local GPT-2 Chinese input method based on Rime/Squirrel"
  homepage "https://github.com/nova-ime/nova-macos"

  livecheck do
    url "https://github.com/nova-ime/nova-macos/releases/latest"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  pkg "Nova-#{version}.pkg"

  uninstall pkgutil: "im.nova.inputmethod.NovaSquirrel",
            delete:  "/Library/Input Methods/NovaSquirrel.app"

  zap trash: "~/Library/NovaSquirrel"

  caveats <<~EOS
    If Nova does not appear in the input source list after installing, log out
    and back in. User data lives in ~/Library/NovaSquirrel and is only removed
    by `brew uninstall --zap nova-squirrel`.
  EOS
end
