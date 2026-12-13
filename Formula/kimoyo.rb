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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.4/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a467b7b149bfa97a4abc84ef71d469a7aa66760e7368017790dd6b6f39749522"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.4/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4623afd21472856f645e4759e00e8a0ffb05827618377d4c6af2da9d169c76c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.4/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0892fedc494867791e5506b3b88e708e95699a4c69040ee434efff6db868a665"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.4/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1a3dbc0f9e4c1ac012d89e9929ecbe94bfc7433a5c0824f485d4ad31cc06c279"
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
