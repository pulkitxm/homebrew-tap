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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.33/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a097b4c45082f65348cdfdf53ef6b78537733181ca130a25a911cc26dff4563c"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.33/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "f555a969ec9c05f4592a16e5f6ae03c9084ccc4b4ea256fe9e6665621d9fdf4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.33/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "bb5c649302611470ffc6b38b3c0257af0c7f30c47bb76ae981cefa745d1354e2"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.33/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8c341fd698c563275fb6366b5ad027f485556fa4d07baf292e26ce183807cc71"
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
