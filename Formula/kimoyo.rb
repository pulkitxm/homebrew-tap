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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.2/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "2aa9c2329c9b2dfa9fcf10d386a04662fbf820fcce0eeb0a34a9701f3b5a3ed1"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.2/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a3180fc2d764b1b4294fae4d2e1f8c3152d7547b9a03bbdd9c873fae1265b055"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.2/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "361677a3a4b3b42b59cf8323553844962d1abe9139a8c20c43118dc8a043a4c7"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.2/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5a999baea9575e902cc8372f2d8cae6a38d234d26dbf772c5be88e3d5fbf40c9"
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
