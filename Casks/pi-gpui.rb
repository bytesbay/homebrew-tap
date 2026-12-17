cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.33"
  sha256 arm:   "c7e364908c8c7a8ad54e6f486e20b27d26cf7ba21045d3d22dfc304a1594710c",
         intel: "1eac050ba7d678b68ef977e0a0fdb89127903132e6f744f5a2daf608aeb2a2ea"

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
