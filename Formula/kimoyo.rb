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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.15/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bfbacdd96af6684eca7bd64e0326c65c361f573699a61ca8f3298f2ec480d7c7"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.15/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "591d892668c3c7712fecd7c7e9e75b8a244f951fcdc2cd94baca2c90adf44111"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.15/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c7a80ba5a310664764dd4e234b9080da2cb3687cd4695037544025dff78cd117"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.15/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3d3434b8ac61121c2e9ac50fca1a265651854035f85297da4d1ebf013c6ee098"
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
