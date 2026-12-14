cask "nova-squirrel" do
  version "1.0.6.1"
  sha256 "987ddc212c5870ac6691fe5f29e017d2c9aca9484b9774acfce8e152d378af7f"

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
