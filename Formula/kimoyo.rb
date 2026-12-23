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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.40/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9629bb83a536901d6cdf495dd67cf8018e6cc102585f66ff90fb4819c5909bae"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.40/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "49fd7d33658ecfaa4f37f22c33a369f337b20eaa2cc0ccd832d0a24b358ac888"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.40/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8b83bd84be29fffd4098eb68017d669e6ed105636775d2e454896f121cb2892a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.40/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3b5724cdd21622bd7466513e446028290dd62c8f5f0b72e959cf75f466d3f02d"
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
