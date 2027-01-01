class Rasp < Formula
  desc "Policy checks, formatters and linters in one fast binary"
  homepage "https://rasp.pulkit.page"
  version "0.1.9"
  license "MIT"
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.9/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "28e0f07ccf70d4c59864f7b70da8bfb17f63970b2a38f6f7b56d9917945c2c01"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.9/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "351ae1dd35ae6c08857da9db01a35ce295dffb90f1930e62294614da32d54a2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.9/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "b7a8ac22fda46706d8a23c5b60c00f516eca3f2592b1a11ed994f6fe7a31fcc0"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.9/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "2f241d3ff486c3f661c4a720d47664b7ed4bd2243b36361a40a60e7fbb1c2bae"
    end
  end

  def install
    bin.install "rasp"
    prefix.install "LICENSE", "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
