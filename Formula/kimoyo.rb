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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.46/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ab2590833f1acba72b1e51613d74169a5ec597ef4af5fcd805832f0e471376a4"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.46/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bf81eacd44f34033b97a98e7e06171678439d845b14321d262c6c65c418a0c5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.46/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5f80f4675f6756184eae7e0c647dd11e1c7d945f49b8a0872ac7e848a295b055"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.46/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "98ba08b2c1cc3667da4f7f41b01900daf95f44a2e394942ffff89dd8ff1e6da7"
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
