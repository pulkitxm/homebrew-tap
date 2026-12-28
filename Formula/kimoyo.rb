class Kimoyo < Formula
  desc "Hundreds of file, image, PDF, audio and data tools with an MCP server"
  homepage "https://kimoyo.pulkit.page"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.55/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "d5856c2750a39a60bca718a8d8287da05a5ecc4c2d082dff829a07515e4f2464"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.55/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "13600e89d3c7037d9c5eb77d00e01a0c2e40c4d2df7f73e3adb089de76fa5790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.55/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "80dd68e6ad13b309d072da0d7c7c1909ea0bdcb838fbcd07a7247a9fcf693417"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.55/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1630620142ac53a965690304f71204bb74a50caf98fcc37c19d17820373e7f2a"
    end
  end

  def install
    bin.install "kimoyo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kimoyo --version")
    assert_equal "hello-world", pipe_output("#{bin}/kimoyo kebab-case", "Hello World").strip
  end
end
