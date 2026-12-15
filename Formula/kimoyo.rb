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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.20/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "cf0cf6841b2e70cdd0f556e95b3f672af73179ec57b8a22ec5780b75c33ae7de"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.20/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6cb8b8cbc185ca8efd856c06dcd47e7690f55de8a228c142460c23e43ee13c40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.20/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5c629bef679899c866031bc00bbcef13d76695eaf0ef71678977dcd9e6f2f265"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.20/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5dae92ed8900c601e74b82e60a12cd40e7fcae955871f2f73589a4c0f716998c"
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
