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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.52/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "780c6c39a247da64ee88a1a59cfca07556096a8de7c551b6fb78e2769189cf2b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.52/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ffd7bfb72b47ceee0453d67622d272523fe442882afe9c1062bb8b8cd67a3ea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.52/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b66b6d2694241673adb54cb62aa7807ba84a6be8230ba20fb98a87cabaa27c87"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.52/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9370f8992530ad99e7680f145ae0d0e64c7ac62663875fdff3b2c6e1585303bd"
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
