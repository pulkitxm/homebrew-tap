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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.40/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "eebce925c7dc8a1c4e808eee3a80f49d77576082374779d61768052278136d52"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.40/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bc5aee844cb1fce12f78ca9cd2336bde0e33ec1d1566c1dcd59128e9723efb12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.40/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "01ccb4a54b07c529b65070ced5b027189dcd0c1a262b1d84f30e0c06f00386c2"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.40/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e4fa7f997d96aa715e39da4ea544dbfa50421a8d899815098c6c0c7f4de96869"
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
