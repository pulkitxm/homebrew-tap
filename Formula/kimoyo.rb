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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.17/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c20763123d058d59fbd3663c49ccd13a99e8fa9c27dfd3ac3e477840a3cf88a2"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.17/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0dd27b4eef4178c26cd2cf0aed9a840a861060402f4796d50cf404bd268c745e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.17/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "066ba00135987b1aece1154eb39ecffe1ec4d9f88677c7bd0a0e2389c44a6e27"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.17/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9e0e40416552ebf6fd91b978c6da0fbfd4564f53002fd6778a5eba177ecf58fe"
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
