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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.25/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "83a8072c5971c59bc0644ec5ca2f87ea48c74b8ca0a3053c36ad3269d9f733e1"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.25/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f63ad7dba03064412f84dadfaa7f065e267e4b4fead6c99cda518765168dad66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.25/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "00c91091be7abdc784c97d70939f86911011958fd864d3cab7f4ac1648ac9aee"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.25/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6f3c35cd4e43da4ed53b2f71dbf364ba7c47bbfc03fd79992aae46d61a67c33a"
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
