# Homebrew cask, published in github.com/chillvanix/homebrew-tap as Casks/lantern.rb.
# The release workflow fills in version and sha256.
cask "lantern" do
  version "0.2.4"
  sha256 "54528ba8e492e7cf7439ef2f7dc55ea46f93f515a2ceb5302841fe5adcc96795"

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
