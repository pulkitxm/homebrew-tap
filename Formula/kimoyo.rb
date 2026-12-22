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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.28/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a21b28c5d49e01bfbe005a275f409b5ef693b1f5c1192bf4e8bf113d8b049577"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.28/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "176ce5641e8efeeb007eda024526a8c8c6fd417a802641113c988efacbcc2173"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.28/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "999b816e4c6b330ac33ba6f3bf5247e560d721c82595ff209b7d86f5c119d6b7"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.28/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "eb2cabca064365452ba06e5a9f0588acc5cada997d7872556b9569a6852d86ba"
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
