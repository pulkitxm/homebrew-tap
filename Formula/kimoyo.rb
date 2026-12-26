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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.51/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4100a3623db097cf2f903667cd9589a187d348fe61d5c34f3682d8e69e610ce6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.51/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6c60a193c7999c6a46b9a98a5abf33794e7615c4c4359258ed1b0fae2b07e550"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.51/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "053f2ec065bcbf8f953450205a5411c9cb4b7c6aa7c04d83999b0a18ec1978be"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.51/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a6c551fa3bc7b3f6aa3ff10fa2902c84b08899790ea241d350ac6e380cf5ed37"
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
