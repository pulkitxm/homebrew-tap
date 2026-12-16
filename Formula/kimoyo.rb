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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.43/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "352237d61cabcb5e226d0dde73e044a38abe22c8af84c4605be34b6f2d853738"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.43/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d47db4ff483a073fdd8b7ff52497112fc61379f29601c926bf4616b1fa276241"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.43/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "eaaa2d0127efc2fbea8648a86a575763dbeee0ae8f2c8fafbea24047e5fd1d08"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.43/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "498a798284d86288389958827efe2b9761904f92ba4da35c96c4a810878387cd"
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
