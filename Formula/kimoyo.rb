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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.44/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "19824a365c99ff79ebff1dcdf97772944a534813f001d2d6492e3e18fcd30157"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.44/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "80d9c875fef500152d53133537e81dd4506197b65c613bae5dfc16b6051673aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.44/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d5dceeb667a0b762240913521441704bc2f643c476142090ef7464836fe788c3"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.44/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9f51368218c2d43b72aa77b5af491b7ad9e2f2ef42e2469c01045fa9bdbd10aa"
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
