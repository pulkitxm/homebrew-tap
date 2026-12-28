class Rasp < Formula
  desc "Policy checks, formatters and linters in one fast binary"
  homepage "https://rasp.pulkit.page"
  version "0.1.7"
  license "MIT"
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.7/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "b928031a434e0dc6b9afecf1f14c2bf85104d7bef81df158d1007059781b0dae"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.7/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "e0fc3672e912c461ee6ed42da35fa7801432b873c8de859de295274f36c6c58e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.7/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "055d69cdada75c6aec2f338227f1ffcdede49707d01e25f03c9967a7f856c0f2"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.7/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "8418f66a6e4edd31042407ee059a5927a3c580d445aa45b84c0d4bac5f3d4a57"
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
