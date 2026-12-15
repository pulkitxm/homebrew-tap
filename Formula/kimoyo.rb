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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.28/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ba4ea6943af22bbb860c039c5bae09cb64c76b79fca1e87838ec86dcbf7a88b8"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.28/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "faf124d87d68148a9cfa48e840f984550a5909e806cec469b8d62cf63a28b940"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.28/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "353d8e765d8f4ab3165d93fd82fc8d1cbbcd0a4462aa73922d62350afa8983eb"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.28/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bdcb634e4cdf8a8d95330a18280d12a17fa669a216371ffce593253b30e21397"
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
