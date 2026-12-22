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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.31/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "194784534140cd2f41cedf239eda89887a94d1408644b681b64d9b57cd8ee486"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.31/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c5bc7de277f701e54c92b7617969c07ab6e04d8859125ff7e3fa44cfd46881a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.31/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "c74aa63bd046a035a344ef820ee3b9ce86fac45e73bb50c0ce3ce233a5dc2283"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.31/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "811babd6e8e7c4acb7d4d4306c4c4777a4c443a02897b2f77611d251dbf62008"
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
