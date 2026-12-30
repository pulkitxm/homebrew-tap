class Rasp < Formula
  desc "Policy checks, formatters and linters in one fast binary"
  homepage "https://rasp.pulkit.page"
  version "0.1.8"
  license "MIT"
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.8/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "ad15ce6812530f49dc8f6ea1df632c38f83a26f5059e8660f32a30dc88ce7352"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.8/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "8a1da3ed80d0eef80ca8b45120d1c72535129a3c79880c089a0ec98bbcb8187e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.8/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "74c4476fb30d4833497254596a6d914fab246243d3103eb5d7ac7f5a658a46a3"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.8/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "1db70c98f4c33a133e6b4b9527a39e6e808c7a60dc061190689f37dc1af660af"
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
