cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.15"
  sha256 arm:   "321e26064af5849c1e02f9737245634cfbc794ccdb671edb9ea54377ba9dcecb",
         intel: "c3a12e5c19bb8f4ba93870f975b7d3aebbff3e711ce041d6b95d9c9b738fc84c"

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
