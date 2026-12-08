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
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.1/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "dc692a1306a7706248701100a0e5df1c8587d42a5c7266bcd41fe211fe829b59"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.1/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "5bb864c5fec578f99c08a7d067949289e403bbdd7434993f98259281254d7238"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.1/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "25a2bdc5442c6d58b17c429a2e042b1ebf20bd7f672cba404c5321b0d4f86b86"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.1/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "04d6b8f1c3427a7c01f71ad38b06afa2655014d5a6b7cbdf1f054f478f49675a"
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
