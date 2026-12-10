cask "nicol" do
  version "1.0.0"
  sha256 "899ff1dd552d48063d911e103ff955095c3edfcc9d46676674949bfe883063b2"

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
