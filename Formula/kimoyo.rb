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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.12/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5fba16d6aef53f925f766cc0b871b0794d996741d7bf1eec2febd6a1da3b6638"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.12/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3b81f70fc3fce9ae0c08dd953bb3f5e8ea74fc4f9008243fc5dd3c9891c76c01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.12/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a96bb0aa90306bca9ae9ba76c9b21714b3e7a2a270cb13f48f40fbe71ad003ba"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.12/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "476d36ec44b8728a87fdddb30fccebfd178f0644cf7ddb563729f88e4227be8b"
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
