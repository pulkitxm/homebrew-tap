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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.2/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "418185724c22b78c89dc28aea274cae934159d49ea8c0653b7a04133d67ce4d9"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.2/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "073fca6690c94fe2bc6adc70f0b06115838f011b4eb3ed892bd8669144b7240c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.2/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e27e0c1c2eb55b457e341a2cb8b2d6139c35c9045740aa4c4d236c341ad825c5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.2/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "00197282603ac8ebd732c23894827f9f6fc6f2031880dd1a55bf80837907c6ea"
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
