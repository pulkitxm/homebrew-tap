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
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.4/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "8fe8e442e9de4d645ce9b7e3c5475490863f22ca073ec1d58f8e17a339013c22"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.4/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "a7e0e467a08d133d1d59dd4c24392257546f6d0ec697bd5e6e679d542f5abb2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.4/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "012d5d57e49322666a4ca711eb0af33171bded8fa2d8275de27b66c27fcc2e43"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.4/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "133cb727b776b39ee29b398fce674e103bdd5c11e85f36ab40bbedb6578ec81b"
    end
  end

  def install
    bin.install "rasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
