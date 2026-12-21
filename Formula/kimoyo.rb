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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.19/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "3cd40645f1c1fdee82def5b0d85ac95f78f6521e79009513cbf605d0f8975444"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.19/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "70b31700ea67f6a3bc9d1187d7e2cd8434b5e7707daa1be60eff37dbff514d21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.19/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5026d186e229f3307f3fed942d8d4e574670c902a095795a725519124e5a7a3e"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.19/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "b686456d2235a9fcfdee2b6718c67a03bc3e9ff0d25855a20281793031812c2c"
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
