cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.37"
  sha256 arm:   "4923a6417c08e45a8aa814bd8911f44a2063cb12c780054238451ca9c5a84a82",
         intel: "51e24eff8343f9a127ebafe02c849f5345fc4f9fce87c3f7cdac3f11a564b1f8"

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
