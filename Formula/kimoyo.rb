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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.54/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "66b0df5737511f3d662671acdda1e7abbf3a6a27e481157d4c5042bea651c19e"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.54/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "fbb1cc1aa989a76edafa95c4b05b6f9e3e3de87e75933c06c0e37074a7d41e5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.54/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8c713e73f428e01565fa654ccf3947929d8c87ffd0173eabab07b139c7c43d4b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.54/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "fcd3552ea8129f69f2f906b0ebae5d071aa34c86f3ca5abd6fb07012d9620e7c"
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
