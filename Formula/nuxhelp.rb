# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.7.0"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.7.0"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "9d14b1b82ec00af13531f3e89cf001a5e3aaaa79e550da92be6f1aac35bf30a5"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "f39cde50b73ad0b96cac93ee1ab1ec3ec5b24577aab2a1613865c48d08110b53"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "691ce63e8232c54c32e1ea1257bfdc94a02dfa51a5746ca449fa4412727b5a13"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "72cc620850b78c3abea69f274777af13360ec36cb45887eff3f72a07b7b56155"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
