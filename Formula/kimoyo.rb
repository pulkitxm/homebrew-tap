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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.6/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a77e6385bd2401283a716100239a1dcfde419a7e3531634b9cec90c3913b5fef"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.6/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "57d7f2effb18157a9c8ecb9752ead5ebae3dbc985f888929ff4ab909b3fdf229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.6/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "72d0e80747c63ef7753cac4b81b87f7b7b8731ec675eb6ab00f3335fbd1d78ee"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.6/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "77d1bf56f6bf75cfe61289d23996714c7a49c5636b6c94ef99a2af4d0b3a0bcf"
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
