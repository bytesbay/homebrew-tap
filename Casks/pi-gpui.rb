cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.10"
  sha256 arm:   "0ef51928a0e0d847f786f62f460ea0550d976b27834dce0988ff61d788e4993a",
         intel: "1cb34d0ba0d9e1edc9367d9e206d05cf2f0d10fd166a8805f603c00a799e4f1b"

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
