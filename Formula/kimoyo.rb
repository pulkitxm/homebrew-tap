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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.23/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e0046e8bd05d12501450ea7724ce703b39600bc98bfda00f58fa083f17b147a6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.23/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "dec0055326682dbc358b55a3001aacd5a9a9b9bf7f58b6fa06363b5aabe06852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.23/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "64f6b71d45a1dee1834ff6aea3dad9092db29023d3a1f272741f9c2bca3a186b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.23/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1163d83ae380baa25b04fba264e2518fcb08d3cbaae82f482234b5d51316bdc7"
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
