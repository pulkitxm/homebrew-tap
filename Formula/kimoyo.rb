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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.16/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "77ada0f75a6631a607b0ccc32904dd98a46bf355aac262a8d80e29176433ba79"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.16/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8e1bcbaac5493ff87f71ee12a7852a0700ea444f260d6bc9fc764eba91b81c60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.16/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "673991c0005606be1ba13f42b3435b2e7060206b6b3c2909026236b0b6c485c8"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.16/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "7d44007f314531b4496dd47fa2899478e68fbf685164632d419bd140c56e7549"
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
