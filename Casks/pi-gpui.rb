cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.25"
  sha256 arm:   "de727e8af24c939d55c27720582280043ead5b230cc63e99fb40e084117f3733",
         intel: "9e5974b10ce182847b0db154591a5f02d046e4e1d20e1f9196dad9ab7ca6004d"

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
