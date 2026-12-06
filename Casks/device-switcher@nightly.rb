cask "device-switcher@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/x-ryoppippi/patchbay/releases/download/nightly/Patchbay-macos-arm64.zip"
  name "Device Switcher Nightly"
  desc "Menu bar switcher for audio devices and display controls"
  homepage "https://github.com/x-ryoppippi/patchbay"

  disable! date: "2026-12-07", because: :discontinued, replacement_cask: "patchbay@nightly"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Device Switcher.app"

  zap trash: "~/Library/Application Support/Audio Switcher"
end
