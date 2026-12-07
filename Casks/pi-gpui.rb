cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.18"
  sha256 arm:   "39d12313543fb0d098dbee052fa34b23d7d5b194dbbffd3ca498ebf08ff75d66",
         intel: "a80fdca36ebc2db9f1e9f2fe222eff7710cf32b4ce133597555b2e805be82945"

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
