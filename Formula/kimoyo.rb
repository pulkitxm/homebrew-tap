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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.32/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "06d525e91203404b2243f8ff0c078e5a38a3b3f75f8421da5b6c4e21128df279"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.32/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bf29e62ebcf833ac7a9a20324f4c47410cde4bdd3cb2a4206734fff5e6b21cc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.32/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1a656406ac5b89173727b192491fbf8e96ed038080d2b936626ed2f328ed7ba3"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.32/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "53cf9d047314255269e908d70dc5a9db875d86c65d071f0f1162cbc5cacea52e"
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
