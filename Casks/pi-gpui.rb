cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.24"
  sha256 arm:   "36e9eb0001deb40087efd6e50a920205179bef6a3124a141183712f580b4e8ae",
         intel: "5badadd7ad76cd4f736c4877e48ac2865d18b6af330234a9f1277e23450e0ebb"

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
