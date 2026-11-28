# Homebrew cask, published in github.com/chillvanix/homebrew-tap as Casks/lantern.rb.
# The release workflow fills in version and sha256.
cask "lantern" do
  version "0.2.0"
  sha256 "7c0b2b476fa9d5d60721e2c2d5a22a5ef0fc946ca7f21039c6797772de2a4de5"

  url "https://github.com/chillvanix/Lantern/releases/download/v#{version}/Lantern-#{version}.dmg"
  name "Lantern"
  desc "Look inside running iOS apps: defaults, network, logs, files and push"
  homepage "https://github.com/chillvanix/Lantern"

  depends_on macos: ">= :sequoia"

  app "Lantern.app"

  zap trash: [
    "~/Library/Preferences/dev.lantern.mac.plist",
    "~/Library/Saved Application State/dev.lantern.mac.savedState",
  ]
end
