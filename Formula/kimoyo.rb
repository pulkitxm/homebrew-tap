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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.21/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e2b4bd35c96a0a9419d6e2c84779f52c7971b7c9cb5f7e4201305feb0b57e5fa"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.21/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a370005fdc0af7f45e64368b34c05b3277edc8e70720b0024bacadb185e06dd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.21/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4bb27cf9025e8fd130a97ec350d918174fd3e0e12fde53d9cd7329ffad2f5e05"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.21/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5c2606f5e0e14efa5f4e32e13f509ee80e15dd759eb0603262d1877f78a0b4bc"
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
