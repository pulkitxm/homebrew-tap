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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.52/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "32b019a1e49c5ddab8e56d949a48a309d114f23a4651a14ef94d7ca2dbf9eea0"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.52/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "13243d8b38dd6f91b62b9e135f50fae6feaf1553791259dafea0034d84c41352"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.52/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "15812b0e3b9a5e31b2d003656701347636765ca55e83909eb17cbc8be78da51d"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.52/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9ef72f7b22372f4ed73ad2884972a66e0f91f6ddb291ea45b6c2475f0e059295"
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
