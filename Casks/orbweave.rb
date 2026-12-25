cask "orbweave" do
  version "0.1.0"

  on_macos do
    sha256 "8c1316ea1d5e880aa6ef14323574965a1043745cdd890889651b51236a9b5d7d"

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
      sha256 "96a6026b62c7f4f5d8a8439208392cb46417a2c6d45564e593ca4ee571fc5605"
      url "https://github.com/pulkitxm/orbweave/releases/download/v#{version}/orbweave-#{version}-linux-arm64.tar.gz"

      binary "orbweave-#{version}-linux-arm64/bin/orbweave"
    end
    on_intel do
      sha256 "1bfe704fa5e2cdbbc8191d10b3baa6611860b19474300a239d14c7963dcb98ab"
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
