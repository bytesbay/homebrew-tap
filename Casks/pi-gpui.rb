cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.21"
  sha256 arm:   "bcb7574f0f0cf04ef538336cca987ac80a862100059c12c447cf18cdc69aed8e",
         intel: "eb311bd8c11536483a8a3f3bcfbce932ab0c0647113480cbe97a44f87aecaf26"

  url "https://github.com/bytesbay/pi-gpui/releases/download/v#{version}/Pi-GPUI-#{version}-#{arch}.zip"
  name "Pi GPUI"
  desc "Native app for the pi coding agent, written in Rust with GPUI"
  homepage "https://pi-gpui.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pi GPUI.app"

  zap trash: "~/Library/Application Support/pi-gpui"
end
