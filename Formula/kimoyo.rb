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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.44/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e7db8c68a3cefb98960cebd5eef0ef84ecdb8db4962fb152ddfa31a16b806215"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.44/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "53a991147f4e4600acb70807787cd8158266677c9968bdc7346a0678ff1eac56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.44/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5e906554e7e494451d2de7443d30f5ca64a8ea14b6cdd1254a4e26d951a20146"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.44/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4213b1e50b54989b27bc7ea88f44eab01cea1c7bbd6c41de6c542bcfc689a18d"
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
