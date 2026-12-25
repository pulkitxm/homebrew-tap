cask "orbweave" do
  version "0.1.1"

  on_macos do
    sha256 "8da228c6d44670cd58bee95963b26f07d91d9ac6218557f66e81f2de3731fdec"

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
      sha256 "26310e0ff68385ce46bf1c6c44f6d35615677e454f95add82667bf0b529323e0"
      url "https://github.com/pulkitxm/orbweave/releases/download/v#{version}/orbweave-#{version}-linux-arm64.tar.gz"

      binary "orbweave-#{version}-linux-arm64/bin/orbweave"
    end
    on_intel do
      sha256 "529e4a2f9b8dc4f82fb8c2305d3ab2b69b13b9230f17bb8735f66eab5e995085"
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
