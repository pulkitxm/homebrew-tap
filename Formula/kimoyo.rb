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
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.2.0/kimoyo-macos-aarch64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "e5aea8235c52a8927110f0684ff53ef009a0bd7a87c595377c2b9062f27c5e2b"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.2.0/kimoyo-macos-x86_64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "bf1151c691c1ad76083b67283c073c4fece5c1f13b7d66c008975be689219213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.2.0/kimoyo-linux-aarch64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "a62414f670a3b3306ef73380ed9a69f1aea1556b5d36d914a0b2e1e25977dd4e"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.2.0/kimoyo-linux-x86_64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "7ef473fd3ce8109917f5f55ea3f8da0ee4a6a08b9a79b76cca8f3bda4972014d"
    end
  end

  def install
    bin.install Dir["kimoyo-*"].fetch(0) => "kimoyo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kimoyo --version")
    assert_equal "hello-world", pipe_output("#{bin}/kimoyo kebab-case", "Hello World").strip
  end
end
