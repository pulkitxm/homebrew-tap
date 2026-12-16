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
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.1/rasp-aarch64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "c921e491bd4d40a558781065953b8f8cfafc67ce4e910ee61595715d203a91cb"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.1/rasp-x86_64-apple-darwin.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "bef77adcd48a056ac8662a39c2192c3165a9dac16c7392c7875ea70da9c0f9a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.1/rasp-aarch64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "b97db12ae962af1931d779aa7da437b70033ddd9224fa9d1076cae0ca0a19f0a"
    end
    on_intel do
      url "https://github.com/pulkitxm/rasp/releases/download/v0.1.1/rasp-x86_64-unknown-linux-musl.tar.xz",
          verified: "github.com/pulkitxm/rasp/"
      sha256 "bc37b9bfad039d8e2b413154ab70dd1d3d64779de1b1d1a5fba61c660c3f9cce"
    end
  end

  def install
    bin.install "rasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rasp --version")
  end
end
