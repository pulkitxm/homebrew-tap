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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.36/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "ac5f08a90b39c4c5f1401887a9ab0c1bb47a81f7bc7c39ee596f620413cc09b5"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.36/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "49ba4da437a11cd1ea2f081fe188eb47271bb94998a965845f7cb566a39d832f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.36/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "43ff79aab5f56a7bde27b2618244689a3bff4eba574cad5532fd999de1d65d4c"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.36/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d994ca364846f6ed60907bd4298ec5ba85da19b94e2f8f7f6ff5ec3545a9e51e"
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
