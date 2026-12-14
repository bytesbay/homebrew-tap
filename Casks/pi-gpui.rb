cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.27"
  sha256 arm:   "49182d000f1965787b8ab311978ff958ab1a2adfcbe04ccc06e57ccb6b76841c",
         intel: "16ed9491602499af7087b86f00f658510089920e354d07c4454207d8fcbaf976"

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
