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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.13/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "fd433e751dbf779aa91e83dfa7b9ffb1479dd51d9ebbd0e68c3d9127032b4800"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.13/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "47623917a4c60a6dd762bc47300c9c857a0a0899f147a63be80bf2bd4ee80c73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.13/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5105c06b228ae51f2a0e9da5659b0f8e548260cad7966106fa2bffeffc270113"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.13/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f83afc33db2d11ca8f1e69fa4e104c3377901d0f9ac3a216cdf15b61013e39a6"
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
