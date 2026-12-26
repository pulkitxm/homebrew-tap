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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.48/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e87c226f6de92bf651e4c8f1863a949c652f200a1b690f81ac8fa97899bbd440"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.48/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a2f987ffbb0a4713fb06b8230972d424568c9eb624e7def0926fe5ef315f9579"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.48/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "929f896d7d998b02feac6bcbf0a37a5686e7873c24987911d18568d1da97baee"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.48/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "83b2c147b15c6d63181c8b8b7547dc949719715a11e681e4dbf4a801ca2b24e7"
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
