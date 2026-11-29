#!/usr/bin/env bash
# Writes Formula/tuiaux.rb for a tuiaux release, from the checksums the release publishes.
# Usage: scripts/update-formula.sh [tag]   (default: the latest release)
set -euo pipefail

repo="satisfies-labs/tuiaux"
tag="${1:-$(gh release view --repo "$repo" --json tagName --jq .tagName)}"
version="${tag##*v}"
base="https://github.com/$repo/releases/download/$tag"

sha() {
  curl -fsSL "$base/tuiaux-$1.tar.gz.sha256" | cut -d' ' -f1
}

cat > Formula/tuiaux.rb <<RUBY
class Tuiaux < Formula
  desc "Your CI pipelines, live in your terminal: GitHub Actions and GitLab CI in one TUI"
  homepage "https://satisfies-labs.github.io/tuiaux-docs/"
  version "$version"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/tuiaux-darwin-arm64.tar.gz"
      sha256 "$(sha darwin-arm64)"
    end
    on_intel do
      url "$base/tuiaux-darwin-x64.tar.gz"
      sha256 "$(sha darwin-x64)"
    end
  end

  on_linux do
    on_arm do
      url "$base/tuiaux-linux-arm64.tar.gz"
      sha256 "$(sha linux-arm64)"
    end
    on_intel do
      url "$base/tuiaux-linux-x64.tar.gz"
      sha256 "$(sha linux-x64)"
    end
  end

  def install
    bin.install "tuiaux"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tuiaux --version").strip
  end
end
RUBY

echo "Formula/tuiaux.rb → $version"
