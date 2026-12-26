cask "patchbay" do
  version "1.2.0"
  sha256 "06ab5d4762361c62617bb8cb06dcf1abd3ff3704d35dbe6e3063a6b16368022c"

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
