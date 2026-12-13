cask "watchglass" do
  version "1.0.0"
  sha256 "39739c48f74423a96bf57220ac77cc650654eccf43316f4e17b20741bff6f1c7"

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
