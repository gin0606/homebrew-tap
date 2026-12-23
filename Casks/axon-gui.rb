cask "axon-gui" do
  version "0.8.0"
  sha256 "394ea6e25e18775afa0d2ce89f94b1e9561661f3189c0db4379280bf368ee108"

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
