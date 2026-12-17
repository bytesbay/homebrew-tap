cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.34"
  sha256 arm:   "36844743cf1885135d52b99796d29a98f7fea47bc2e855528f9c26c20af99949",
         intel: "42609badf8ae3567b97ef0b627abbea826418392d247e2fc63ec26e94f3be115"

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
