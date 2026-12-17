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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.53/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "945775610b088d03642d09cbe26cc79ffbcb09ec02c0903fbad6e0a403b5f152"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.53/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "2d6a734861fb2fc47691e85eba96166147beb7cc8bf292a7f5cb3a8e34ca1e63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.53/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "39d7b08f95b2b3d695ee4a6983152997a235fe53ecca10c4872e35d1ca15617b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.53/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "82c4f1a23da37a026416a594bba32e6192592be230ab32b75f15331a7aceb8ee"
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
