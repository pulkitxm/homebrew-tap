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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.26/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "7a985e7a0208002e63e26c44596ef31ee1fd3e8db0aebbcd01018344bf9a9584"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.26/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6102407b8d3a62a2d5104b605bdd00d93fed3933f41bae3a83be93b013132122"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.26/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8cda1eca80ab601938fa7789c6377ba1de01951a96084af43b615bab10751f14"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.26/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "abe9c1483606622918d7eecf31f150c021d8d7d6b8a15b840caf16174aa51cae"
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
