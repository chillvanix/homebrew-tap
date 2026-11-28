# Homebrew cask, published in github.com/chillvanix/homebrew-tap as Casks/lantern.rb.
# The release workflow fills in version and sha256.
cask "lantern" do
  version "0.2.1"
  sha256 "a6fbb0345deb8e04297507757158073f4a9bf4118210921df8966e694ea4f996"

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
