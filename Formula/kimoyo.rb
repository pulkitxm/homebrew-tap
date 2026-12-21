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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.22/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "7d887330c833d980ed6175cf9559fd6cb053c444cf2849db2786453d737bd333"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.22/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "6ce2537fbd9cb19a3f330078517ea7c994c0092298b67f10209b218ef8777afb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.22/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "1b8b88f3f8145d61396da3dca48cef8863eef4e98e1226ecf34a0e0a72224fa1"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.22/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b4156d5570ad4850c7496fb1e929d8da5dd137c85af8e558aa9b44e3a8673379"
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
