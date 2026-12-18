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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.0/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "0ff7a19f5362925d4f4ec516aad6fef345056707effe2c1c81394194ad25e1e7"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.0/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "444454b78b162b109fa975c4f2ea8cf83cb16657c491df8c36eb7a041d7f910c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.0/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "a781f4101b11ae07b373e78dcb53053563f1d72846be63a4f57df1d29f9a3024"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.0/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3cbeb4a2374a95e045ac3160edd274834c15e1194d213af264bfa8edf6733731"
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
