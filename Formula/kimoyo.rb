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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.49/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "25aa9bf9419499ebcf31df35daef5fc223026f54cab0f30c7cc81cef75444468"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.49/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b611a732edc36f31ab18dd84b959f21a46f4458c26a75f6dc301ab3909df867c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.49/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c3282be9b0503a23e6690e96ec3cc892295d41c627fc57f199312516e4a5e16f"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.49/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "53af7e40e90283980c2cae0187d9788ba68d89d1e0eb42b403c9c5b59ddc9cd7"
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
