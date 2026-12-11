cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.22"
  sha256 arm:   "9988adc6c02e522f2f2c16d2677ccdfac18e02b84aed2a3d265fea3d4d130f42",
         intel: "7d89ad78bf9639cc74cd0230b8fd337625889d6df55ccbcfb29a85bde2cd3943"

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
