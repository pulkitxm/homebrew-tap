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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.26/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "24261336f4d4b1e9524084889cdd9fee85723cc36f347059c45f8b25df65c963"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.26/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "38d86033f28d579b59fa179a2589206a034528d885973a33b9d304e176d87f61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.26/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4effd3c6125d4b8e1a17400046f91dc2a0ec103e0cd6116eeca8d22028a888d3"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.26/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1184250693fcd1289df098ca740058f34ad84976798e8c4ba51774b37069d7a7"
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
