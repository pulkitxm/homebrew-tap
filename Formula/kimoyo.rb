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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.1/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f31a2a2dd569f3b69971b4763c4dde16b44938d0248731555b1f7797275615f3"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.1/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5783edc7514d1c6846183d6305e664c547a6636ad51943b3e34ee48c772333bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.1/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "72047e906c9a223750398915a7d791dbce9dfe3b74460c192725fbb831727996"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.1/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "155767a4ea678f01b9627adc523c9df139d33b7e58c690462dd99af00aea2dc7"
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
