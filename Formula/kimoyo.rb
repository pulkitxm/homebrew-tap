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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.37/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9acafbacdd4949916f905241ddd667eca6c440fd1792a4c065068c9f249d2d71"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.37/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "69ff75294268aa8017ca4868691d1448bac9f2bd9e16f64211ec28e413fcf8d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.37/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "832cfa370016961853f8e203edbab867567f29cb3e72028e4b3d13240736634e"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.37/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bd2775b66ff48069959a0e21b0aee61b856d7be15ce5ee72609199b454f0ada7"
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
