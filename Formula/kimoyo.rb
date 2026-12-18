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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.10/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "091015433d5da762a9166f5cbbcec90518badd32fe0fad4afcb4be07af6bbafb"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.10/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9dc82fa7d509605e3ca4e6574e2d4812628d2c501eb2493771ba1a4954c1ee78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.10/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b2e7505fdec0eb284f296fa567f948343023fe65da4dc5865641cecc2cbaa8d5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.10/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "81805867e4e1182e3ee0ad2dd11c21d992a5f5b45c2c85e58889d1dbd28278bc"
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
