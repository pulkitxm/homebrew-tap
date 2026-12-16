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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.51/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ccb24a51350081e5352af59035816923ebb22a7b58a8e04ec9f7435109458b58"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.51/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "7361116e5d91aeb555e8e5d452003911f28d0b90ac0fc9f8e3b7aa6d89515013"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.51/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0d16df1dc12b93fdb12973202be56937fed357947a789775a6bb55022e89e7ac"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.51/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8e28addbdc472f335733a49b3bba44a215cc341f836e272ee0e07adc6c7e3522"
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
