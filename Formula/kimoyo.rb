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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.35/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5b370147a0e970733ba4301536ace91edb42f952a588f8646d7d0b5d1f956727"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.35/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4a96a7d7bd116445f8c80a9a3a78288e2c036c6cf8d307ae13b70449e9edb6bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.35/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "650a95b7bfec37f1f0b6aa72108f0867261ecbb16d336b7064bdcb002ad5feef"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.35/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e086bc0bd025c3c25de618cf2a7e28f4f621ed7f642639140cea12e0fd83a726"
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
