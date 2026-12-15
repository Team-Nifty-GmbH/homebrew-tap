# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.4.3"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.4.3"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "22f1c832388e4238c2a4fa955bf789eb28a16098d29e4093a72f684673ef89d6"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "47d8dc2f8aa5fe2d2d4e17a4360d0e7bb730e0d46e3d5b7af2f1359024091753"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "ea160e286eb2540a77dc5a9bd7f1ebe252d602eb71335b429b6e8ed594004328"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "16865e3b5eda5b9e0aeb362abe771561b606423e3ee4bdb3294e669cbbf41439"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
