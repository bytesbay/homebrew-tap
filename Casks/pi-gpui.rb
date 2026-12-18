cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.36"
  sha256 arm:   "24513be20ae9fbc820a8954d1cc6a1cdf01836ded28c64b7ff70c258534fc489",
         intel: "3aa62f0b9771791b3a2dcbfd39df94c595e513776b383cf0119d51596a0bb8b5"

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
