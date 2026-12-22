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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.30/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1dbdfce8618e23ed76cda7b1b6f27a524e1ea0013bed7bccdd077b83bd0668ee"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.30/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f49b5c73dadbfed4990f2dc85416f54569cf81b809b7177f5773fc2989c4f90c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.30/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f7c1afdbfbd48e138e1bb44659706057886188f56e648c1ee75bb6b78319b816"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.30/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4e96245f215b46517c24ee969560fa736062e1ab9eba201cf121eb8930c538b4"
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
