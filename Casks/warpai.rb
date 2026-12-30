cask "warpai" do
  version "2.1.3"
  sha256 "4e31a6f335dacb0ab791064b36c851bf5fb7a264deab272df27695458d4654ba"

  url "https://github.com/OthinusG/warpai/releases/download/v#{version}/Warpai-#{version}-macos-arm64.dmg"
  name "Warpai"
  desc "Native terminal with local and remote CLI agent collaboration"
  homepage "https://github.com/OthinusG/warpai"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # Keep the app's macOS 11 floor for older Homebrew clients.
  depends_on macos: :big_sur

  app "Warpai.app"
end
