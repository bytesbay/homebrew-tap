cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.8"
  sha256 arm:   "9379c1ff181643dd22b954c5cfaf719280c29b4c4c59c9aea7f7611cc7419791",
         intel: "6872ea9684e62ed8c4f66e94d4f378f823591daec09e411a7f3f0e5bcf6d15df"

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
