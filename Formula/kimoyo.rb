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
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.0/kimoyo-macos-aarch64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "fc8784fd6d72c78001338f67cc566f10f24e56132f1aee60dc95cfce15ee3320"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.0/kimoyo-macos-x86_64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "147c1a4745123035c587a3b8a293e1050f6aa9f7337ff01e61a7eab66021357c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.0/kimoyo-linux-aarch64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "61fe7affeea6ad0151b6524ae7851697122c2f97e3ca594b8e2d7e3995b9a80f"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.0/kimoyo-linux-x86_64",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "7c17d80492c58e0a5e492551893406154863c8befebd47386f97c308bffb87a7"
    end
  end

  def install
    bin.install Dir["kimoyo-*"].fetch(0) => "kimoyo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kimoyo --version")
    assert_equal "hello-world", pipe_output("#{bin}/kimoyo kebab-case", "Hello World").strip
  end
end
