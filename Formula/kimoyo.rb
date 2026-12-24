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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.45/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a53a88079a43579b86f87352b77b5fcba9fff41677fe8dc8c9493a324a1c5ddf"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.45/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0b7b73eb8ac6c22670b2a9bbf9f8dcf921ba5b0cf6fdf34259c68ea434985560"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.45/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "2c9d6955f5bc9c1f4cc67dc7deb892a5185d8be34ecce4e042cfdca51637976f"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.45/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "7b3c4305b1f3b4f5fb33ed6b52ede45134cff9d800c4f5b9438138ac88bc2492"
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
