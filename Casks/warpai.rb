cask "warpai" do
  version "2.0.2"
  sha256 "32f142495eb12ee904fde3c0b6c715c992fbe738964ef2cd40af91c935654cc1"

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
