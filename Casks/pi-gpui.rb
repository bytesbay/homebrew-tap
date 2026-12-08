cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.19"
  sha256 arm:   "4179f254e03ee604ba0722ff658cb4069435021aea9785f28230a5950ef3a3c0",
         intel: "dba5c9d80871ee91026f2016303f120b079cc78a875f7dc7483013e800ed41d5"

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
