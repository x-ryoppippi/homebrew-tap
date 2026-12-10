cask "nicol" do
  version "0.1.0"
  sha256 "d6475ab1971f96550c5c9a0ba0371df1fa57ae58d77048c239e180965f040ecf"

  url "https://github.com/x-ryoppippi/nicol/releases/download/v#{version}/Nicol-macos-arm64.zip"
  name "Nicol"
  desc "Ultra-lightweight macOS URL router and browser picker"
  homepage "https://github.com/x-ryoppippi/nicol"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Nicol.app"
  binary "#{appdir}/Nicol.app/Contents/MacOS/nicol"

  zap trash: [
    "~/.config/nicol",
  ]
end
