cask "nicol" do
  version "1.0.0"
  sha256 "3202ac18468dd359ac4dbbb5741a23e7464e6b2d0708d89ecc712002cbf6bc99"

  url "https://github.com/x-ryoppippi/nicol/releases/download/v#{version}/Nicol-macos-arm64.zip"
  name "Nicol"
  desc "Ultra-lightweight macOS URL router and browser picker"
  homepage "https://github.com/x-ryoppippi/nicol"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "nicol@nightly"
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Nicol.app"
  binary "#{appdir}/Nicol.app/Contents/MacOS/nicol"

  zap trash: [
    "~/.config/nicol",
  ]
end
