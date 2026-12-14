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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.15/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ce12e5ef762cb8301ed89204c56d7bc508c7b5b8040bc17d2a6d9746b2671aef"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.15/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "552fce2f79af84e1abe3e15df39e47d48bed1d1d250eb0803de232dbea9213b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.15/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4ee82af5a98f14a30ab44c333b5f42dfd754bcd086ac917daf4772ac2a54cbd6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.15/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "859f3c3d0a8fde898a2109d1d2f2674e2d4bc6357a2f3f6f68ebad55aaa42515"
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
