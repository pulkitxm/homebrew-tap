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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.43/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9e3ba973e206d9970640d98d41b1c705024f824adbd8dadfddd98e2d2bf04b56"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.43/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "953fa8a0d146e470f16df150225d52dced9c21b2fd336df753ddd4ffa5adcc03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.43/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "79c34f9a40c6811be44fc6394db1b5895477c69bf180c0854f41e3ab01e76cea"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.43/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1be1fb50cf000650785e8f3aeba8588678c48dd856c0fe00f3c1c7f892ddd017"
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
