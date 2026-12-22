cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.39"
  sha256 arm:   "44d0fa2e2ee5d1e446b063b6a54c10f9226d957af06ce31a8a6850bc6d24068c",
         intel: "9118f9b88d2f1f999d918ad8614feef518c84094574234544275f116c1673f9e"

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
