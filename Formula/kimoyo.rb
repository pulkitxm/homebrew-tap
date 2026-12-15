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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.33/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "27b30ed4342764e8367eaee0add295687a000d312497827a5dfe347a887eab91"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.33/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "01d816d9d62b26c4af2ec7e8a8f24a931d772e4522ccce79b8310dbaa03ebc8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.33/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f1126549a1006e06d506095ced77b09f67238d8a31ec01a35724b0f8469c401d"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.33/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b9acf26d6b076a7abc0dbe8e9d314ca2cdcc57ea8e89807d28f3b94792109b79"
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
