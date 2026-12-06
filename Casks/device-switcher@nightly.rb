cask "device-switcher@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/x-ryoppippi/device-switcher/releases/download/nightly/Device-Switcher-macos-arm64.zip"
  name "Device Switcher Nightly"
  desc "Menu bar switcher for audio devices and display controls"
  homepage "https://github.com/x-ryoppippi/device-switcher"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Device Switcher.app"

  zap trash: "~/Library/Application Support/Audio Switcher"
end
