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
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.42/kimoyo-macos-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "413e9955669dbfe058a84d4f1c9693eb716699205a8cc73d7323446a06580cf6"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.42/kimoyo-macos-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "200997465b5e8a840c08e7b2a353cedcee49e1d370964fc2cea03d788097571b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.42/kimoyo-linux-aarch64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "8a177254b1fabddad9d250180cd0f51063cd891c36f179465b41f19c97047ac4"
    end
    on_intel do
      url "https://github.com/getEdith/kimoyo/releases/download/v0.7.42/kimoyo-linux-x86_64.tar.xz",
          verified: "github.com/getEdith/kimoyo/"
      sha256 "e0ca84d7a455f0a964c84b36be5edf37378b78199a95aa3f0bd7b294258eb78d"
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
