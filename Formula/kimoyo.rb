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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.24/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e915d79c5690397875caa9372b09025ad4580ce53b612020e091d33a52523661"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.24/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "30fa17cfe652002793606632ce60399ab046265f02e7398b6fe81caa2cbe33aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.24/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "524c0193d80898601a45b51e2ccf696ff6ee1a9880e288624f277b34aef8212e"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.24/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a07ad571e46621a98c962a2cda7616c6277778260fb340f9204082081af2fb7c"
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
