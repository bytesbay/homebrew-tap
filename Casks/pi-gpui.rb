cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.28"
  sha256 arm:   "b5bc37efcb09fffeb833ba51b8542cc59e34854114ddd303a8ce7083ca680ff3",
         intel: "d14ad232966580185e1b089a8323834935c40e7b0731a25896f84ed2ea431701"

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
