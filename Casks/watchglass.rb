cask "watchglass" do
  version "1.2.1"
  sha256 "244e68f182403aebb97f77b6d52a19e3d3961b4ea161507af87a45cf9ab918ba"

  url "https://watchglass.cloudzzy.co.uk/Watchglass-#{version}-arm64.dmg"
  name "Watchglass"
  desc "Firewall, global Git secret guard, and Keychain vault for developers"
  homepage "https://watchglass.cloudzzy.co.uk/"

  livecheck do
    url :homepage
    regex(/href=["'].*?Watchglass[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg["']/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Watchglass.app"
  binary "#{appdir}/Watchglass.app/Contents/MacOS/watchglass-cli", target: "watchglass"

  zap trash: [
    "~/Library/Application Support/Watchglass",
    "~/Library/Caches/com.cloudzzy.watchglass",
    "~/Library/Preferences/com.cloudzzy.watchglass.plist",
    "~/Library/Saved Application State/com.cloudzzy.watchglass.savedState",
  ]

  caveats <<~EOS
    To enable the OS-wide firewall, open Watchglass and approve the Network Extension in:
      System Settings → General → Login Items & Extensions → Network Extensions

    Existing macOS Keychain secrets are never deleted when uninstalling Watchglass.
  EOS
end
