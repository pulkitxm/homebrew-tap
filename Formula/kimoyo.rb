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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.3/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "21f7bf78a81fdae139cca76ca19e97305e93b88a226f62862c3c30ee77501fe6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.3/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "449b8b828262825704304c6af365ded1bb98a4e33425f060111a6ce95cd9efd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.3/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3aadf85a001bd626b303bd470ecd7400076d6818fe4df182da9f13751086be7f"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.3/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "17efc567b322cbcc8d203efccd372fe8e7edd265fc32ab034f5804c8134f918c"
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
