# Homebrew cask, published in github.com/chillvanix/homebrew-tap as Casks/lantern.rb.
# The release workflow fills in version and sha256.
cask "lantern" do
  version "0.4.1"
  sha256 "93e2f4e04aa02f6d139be2ab119ad7756541b3062e64e50d5dcebac1160037af"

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
