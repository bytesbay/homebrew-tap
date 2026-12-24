cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.2"
  sha256 arm:   "272b432be1ec4b3be52072d1e1126682784778c8dce2dd8945adf8bf2cd0647f",
         intel: "ab349343c42ef4b6b0a2f15efee4ea6d9ac06ada7bd56a61bd897352bdc37342"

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
