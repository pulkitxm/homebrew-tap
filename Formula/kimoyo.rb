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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.29/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0ff393c6eeee8ef5ea25aec7fe3d5bc0d06f0083a6d586dc25054f1cf66917ab"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.29/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "28082751ae768e7f949f5551545bf8885a0ac1163839458425fa7c2ebcafbd14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.29/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5fc6be4d36bca7057e4d0e9d21175256988b1183d54063bdbe9df8c97b2330eb"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.29/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e5038c83791335efd17180292310bab64a101318c9372a2275006544007266bd"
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
