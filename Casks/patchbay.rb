cask "patchbay" do
  version "1.1.1"
  sha256 "5f327d066a481807aa537871dec4a401e834281d88ee585dcca4cc4040264826"

  url "https://github.com/x-ryoppippi/patchbay/releases/download/v#{version}/Patchbay-macos-arm64.zip"
  name "Patchbay"
  desc "Menu bar router for audio devices and display controls"
  homepage "https://github.com/x-ryoppippi/patchbay"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "patchbay@nightly"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Patchbay.app"

  zap trash: [
    "~/Library/Application Support/Audio Switcher",
    "~/Library/Application Support/Patchbay",
  ]
end
