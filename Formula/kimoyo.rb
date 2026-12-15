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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.30/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6d62445e9db73f09cad4de6e9d3de731e16ae14c95b389da580cf316639be027"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.30/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "66ddde227633bcb02c32ca751efc496eb5856d886866dbcf6a27878c0d1c9b68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.30/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "54bd10827c2d3a9736406b053f04505b915a860006ac9aecf9990095844671f3"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.30/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "06e57ef41e03f1873ece6fe94142de295f733bb8292da334ddf77674871eae0e"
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
