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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.53/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "14ccb345927a6dc6e540ee94039bbb8aa69e15680377c3d1783e8653b104f73b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.53/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1a7656d526077304ce6e6c8ea89d57187ea41795350c1a936331d2be78b7a3c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.53/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "01be10f92744c0cc61a1468e501b9a4a144205254ef67318115a679a4a45bdec"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.53/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a492b8af2878e8607a47459917e1e5170ae451739dba3bf6f9ae3fe237ffc66a"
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
