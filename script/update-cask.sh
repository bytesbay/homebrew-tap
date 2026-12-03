#!/bin/sh
# Rewrites Casks/pi-gpui.rb for the latest Pi GPUI release, with the zips for
# Apple silicon and Intel. Prints "updated" when the file changed.
#
# The Intel zip is uploaded some time after the release is published. Until
# it is there the cask stays as it is; if it is still missing six hours
# later, the script fails so that the workflow run shows up as broken.
set -eu
cd "$(dirname "$0")/.."

repo=bytesbay/pi-gpui
release=$(gh release view --repo "$repo" --json tagName,publishedAt,assets \
    -q '[.tagName, .publishedAt, ([.assets[].name] | join(" "))] | @tsv')
tag=$(printf '%s' "$release" | cut -f1)
published=$(printf '%s' "$release" | cut -f2)
assets=$(printf '%s' "$release" | cut -f3)
version=${tag#v}

for arch in aarch64 x86_64; do
    case " $assets " in
        *" Pi-GPUI-$version-$arch.zip "*) ;;
        *)
            age=$(( $(date -u +%s) - $(date -u -d "$published" +%s 2>/dev/null \
                || date -u -j -f '%Y-%m-%dT%H:%M:%SZ' "$published" +%s) ))
            if [ "$age" -gt 21600 ]; then
                echo "$tag has no $arch zip $((age / 3600)) hours after it was published" >&2
                exit 1
            fi
            echo "$tag has no $arch zip yet; leaving the cask as it is"
            exit 0
            ;;
    esac
done

sha() {
    curl -fsSL "https://github.com/$repo/releases/download/$tag/Pi-GPUI-$version-$1.zip" \
        | shasum -a 256 | cut -d' ' -f1
}
arm=$(sha aarch64)
intel=$(sha x86_64)

cat > Casks/pi-gpui.rb.new <<CASK
cask "pi-gpui" do
  arch arm: "aarch64", intel: "x86_64"

  version "$version"
  sha256 arm:   "$arm",
         intel: "$intel"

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
CASK

if cmp -s Casks/pi-gpui.rb.new Casks/pi-gpui.rb; then
    rm Casks/pi-gpui.rb.new
    echo "Already at $version"
else
    mv Casks/pi-gpui.rb.new Casks/pi-gpui.rb
    echo "updated to $version"
fi
