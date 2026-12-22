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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.27/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d96d45fdae4c6d6e4076d3dc866d840d66f500d0a9c0da1c61c687a441b5ad3e"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.27/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "2d2c6270d49172ec816864d1dadf3718fb431951c1b8135a571ca32536f20706"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.27/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6bb1898ff629a636b94083bc0cc671d747a71175042d16d58f64cd1080d004ea"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.27/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e8df9ce9e8e0fdc2ef7efafc7176fe5e4a73e3616e703eb77ff4288bef4f7c8c"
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
