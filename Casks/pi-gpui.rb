cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.5"
  sha256 arm:   "9243eca196dd2e94729b3fe7ec58aa4bb39c916833ed7c6e5aff65d88c02a4f3",
         intel: "703aea266c0eac2f2b9df3d569f2c82ade64d28464c7b0e3ac4782d4adbe4f45"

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
