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
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.5/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "578dfceb554902cddc48315113c42b3e698303597c5199fc85df1e64f0cc5cb7"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.5/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "d8021057851f30c8405db63cf0fc6c772c39b90a2158c55d5b1bd8b3b77e6b57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.5/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "c73b29288355d4e1a39b5b5d9ea784fea77161baaa25f4d5967e17f5686177a2"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.5/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "ad9c5f3072300ff4b806693f3070fc1723f288337e5dffe32d56c5c6f8d0736b"
    end
  end

  def install
    bin.install "rasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
