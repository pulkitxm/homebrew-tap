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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.50/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "84767274af1da306ea796ce6d746b9b53cfdfd52b8ee744f092b4df54d3e558b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.50/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8f722e49c46c313e5f2b670d455590928e834172dadcd7ad2f98085e9f00ab43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.50/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "42b830c773be053eaa1cd96ac1be9d9eaea3d40c71d43cd4e1b2d8831124221a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.50/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a67a614ba6d8e7080bdde245cad0913e6aa88a4eadcc6cc98a441704c8e6b8c1"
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
