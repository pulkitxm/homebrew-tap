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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.4/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "fb45e51f3a25d84e8562a80830930544191b7ff3277cd6c99cf860b5944358ef"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.4/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bc5862cb05eb3b0778c314ce1301a8734cb5872fafb7298c847604ba1c7c3cc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.4/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0b32d287d7e9df090079189b76e123222ad2ecaff2a4913b2ee3df3780542984"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.4/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "19df13a226b20ffc3084603db6102fcc9f41c9bb026be3db4c46de9e6635c9ca"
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
