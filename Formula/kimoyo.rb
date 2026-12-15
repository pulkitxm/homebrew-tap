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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.38/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "517713bd4fceb1efb85080395c05289698fa3384557308309d2fc14ca1af1043"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.38/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1e80de38d9c4979ff0a8d4ac0ebc1927a49d5a27f5976e752110ed805b63270e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.38/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c79a031cd297b4615b74032b88e8265c098629e670b77568c4f49f1c0fe9aee5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.38/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "665dfee2d59517fe80275d3b7a6d6ffa53424a8924ff5aa561059f1f4d37c205"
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
