cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.31"
  sha256 arm:   "704ad43e08bd4885070bb2a8ceb2aa14646a9c7d29a6a643f012cfcd2be59246",
         intel: "bb2d1731917784ab29bf6e2d5632a5f50033706079a32ff6639a8c4fe457c995"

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
