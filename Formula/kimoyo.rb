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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.41/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "480d15bfb62cb2996c0a6752f4e79a9a44d47d064c31bf6538bd9ae5d019eef3"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.41/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ca1418b7243af8cf0c30cefb5858bb14fefa41e507da07dc2f8857bfa492da61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.41/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9f048f006c426497b4d05639922a2abd3543dd3e83e1768394fd273996f01de6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.41/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "89c9129474453a5a743b7d5a313ce28004d3a48319fd1bc9395bf92b4e72f8d6"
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
