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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.7/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d601b7be74abc73eba3ff934f3c3ed82fad47de3c66ce736b8f8f370671d18d6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.7/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1741f894795ad306f88568124757d150b9f6cc1d732f853b95f0e520b8a16a55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.7/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b579f29e6840416d4bbc86029a71ee971a52eb8dcc5a651af8be5971213dd07a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.7/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c5ae2895d9e9396d0fd2175641e537fb13d6375dff05b5ba7d51fadcbaa89b28"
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
