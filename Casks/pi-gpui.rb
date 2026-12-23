cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.40"
  sha256 arm:   "f13335e60e04aa6720ada084d6bac6c4d18d3c4822ebb442a8b6a0af16eca043",
         intel: "edbdafad93911e2395ced1fc7a26a02ecc06786a78160806d2af3e93769d6e46"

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
