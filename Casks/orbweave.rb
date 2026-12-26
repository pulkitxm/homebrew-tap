cask "orbweave" do
  version "0.1.3"

  on_macos do
    sha256 "5eb2105d87dacedb63507fba6a6eec8882133662eac28065d85a6f385542c12b"

    url "https://github.com/pulkitxm/orbweave/releases/download/v#{version}/orbweave-#{version}-macos-universal.app.zip"

    auto_updates true
    depends_on macos: :tahoe

    app "Orbweave.app"
    binary "#{appdir}/Orbweave.app/Contents/MacOS/orbweave"

    caveats <<~EOS
      Orbweave is not notarized yet. If macOS says it cannot verify the app, open
      System Settings, Privacy & Security, and click Open Anyway, or run:
        xattr -dr com.apple.quarantine "#{appdir}/Orbweave.app"
    EOS
  end
  on_linux do
    on_arm do
      sha256 "06e98ff013053f9d80ce69bb47cb90b66d72cf4c1f657cecb7717058c7d62d0e"
      url "https://github.com/pulkitxm/orbweave/releases/download/v#{version}/orbweave-#{version}-linux-arm64.tar.gz"

      binary "orbweave-#{version}-linux-arm64/bin/orbweave"
    end
    on_intel do
      sha256 "b28f5255fd991f926f3a99cc258af6a35a029f76a1ec5486784fb3832ff37e85"
      url "https://github.com/pulkitxm/orbweave/releases/download/v#{version}/orbweave-#{version}-linux-x64.tar.gz"

      binary "orbweave-#{version}-linux-x64/bin/orbweave"
    end

    caveats <<~EOS
      Orbweave needs GTK 4 and WebKitGTK 6.0 from your distribution, for example:
        sudo apt install libgtk-4-1 libwebkitgtk-6.0-4 glib-networking
    EOS
  end

  name "Orbweave"
  desc "Agent-first browser with Spaces"
  homepage "https://orbweave.pulkit.page/"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap trash: [
    "~/.cache/orbweave",
    "~/.local/share/orbweave",
    "~/Library/Application Support/orbweave",
    "~/Library/Caches/page.pulkit.orbweave",
    "~/Library/HTTPStorages/page.pulkit.orbweave",
    "~/Library/Preferences/page.pulkit.orbweave.plist",
    "~/Library/Saved Application State/page.pulkit.orbweave.savedState",
    "~/Library/WebKit/page.pulkit.orbweave",
  ]
end
