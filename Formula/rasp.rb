class Rasp < Formula
  desc "Policy checks, formatters and linters in one fast binary"
  homepage "https://rasp.pulkit.page"
  version "0.1.10"
  license "MIT"
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.10/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "3c73219102f2b6cbe09252a133592ca916bd4cdc8616bb5729ee411c442edc23"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.10/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "a89245fdac3fe2069c5dcbc899b03c236203644322daa9e6a2e442f9d0752f7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.10/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "bf2961ba62048153d50a658d036f03cf8c42dfbe117105dd564cb7ba8318f5b2"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.10/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "c8b92157e441061cf523ca13d135d0ac92ea6267c6ac95899b4ca89d245b884f"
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
