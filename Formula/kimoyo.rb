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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.18/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d436a9f44c4b0cfdcf9dc2fafff358b108b911524a508ebb724bf5501239b82c"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.18/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "dff6f1ed10d4a23b305d0e251a0d11bf8d08b68cbbe3199f3771e13fab432183"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.18/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "defa12e611281b6d338f31e97d86f40a13b2e42d906506cf896476d9ff4de1ae"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.18/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8cc078399d3b654321345dabcb7646bbbab262e7457bf9a3fa61487aed4c6d66"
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
