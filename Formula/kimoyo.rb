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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.20/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b1eb2ed435d0a29217b2d62feaaa6497f7c98707a2ca6470a2d7e3c7b31cf0b4"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.20/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d8fa6bcdc7c5cec58fe67e60a08843b44e84767081b01835d52febbc56c700df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.20/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6f8d0f393fa01e31d11613aaca65a2c55cdbb2421ce86080b8f9aa6b340257c4"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.20/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "24181ea276e5d228e46f5ad1431f4a1557c35ef91b858e5d145621917e84ff99"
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
