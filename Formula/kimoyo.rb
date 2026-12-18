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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.14/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "af5178d183dc037fd527d25c58237db6dbb0ba8b6c19cf63d3e59827a4297186"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.14/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8a9ae78a45c9b929eb8187bbe87db22749f55cd87f771630d1a72f233237e32c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.14/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1e06b73d721616d3bb8c7b1065ae99362e06a49b695b4256770322036453765c"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.14/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "04c614fc97b1e945e2f3f4cee2b094bc66289cec2ecf0af9a5ac9baa97cee2e7"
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
