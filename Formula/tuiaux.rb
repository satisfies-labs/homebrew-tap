class Tuiaux < Formula
  desc "Your CI pipelines, live in your terminal: GitHub Actions and GitLab CI in one TUI"
  homepage "https://satisfies-labs.github.io/tuiaux-docs/"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/satisfies-labs/tuiaux/releases/download/tuiaux-v1.0.0/tuiaux-darwin-arm64.tar.gz"
      sha256 "5dc5d31e8dbc5add07a038c256d7bc89e0e26426accd706b452f158b9690afbb"
    end
    on_intel do
      url "https://github.com/satisfies-labs/tuiaux/releases/download/tuiaux-v1.0.0/tuiaux-darwin-x64.tar.gz"
      sha256 "050c95b1d80628637207162a23a31aa7a239d113a2c30387052b703aefe00ab6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/satisfies-labs/tuiaux/releases/download/tuiaux-v1.0.0/tuiaux-linux-arm64.tar.gz"
      sha256 "05a09a5fb79d6f3f840867304e1034c3d8e690ea56915567064e6c7efa10c979"
    end
    on_intel do
      url "https://github.com/satisfies-labs/tuiaux/releases/download/tuiaux-v1.0.0/tuiaux-linux-x64.tar.gz"
      sha256 "b483301f8cecd873db5d6fffc1fd108dad3e3789c18eb9e4eafbf73d3bf0e6a3"
    end
  end

  def install
    bin.install "tuiaux"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tuiaux --version").strip
  end
end
