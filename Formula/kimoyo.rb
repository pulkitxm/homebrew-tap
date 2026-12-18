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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.9/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c2fe4b4e9c2c6c9e4c6cf1c162f8c2d62262806f32b04e733196483d5aba7d71"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.9/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "223ad20419d2ba082d7e75d1336eaef42175e32fd73926fa883b2e6e25886489"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.9/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "fa066b3eb3ec769450a2bd1672cd5c5a32272724a765719c6b3befea9e66e517"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.9/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bb1ee25ae938599b74d85b672ffe69cf526cc151b57a89c80ce1a7f565d3667b"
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
