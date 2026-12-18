# Template for Team-Nifty-GmbH/homebrew-tap Casks/nuxhelp-app.rb. The
# release workflow (publish-direct) fills version and sha256 and commits it
# to the tap. Change anything else here, never in the tap.
cask "nuxhelp-app" do
  version "0.8.1"
  sha256 "b924db3238f3a151f476d1aa37ee53d0d44f8b5fc82f6ce3451be10ccaef6199"

  url "https://apt.team-nifty.com/downloads/nuxhelp/nuxhelp-#{version}-macos.dmg"
  name "nuxhelp"
  desc "Remote support over SSH"
  homepage "https://team-nifty.com"

  livecheck do
    skip "Updated by the release workflow"
  end

  depends_on macos: ">= :monterey"

  app "nuxhelp.app"

  # Managed mode only. Not under uninstall: brew upgrade runs that and would
  # switch off a managed Mac on every update.
  zap launchctl: "com.teamnifty.nuxhelp",
      delete:    [
        "/Library/Application Support/nuxhelp",
        "/Library/LaunchDaemons/com.teamnifty.nuxhelp.plist",
      ],
      trash:     [
        "~/Library/Application Support/com.teamnifty.nuxhelp",
        "~/Library/Caches/com.teamnifty.nuxhelp",
        "~/Library/Preferences/com.teamnifty.nuxhelp.plist",
      ]
end
