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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.5.0/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "500d1e69667beb12fd82f73abba530332c86b7db402af3a40642aeb9d3429ca5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.5.0/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4948bff5c206d140b2f088e836706dcccd21e8ff2bca37b145780c8053b3380b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.5.0/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "49b4ae943abbd40cce21c41ed3dbe2dba5f310bdfabdea2f8f80f1989a1ef1cd"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.5.0/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f02a4163e3b8d0f29257983447befeda39123e33d5a8c12cddd6349fb37d15be"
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
