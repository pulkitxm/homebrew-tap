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
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.2/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "ead583c78131d9adbb4239562870adfac6fe02805e81f6dd6b6726b5bf7083a3"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.2/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "8a63e16b876610797acaa43531204b22f438763623ed16ba755c3f607ecf0785"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.2/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "111772bfed9dd0510a988ffda389d68bbf817d01ff4187d3bc8c2554f7376e68"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.3.2/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "e260e0ccbe5aef371b0ed4500d83578e025706b5e49b58f3c1e7d08aef3e7b04"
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
