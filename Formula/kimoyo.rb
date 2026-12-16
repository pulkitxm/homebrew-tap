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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.41/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "2caf51a4c3a55d2beec09351552aef19f1ac551eb2d9009adff3486ad174c6c5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.41/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "69ba8caf3ae151485599b1c0e5933ed19620f48302c539e5ce02c589189e9c5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.41/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ecc48a806fd07672e0953d6c1507336a625bbb48bebaca64845dd81d86a403df"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.41/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8e95eab32f466c4b18dda3588979090e28fdf6b4256625ffe5e2427135223bad"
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
