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
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.3/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "a01a6cdab34034c2db14072890e17e884909b17cdb5f98292e4b2ef52668e118"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.3/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "654fcdc64709f9ee7cc83cb74410b24585eefd1165fe8d8959bfdd133a0be001"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.3/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "c37df2eae476987910631a38234d4283004729506618cbf1f92fbcaf36f0f351"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.3/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "f3cf4199f655f99f85855245c472992875ef9f4a0bd7cb55fc3c58895c12ad26"
    end
  end

  def install
    bin.install "rasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
