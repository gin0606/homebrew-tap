cask "axon-gui" do
  version "0.8.1"
  sha256 "d92b4a94f96cf85922f63290319bfe810e62453f510be2defe87f076e5a8cce5"

  url "https://github.com/gin0606/axon/releases/download/v#{version}/axon-gui-v#{version}-aarch64-apple-darwin.zip"
  name "Axon"
  desc "Desktop app for browsing Axon issue trackers"
  homepage "https://github.com/gin0606/axon"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Axon.app"

  # The app stays open while in use, so do not replace the bundle under it.
  uninstall quit: "me.gin0606.axon"

  zap trash: [
    "~/Library/Application Support/Axon",
    "~/Library/Saved Application State/me.gin0606.axon.savedState",
  ]
end
