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
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.4.0/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "c5e44520f36bc2bd078155ebc5f451b14a942f67119881997eaff9c13733a2cd"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.4.0/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "6262d1e0febf1b1689165b1789bc72374b68e02669b2178ce57f3c019574da89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.4.0/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "5011081ebc4de74551e2e23648e1caccf221a5f2894f094a05720f6b0a954a11"
    end
    on_intel do
      url "https://github.com/pulkitxm/kimoyo/releases/download/v0.4.0/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/pulkitxm/kimoyo/"
      sha256 "f610400dfa2acdd73913f3ccc6324d8f2a65de75faf714f2e808be2c3d40d237"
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
