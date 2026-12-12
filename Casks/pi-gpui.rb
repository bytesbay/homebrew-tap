cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.26"
  sha256 arm:   "f4e6d6cf6b85f7d7315d14f9ad46be4ba238dccea2024597282ee6d1a7055709",
         intel: "7d1fbb140300e1c54683fe86d97e6142c9024a5d22018097adb49cd37a58aedb"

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
