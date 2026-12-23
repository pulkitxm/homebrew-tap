class Kimoyo < Formula
  desc "Hundreds of file, image, PDF, audio and data tools with an MCP server"
  homepage "https://kimoyo.pulkit.page"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.38/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "897c3039d4fbe975ac2311281fbbd7eff6fb4022fd14d7c3894ed6988c3637ca"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.38/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "46180a686678bfd9cd9d0c3ce1791eb3d0e9b5d0dd919daabd203ae0a841088a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.38/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9494a95f801d0402d6523e7006e5cd1f3f69a6ea65e466a9d6d25a1dc7e5f601"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.38/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d88ca36038c417e84319e130c5ade95811278bf7c354cfe56cd60339514cbcd1"
    end
  end

  def install
    bin.install "kimoyo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kimoyo --version")
    assert_equal "hello-world", pipe_output("#{bin}/kimoyo kebab-case", "Hello World").strip
  end
end
