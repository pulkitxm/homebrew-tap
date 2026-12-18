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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.5/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0a46c8ea5bb0f45a2960dede8721d564225a6626b7808ac8f5fcacb47da671b6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.5/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8ea09a70931b21c67da234c6cc12d913a258353b7237308d339bdc416211c7f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.5/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0ebcec0f8b4b9e4c8825c82645bd6f9f32fe0f6bc8af5bdd5575b1f495fef044"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.5/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "81138ac7ebdc2ac52dd0292e53392b3d8dd6e2daa218f8dde22fa0d41d3b9f10"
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
