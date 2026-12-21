cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.38"
  sha256 arm:   "09f4c6b313cb486eaba7b54db9d912fafbf79d69b15f7742042f1d7e42f58aba",
         intel: "39305a3553a9858dbd4868128e987bbbc986a011e3bb4c5946cd21e7daf0f723"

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
