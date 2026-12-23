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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.39/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "963b3771c7b9156a0099bfc97d7c0a833f0b6f7d03913f72ffa1a8f2dd2b7014"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.39/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "7214a81458e5e46aa96be6801ea4184c4696a547d0395022412b92d5aa6802e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.39/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "160f4f3cce96e0a64d0d4360a46046beb5b10f5df85b8cc6ec8b6cb96b6db78f"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.39/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4c26c0ae36d29fea064c578c1f7e6d37938993c63cd239d60ec000f38de746ee"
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
