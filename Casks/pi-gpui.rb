cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.35"
  sha256 arm:   "6cadfb2f27fb0974659dc3b5e5d0794276968f4f3ef0c6a9cf7520e437a3b0f6",
         intel: "fe33403dd256c0ee5c5996dd8b119e0760f1d9918189f53790566544e8329e22"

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
