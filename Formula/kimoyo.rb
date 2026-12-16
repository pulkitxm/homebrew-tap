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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.45/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8b57b408a1e18cb21e4ba11341d295ff72b86687cd735e256ac5b369c8522c94"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.45/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d0b0fcb5fd8b92b883fe7ce427315c1bcdf66dcf13e9b234f2f77f697ebf9960"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.45/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "316443eb071201f4d932f520072a8ca346712d83e7542a94d965cb7c6749a7c5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.45/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "15a8bff7958765368f02880fca53fd074abe4ad67d6318a4d58653eab4ee9582"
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
