cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.20"
  sha256 arm:   "788f0b822fa1cf315e436bd1087c5fd7081170c2e9e8d710694100a1fa62d845",
         intel: "2f50920038c90c5ab95e2c5215d3719ed71d59373db298372246c3d197967a2c"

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
