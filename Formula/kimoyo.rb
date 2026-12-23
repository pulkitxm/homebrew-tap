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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.34/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8ee783cc1aa31345317dad45963af4c505c385ade32f2cc54aaa31b64dae2a29"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.34/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "94efa844d324d899992cb105bb87858634f2dfc3b55f2842bd60c060aa1f0553"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.34/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "455f7b958b5493381bda0fdd80eebf65f6c5a2f0e5a3916211e9c16491aba02a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.34/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "abd777a364a343c550e0dbebba602d1d22bca1f554230aabc822b1a109aef007"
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
