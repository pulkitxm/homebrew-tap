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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.46/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4eda53cfe2b2295857ea93bffa1f8ceff54e117dd282dbbe58dde3c3dd37b3af"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.46/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ff068b41959ca38b2179600f1390a4943a80c1bbba989d601d1e78435dd79d9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.46/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ae3662bc0cfbd7f8740ed2663333ba5c702d59cfc7391593e2d8ad54a2520d96"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.46/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e990956159dd4403291e3faf61f2d5b459b33b176a7bf48df35b968e87fa45b6"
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
