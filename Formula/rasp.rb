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
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.2/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "a038474191aa673707bbe4909dfebf92569e6e0b5ce324247f079aac42ed76ec"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.2/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "8c14a39fda74a1df517d6c0dd0c9f25b93f4caeaad09d1ee0195e895d6f71ba8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.2/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "da996c2f2dc09bdf6a17a84aecf109108d17fb1657c7b044895d94e585bda9eb"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.2/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "e2b2816bf91c489a3f88355dce43a366c17e7caa078852d1d94da489fb802b00"
    end
  end

  def install
    bin.install "rasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
