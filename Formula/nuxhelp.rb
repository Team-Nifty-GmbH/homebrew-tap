# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.9"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.9"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "f4c99c6a3194ec84c0b3a87feaaf27e5626468f56fb70fb9ac38622dabf85780"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "fec7bed2d348cad8942b9664d1a205dbf863cea024b5d333e9894a621e49156b"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "d238ab095f01336bb332b6d367427e0da672e8a81b1c41e8051dd3fb8bbec3af"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "a4d35a53c67db143469643a8d002f167ce4fa372f90a58c25a2ea730b4390d48"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
