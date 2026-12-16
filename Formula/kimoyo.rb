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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.42/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "adfdd3824f7fe27f015a733e4f176b535826d8b80525b227ee13be09264bd86c"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.42/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "40685f7f4211969c800800a88a34152309a6985152eff8e643744cc802e75232"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.42/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0ec7c9db195a471d57d0e46f8ada212b04c7bfd8286ef0aa0c2b065e572292a5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.42/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "9eb36cc6ae31f8824c749f57793af09f221d30500b7cc1fdddbdcd2180d60f06"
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
