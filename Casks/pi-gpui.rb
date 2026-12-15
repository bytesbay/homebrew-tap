cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.30"
  sha256 arm:   "48bcdc3c84c332896804aeb967d6d9c3c70363559896926e41a226f551dceb81",
         intel: "a5a1d6f2cc93a2df51df739170f295736c404ebc39c081298390055e50c8718f"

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
