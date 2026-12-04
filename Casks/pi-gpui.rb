cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.16"
  sha256 arm:   "735be2b01a2e08dd608b3135b60ac74a31f1d50c03d58dad570a3e07dd47066f",
         intel: "4eb30ec969397298c04dd1fe20b53f509ab1841fca8b2cf394e882dbf7e6eec5"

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
