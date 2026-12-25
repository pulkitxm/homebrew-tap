cask "orbweave" do
  version "0.1.2"

  on_macos do
    sha256 "3ada8e109db77ff5b0f716536914a3b2df647718f431869e1a4b0ce093b4a8be"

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
      sha256 "4ffe4c41e3ac0584c726ff43ec644346a037ae0c20c36256b0afa15b82758648"
      url "https://github.com/pulkitxm/orbweave/releases/download/v#{version}/orbweave-#{version}-linux-arm64.tar.gz"

      binary "orbweave-#{version}-linux-arm64/bin/orbweave"
    end
    on_intel do
      sha256 "3308a0fbc4de6a5a57f1cab38faf0a720ffb27253a1ee754efd96dada5df9a31"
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
