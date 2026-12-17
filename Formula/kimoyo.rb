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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.54/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0a9a363be9751886d5625d93135e198089a0ea1d5dbced03c957c0ae52f0c353"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.54/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "290641e72904509822166b89df0881ef4e85bc5d8336ed91190413fb92754b6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.54/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c8c152f0b716434000dc0b23c4fc320cdfeafe7ba106b98e3fa096ec7c61f943"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.54/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1c2b652f03b82910bf33d7fbd37c1477c0ea3c9e9e06c296bc9dd4e6fcd1275f"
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
