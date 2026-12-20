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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.17/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5d865b23682ec3082a3bdd16a3ba16cb3d71666818b36b6a1bd9ad1d0a4b44a6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.17/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "db0d0e93154c009fd7af1be1367aa835ce1fcbec7d52b9fc29c8f9f67965e9b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.17/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c60c9824ecb381b81fda459279703e4fc2226b8d693c848abf89950c76242f7f"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.17/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9cd4de28e23bfc9799cc12125ad4a5c8963bec4c960306b2364075d956e8b75b"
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
