# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.6.0"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.6.0"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "f8b180a90f12fde876984c495fab198c412832671397c86ae92ca5f3f5aa581e"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "5dd3c9f724527ae1f20d7d5d88b3278a4827f7ec608faf59f06ce269d9d527ae"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "dd902972eb61ff2081bd0ccdf45393dcfa0a53bfba5eba0a44e9fe4ab56bb771"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "6fc1f98bb97fefeaea3b65b8e2e115b15d4c6c3edcb452ef3611fe9ab814ca80"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
