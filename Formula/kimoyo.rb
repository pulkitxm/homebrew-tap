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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.49/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4642405430cb065ffeea8238470266399011682dd637c4be013dd6f841a55871"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.49/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "cd30659404b560ceb7785db5662325af6ff31e3b883c96bee10cc5d7bed62adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.49/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bdb8158ea70493ab19ca81ab3865a99acfad1b9e1075dc7d562a5f91a30e7932"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.49/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c53530267d2d3248ee8c1efb2be58b76ba791d15c12ca9a3927a06f0c1e9b1b3"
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
