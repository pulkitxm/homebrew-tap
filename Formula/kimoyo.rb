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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.13/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1e28c6f90d5d0cab1ccad86ee05585cf3470236b2070cd52b44945add58e0563"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.13/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "eb4f731b967f4667cbf4917acfb012a6ff7e37f2e37a9557bc9e6961e6d7b2ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.13/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "72edd9edd3fae2d821bfff66077738490073b35b0db657941d24f4181b6c27db"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.13/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "56c107c68ddb9bf612691d06f01860c5d7833db43b5dc96c231a77c01359abd3"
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
