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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.39/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "85b6603a912085471dcd3b84f93c116a14c97e8c09bb5d05dad4ed75d4cffd0a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.39/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6788a26ce9e62cff3eaa392f1cb9fa567a71cda10f7448d3e5099a1b25688fa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.39/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3fe43480a7557896cc88080e4b7163d00b9525f6e38cc8f312fd200b72d8704b"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.39/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d7cf06df5714ca86edc7379af46be8ce9602574050b02f0439c8a87b52b874c3"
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
