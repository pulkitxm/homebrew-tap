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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.48/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ff22d2a5f6da0348357e48d997cc7fb4b304d8310634f19649da50b74b4afa2b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.48/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f822c2b96b5bbfff659c96dbe53977b498700c903ca75e26e4d0002f481da091"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.48/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "72372b072f8b78eb8730348fcedce84dd4a18cc5108dd6582f7cd5d0751179aa"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.48/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ff586030a183f2f7c5f083f81e4f73c1416ea5e3cac535ab6d5e84b20200cc88"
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
