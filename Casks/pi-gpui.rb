cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.23"
  sha256 arm:   "046ff46e695e02b047c3b13b27883e39285a1f0dde818484d5ecb5e2666d86bc",
         intel: "bf171fbf05d9f3113911a5861861bc1827eb47730d1c8c273eb98602c07f4a4e"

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
