cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.32"
  sha256 arm:   "aa5ba156874878d4931861cda54a7c1787cb9c3c4b157565d0764dd5ad080356",
         intel: "dc14e5cc5dbcb7df26dc66d8794f316b17a6e7a4967f8092e192b35065ef6425"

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
