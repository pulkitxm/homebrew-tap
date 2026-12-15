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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.25/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "294597140eb8ea76278bf7a726a7ccb0b28b6f9ad21b4db91cac070dbfd062e0"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.25/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e2c4177e2511562ddf9ae308eb06cf216b4706dca019e47b59bac40c87a0b730"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.25/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e52387e89a83b3bda984c3430cf254ae4a5320174c76114888ec598652d962f4"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.25/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "57c3e2d904975709a777a5f92fa5f15300acac1a4114f77cae6f7d29409f5f30"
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
