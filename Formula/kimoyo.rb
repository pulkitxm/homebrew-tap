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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.23/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6c1fba9bef346e29fafbb7a6c521c1dc817749ff63b86f55536f75aaec7d7b1d"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.23/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "85f95fb493752014cd28d2c2b0d7e06b0d1f04edc76470545d9d92aa35895aca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.23/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f95ffff3c0be9e9e9166ce57e6c4016ff9c9df2c81e40d33c495195d04fa84e1"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.23/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "df76342f1a153226e3f509849a2eebd4bda22e10da9f6c9aff321ee617f64f89"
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
