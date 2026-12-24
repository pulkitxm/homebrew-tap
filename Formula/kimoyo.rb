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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.47/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "30a192aef25ca22e3689ff9aeb45b1209db6e82cfd23dd6758466b14d7879987"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.47/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "226934ae73e5cfcc2e9e3619a17602e61001c6f5b008a9794ffba36a5a0a2e95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.47/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a2bbba13264b09cc32edb5150ae06fd697e0e2e7421a9d56d571149c2ab13944"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.47/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3036e462b2a4a9d48fb09c69404d50ba92f2a439352f0322d090640d6920a57a"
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
