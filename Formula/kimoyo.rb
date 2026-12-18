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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.11/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "77fe3fc9dae10d4822e03ad6bcf1abadcba741140b64fc1dd3a2c6327cb1422a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.11/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1555eadbf32466d0ba63cbeb9b55edf5de3ab8787d9078b54a516dfe51381d89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.11/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b1e8d34a670e4a94196e8fa017150d25f9d563622d9963ba66b0e2f25b4063ff"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.11/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c564e1f592b219a35a6f3f5794b28fe081d1bc99667efcccec8689c6d4f3d813"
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
