class Rasp < Formula
  desc "Policy checks, formatters, linters and type checkers in one fast binary"
  homepage "https://rasp.pulkit.page"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.6/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "3561bbf04b772c57f1653480c775cce97b6f29b5f07c43f1bc403623d060c103"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.6/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "65e227b3ceba05fad1ef0664c03edb121741cfaf6f764da9cfe7eb4d08b65b20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.6/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "af2283731a4b8f1d6053febe592dd33ea13754b46085dc34ccaace9c4f7e8b6f"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.6/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "d1b9bcd48ab251a71dcd914b608a964323cc849b26fdf47b4f17be4eb9339d9d"
    end
  end

  def install
    bin.install "rasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
