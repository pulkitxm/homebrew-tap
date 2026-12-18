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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.8/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "82612a520ca1c90e7a988188a636a5167d35e8d1e4610f89ec5dd4e6ec974123"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.8/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9fd417eccc25866d8ab4e9e3938a70d62ca0cc29c20c88e45cb1a3094b0e83f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.8/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "56f1d79ed123e3d78b6e4b816c54407a7d30b17adb673e11b990ce66659d642e"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.8/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "dc629314547028f4ad20305a8f9c229c15a2c9c1a19abddddfde43bef4053fbd"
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
