cask "patchbay" do
  version "1.1.2"
  sha256 "4c8efb6a68dee846b8542c1c8d7a76d636fda4d2bd29e3c2ab68f4817f1c08cc"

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
