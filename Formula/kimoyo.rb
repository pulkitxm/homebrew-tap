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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.24/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "5240e9c1830d7a556035f5c9cf8586ebdac974810ea63ce6acdfcc97c962e488"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.24/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "34cabb86e47b255776b16ccde3f4df67a73d64e0363f7c9e3a8aa7afc5f19005"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.24/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "4e0ec5b9dd9b0f565e6a6e6b17bb096ad44e4559b412043bd7709801a598d22a"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.6.24/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e59c429dc39f57d489be3691b8d901b1d1e11eaa8b80f305118160d0e7247a02"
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
